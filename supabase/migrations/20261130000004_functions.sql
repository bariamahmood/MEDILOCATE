-- MediLocate · Query 4 · Functions the React app calls with

-- Patients (no login):  search_drugs, search_nearby, find_alternatives
-- Pharmacy staff:       register_pharmacy, request_drug, import_stock
-- Admin:                add_drug, approve_drug_request, reject_drug_request
-- =====================================================================
-- search_drugs: spelling-tolerant suggestions for the search box.
-- Matches brand name, generic name or ingredient name.
create or replace function public.search_drugs(p_query text)
returns table (
  product_id   uuid,
  brand_name   text,
  generic_name text,
  manufacturer text,
  drug_class   public.drug_class,   -- shown as a badge: Prescription required / Pharmacist only / Over the counter
  score        real
)
language sql stable
set search_path = public, extensions
as $$
  with q as (select lower(trim(p_query)) as t),
  scored as (
    select dp.id, dp.brand_name, gp.name as generic_name, dp.manufacturer, gp.drug_class,
           greatest(
             word_similarity(q.t, lower(dp.brand_name)),
             word_similarity(q.t, lower(gp.name)),
             coalesce((select max(word_similarity(q.t, lower(ai.name)))
                         from generic_ingredients gi
                         join active_ingredients ai on ai.id = gi.ingredient_id
                        where gi.generic_id = gp.id), 0)
           ) as score
    from drug_products dp
    join generic_products gp on gp.id = dp.generic_id
    cross join q
    where length(q.t) >= 2
  )
  select id, brand_name, generic_name, manufacturer, drug_class, score
  from scored
  where score >= 0.4
  order by score desc, brand_name
  limit 10;
$$;

-- search_nearby: verified pharmacies with the product in stock or low,
-- within the radius, with distance, price and a "may be outdated" flag.
-- Logs the search anonymously, so it is SECURITY DEFINER.
create or replace function public.search_nearby(
  p_product   uuid,
  p_lat       double precision,
  p_lng       double precision,
  p_radius_km double precision default 5,
  p_sort      text default 'distance',      -- 'distance' or 'price'
  p_open_now  boolean default false,
  p_query     text default null              -- what the patient typed, for the log
)
returns table (
  stock_item_id   uuid,
  pharmacy_id     uuid,
  pharmacy_name   text,
  pharmacy_type   public.pharmacy_type,
  address         text,
  phone           text,
  lat             double precision,
  lng             double precision,
  price_ghs       numeric,
  stock_status    public.stock_status,
  distance_km     double precision,
  updated_at      timestamptz,
  may_be_outdated boolean,
  open_now        boolean
)
language plpgsql volatile security definer
set search_path = public, extensions
as $$
declare
  me     extensions.geography := st_setsrid(st_makepoint(p_lng, p_lat), 4326)::geography;
  n_rows integer;
begin
  if p_radius_km is null or p_radius_km <= 0 or p_radius_km > 50 then
    raise exception 'Radius must be between 0 and 50 km';
  end if;

  return query
  select s.id, ph.id, ph.name, ph.type, ph.address, ph.phone,
         st_y(ph.location::geometry), st_x(ph.location::geometry),
         s.price_ghs, s.status,
         round((st_distance(ph.location, me) / 1000)::numeric, 2)::double precision,
         s.updated_at,
         s.updated_at < now() - interval '7 days',
         public.is_open_at(ph.opening_hours)
  from stock_items s
  join pharmacies ph on ph.id = s.pharmacy_id
  where s.product_id = p_product
    and s.status <> 'out'
    and ph.status = 'verified'
    and st_dwithin(ph.location, me, p_radius_km * 1000)
    and (not p_open_now or public.is_open_at(ph.opening_hours))
  order by
    case when p_sort = 'price' then s.price_ghs end asc nulls last,
    st_distance(ph.location, me) asc;

  get diagnostics n_rows = row_count;
  insert into search_logs (query_text, product_id, result_count)
  values (left(p_query, 100), p_product, n_rows);
end;
$$;

-- find_alternatives: other BRANDS of the SAME generic product
-- (same ingredients, strength, form, route) in stock nearby.
create or replace function public.find_alternatives(
  p_product   uuid,
  p_lat       double precision,
  p_lng       double precision,
  p_radius_km double precision default 5
)
returns table (
  product_id    uuid,
  brand_name    text,
  manufacturer  text,
  pharmacy_id   uuid,
  pharmacy_name text,
  lat           double precision,
  lng           double precision,
  price_ghs     numeric,
  stock_status  public.stock_status,
  distance_km   double precision,
  updated_at    timestamptz
)
language sql stable
set search_path = public, extensions
as $$
  with me as (select st_setsrid(st_makepoint(p_lng, p_lat), 4326)::geography as g)
  select dp.id, dp.brand_name, dp.manufacturer,
         ph.id, ph.name,
         st_y(ph.location::geometry), st_x(ph.location::geometry),
         s.price_ghs, s.status,
         round((st_distance(ph.location, me.g) / 1000)::numeric, 2)::double precision,
         s.updated_at
  from drug_products original
  join drug_products dp   on dp.generic_id = original.generic_id and dp.id <> original.id
  join stock_items s      on s.product_id = dp.id and s.status <> 'out'
  join pharmacies ph      on ph.id = s.pharmacy_id and ph.status = 'verified'
  cross join me
  where original.id = p_product
    and st_dwithin(ph.location, me.g, p_radius_km * 1000)
  order by st_distance(ph.location, me.g), s.price_ghs;
$$;

-- register_pharmacy: a logged-in staff member creates their pharmacy.
-- It always starts as 'pending' and is linked to the caller's profile.
create or replace function public.register_pharmacy(
  p_name          text,
  p_type          public.pharmacy_type,
  p_licence_no    text,
  p_phone         text,
  p_address       text,
  p_gps_address   text,
  p_lat           double precision,
  p_lng           double precision,
  p_opening_hours jsonb,
  p_licence_file  text default null
)
returns uuid
language plpgsql volatile security definer
set search_path = public, extensions
as $$
declare
  new_id uuid;
begin
  if auth.uid() is null then
    raise exception 'You must be logged in to register a pharmacy';
  end if;
  if (select pharmacy_id from profiles where id = auth.uid()) is not null then
    raise exception 'Your account is already linked to a pharmacy';
  end if;

  insert into pharmacies (name, type, licence_no, phone, address, gps_address,
                          location, opening_hours, licence_file_path, status, created_by)
  values (p_name, p_type, trim(p_licence_no), p_phone, p_address, p_gps_address,
          st_setsrid(st_makepoint(p_lng, p_lat), 4326)::geography,
          coalesce(p_opening_hours, '{}'::jsonb), p_licence_file, 'pending', auth.uid())
  returning id into new_id;

  perform set_config('medilocate.linking_pharmacy', 'on', true);   -- true = only for this transaction
  update profiles set pharmacy_id = new_id where id = auth.uid();
  perform set_config('medilocate.linking_pharmacy', 'off', true);
  return new_id;
end;
$$;

-- Only logged-in users may register a pharmacy
revoke execute on function public.register_pharmacy from public, anon;
grant  execute on function public.register_pharmacy to authenticated;

--  catalogue, drug requests and bulk upload

-- norm_text: helper that makes "500 MG", "500mg" and " 500 mg " equal,
-- so the same drug is never added twice with different spacing.
create or replace function public.norm_text(p text)
returns text
language sql immutable
as $$
  select lower(regexp_replace(coalesce(p, ''), '\s+', '', 'g'));
$$;

-- add_drug (ADMIN): put a drug into the catalogue in one call.
-- Finds or creates the generic product (and its ingredients), then
-- finds or creates the brand. Returns the brand's id (drug_products.id).
--   p_generic_name  ingredient(s): "Amoxicillin" or "Artemether/Lumefantrine"
--   p_drug_class    'prescription_only' (A), 'pharmacist_only' (B) or 'otc' (C)
--                   used only when a NEW generic is created
--   p_generic_id    optional: attach the brand to an existing generic
-- Example:
--   select add_drug('Lonart', 'Artemether/Lumefantrine', '20 mg/120 mg', 'tablet',
--                   'pharmacist_only', 'Bliss GVS');
create or replace function public.add_drug(
  p_brand_name   text,
  p_generic_name text,
  p_strength     text,
  p_dosage_form  text,
  p_drug_class   public.drug_class default 'prescription_only',
  p_manufacturer text   default null,
  p_route        text   default 'oral',
  p_generic_id   uuid   default null
)
returns uuid
language plpgsql volatile security definer
set search_path = public
as $$
declare
  v_form   text := lower(trim(p_dosage_form));
  v_str    text := trim(p_strength);
  v_gname  text := initcap(trim(p_generic_name)) || ' ' || trim(p_strength) || ' ' || lower(trim(p_dosage_form));
  v_gid    uuid := p_generic_id;
  v_pid    uuid;
  v_ing    text;
begin
  -- auth.uid() is null when you run this yourself in the SQL Editor
  if auth.uid() is not null and not public.is_admin() then
    raise exception 'Only the administrator can add drugs to the catalogue';
  end if;
  if coalesce(trim(p_brand_name), '') = '' or coalesce(trim(p_generic_name), '') = ''
     or coalesce(v_str, '') = '' or coalesce(v_form, '') = '' then
    raise exception 'Brand name, generic name, strength and dosage form are all required';
  end if;

  -- 1. Generic product: reuse one with the same name/strength/form, or create it
  if v_gid is null then
    select g.id into v_gid
    from generic_products g
    where norm_text(g.name) = norm_text(v_gname)
    limit 1;
  end if;

  if v_gid is null then
    insert into generic_products (name, dosage_form, strength, route, drug_class)
    values (v_gname, v_form, v_str, coalesce(nullif(trim(p_route), ''), 'oral'),
            coalesce(p_drug_class, 'prescription_only'))
    returning id into v_gid;

    -- 2. Ingredients: split "A/B", "A + B", "A, B" or "A and B"
    for v_ing in
      select distinct initcap(trim(x))
      from unnest(regexp_split_to_array(trim(p_generic_name), '\s*(/|\+|,|\s+and\s+)\s*', 'i')) as x
      where trim(x) <> ''
    loop
      insert into active_ingredients (name) values (v_ing) on conflict (name) do nothing;
      insert into generic_ingredients (generic_id, ingredient_id)
      select v_gid, ai.id from active_ingredients ai where ai.name = v_ing
      on conflict do nothing;
    end loop;
  end if;

  -- 3. Brand: reuse if it already exists for this generic, or create it
  select dp.id into v_pid
  from drug_products dp
  where dp.generic_id = v_gid and lower(dp.brand_name) = lower(trim(p_brand_name));

  if v_pid is null then
    insert into drug_products (brand_name, generic_id, manufacturer)
    values (trim(p_brand_name), v_gid, nullif(trim(p_manufacturer), ''))
    returning id into v_pid;
  end if;

  return v_pid;
end;
$$;

-- request_drug (STAFF): ask the admin to add a missing drug.
-- Refuses if the drug is already in the catalogue or already requested.
create or replace function public.request_drug(
  p_brand_name   text,
  p_generic_name text,
  p_strength     text,
  p_dosage_form  text,
  p_manufacturer text default null,
  p_note         text default null
)
returns uuid
language plpgsql volatile security definer
set search_path = public
as $$
declare
  v_pharmacy uuid := public.my_pharmacy_id();
  v_id       uuid;
begin
  if auth.uid() is null then
    raise exception 'You must be logged in to request a drug';
  end if;
  if v_pharmacy is null then
    raise exception 'Register your pharmacy before requesting drugs';
  end if;
  if coalesce(trim(p_brand_name), '') = '' or coalesce(trim(p_generic_name), '') = ''
     or coalesce(trim(p_strength), '') = '' or coalesce(trim(p_dosage_form), '') = '' then
    raise exception 'Brand name, generic name, strength and dosage form are all required';
  end if;

  if exists (
    select 1 from drug_products dp
    join generic_products gp on gp.id = dp.generic_id
    where lower(dp.brand_name) = lower(trim(p_brand_name))
      and norm_text(gp.strength) = norm_text(p_strength)
      and norm_text(gp.dosage_form) = norm_text(p_dosage_form)
  ) then
    raise exception 'This drug is already in the catalogue. Add it to your stock instead.';
  end if;

  if exists (
    select 1 from drug_requests r
    where r.status = 'pending'
      and lower(r.brand_name) = lower(trim(p_brand_name))
      and norm_text(r.strength) = norm_text(p_strength)
      and norm_text(r.dosage_form) = norm_text(p_dosage_form)
  ) then
    raise exception 'This drug has already been requested and is waiting for approval.';
  end if;

  insert into drug_requests (pharmacy_id, requested_by, brand_name, generic_name,
                             strength, dosage_form, manufacturer, note)
  values (v_pharmacy, auth.uid(), trim(p_brand_name), trim(p_generic_name),
          trim(p_strength), lower(trim(p_dosage_form)), nullif(trim(p_manufacturer), ''), p_note)
  returning id into v_id;
  return v_id;
end;
$$;

-- approve_drug_request (ADMIN): adds the requested drug to the catalogue
-- and marks the request approved. The admin may first correct spelling
-- in the request row (Table Editor or the admin page), then approve.
-- The admin decides the class (A/B/C). If the generic already exists,
-- it keeps its class. Returns the new (or existing) drug_products id.
-- Example:
--   select approve_drug_request('<request id>', 'otc');
create or replace function public.approve_drug_request(
  p_request    uuid,
  p_drug_class public.drug_class default 'prescription_only',
  p_generic_id uuid default null,
  p_note       text default null
)
returns uuid
language plpgsql volatile security definer
set search_path = public
as $$
declare
  r     drug_requests%rowtype;
  v_pid uuid;
begin
  if auth.uid() is not null and not public.is_admin() then
    raise exception 'Only the administrator can approve drug requests';
  end if;

  select * into r from drug_requests where id = p_request for update;
  if not found then
    raise exception 'Request not found';
  end if;
  if r.status <> 'pending' then
    raise exception 'This request has already been %', r.status;
  end if;

  v_pid := public.add_drug(r.brand_name, r.generic_name, r.strength, r.dosage_form,
                           p_drug_class, r.manufacturer, 'oral', p_generic_id);

  update drug_requests
  set status = 'approved', product_id = v_pid, review_note = p_note,
      reviewed_by = auth.uid(), reviewed_at = now()
  where id = p_request;

  return v_pid;
end;
$$;

-- reject_drug_request (ADMIN): a reason is required so the pharmacy
-- knows what to fix.
create or replace function public.reject_drug_request(p_request uuid, p_note text)
returns void
language plpgsql volatile security definer
set search_path = public
as $$
begin
  if auth.uid() is not null and not public.is_admin() then
    raise exception 'Only the administrator can reject drug requests';
  end if;
  if coalesce(trim(p_note), '') = '' then
    raise exception 'Give a reason for rejecting the request';
  end if;

  update drug_requests
  set status = 'rejected', review_note = trim(p_note),
      reviewed_by = auth.uid(), reviewed_at = now()
  where id = p_request and status = 'pending';

  if not found then
    raise exception 'Request not found or already reviewed';
  end if;
end;
$$;

-- import_stock (STAFF): bulk upload using the ONE CSV pattern.
-- The React app reads the CSV and sends the rows as JSON:
--   [{"brand_name":"Amoxil","strength":"500 mg","dosage_form":"capsule",
--     "price_ghs":"25.50","status":"in_stock"}, ...]
-- Each row is matched to the catalogue. The result says, per row:
--   added | updated | not_in_catalogue | error: <reason>
-- SECURITY INVOKER (the default), so RLS still applies: staff can only
-- write to their own pharmacy.
create or replace function public.import_stock(p_rows jsonb)
returns table (row_no integer, brand text, result text, item_id uuid)
language plpgsql volatile
set search_path = public
as $$
declare
  v_pharmacy uuid := public.my_pharmacy_id();
  r          jsonb;
  n          bigint;
  v_price    text;
  v_status   text;
  v_pid      uuid;
  v_sid      uuid;
  v_class    public.drug_class;
  v_type     public.pharmacy_type;
begin
  if v_pharmacy is null then
    raise exception 'Register your pharmacy before uploading stock';
  end if;
  if p_rows is null or jsonb_typeof(p_rows) <> 'array' then
    raise exception 'Rows must be a JSON array';
  end if;
  if jsonb_array_length(p_rows) > 1000 then
    raise exception 'Upload at most 1000 rows at a time';
  end if;

  select ph.type into v_type from pharmacies ph where ph.id = v_pharmacy;

  for r, n in select e.value, e.ordinality from jsonb_array_elements(p_rows) with ordinality as e loop
    row_no  := n::integer;
    brand   := trim(r ->> 'brand_name');
    item_id := null;
    v_price  := trim(r ->> 'price_ghs');
    v_status := coalesce(nullif(lower(trim(r ->> 'status')), ''), 'in_stock');

    if coalesce(brand, '') = '' or coalesce(trim(r ->> 'strength'), '') = ''
       or coalesce(trim(r ->> 'dosage_form'), '') = '' then
      result := 'error: brand_name, strength and dosage_form are required';
    elsif v_price is null or v_price !~ '^[0-9]+(\.[0-9]{1,2})?$' or v_price::numeric <= 0 then
      result := 'error: price_ghs must be a number above 0, e.g. 25.50';
    elsif v_status not in ('in_stock', 'low', 'out') then
      result := 'error: status must be in_stock, low or out';
    else
      v_pid := null;
      select dp.id, gp.drug_class into v_pid, v_class
      from drug_products dp
      join generic_products gp on gp.id = dp.generic_id
      where lower(dp.brand_name) = lower(brand)
        and norm_text(gp.strength) = norm_text(r ->> 'strength')
        and norm_text(gp.dosage_form) = norm_text(r ->> 'dosage_form')
      limit 1;

      if v_pid is null then
        result := 'not_in_catalogue';
      elsif v_type = 'chemical_shop' and v_class <> 'otc' then
        result := 'error: chemical shops can only stock Class C (OTC) medicines';
      else
        v_sid := null;
        select s.id into v_sid from stock_items s
        where s.pharmacy_id = v_pharmacy and s.product_id = v_pid;

        if v_sid is null then
          insert into stock_items (pharmacy_id, product_id, price_ghs, status)
          values (v_pharmacy, v_pid, v_price::numeric, v_status::stock_status)
          returning id into v_sid;
          result := 'added';
        else
          update stock_items s
          set price_ghs = v_price::numeric, status = v_status::stock_status
          where s.id = v_sid;
          result := 'updated';
        end if;
        item_id := v_sid;
      end if;
    end if;

    return next;
  end loop;
end;
$$;

-- Who may call what
-- (patients' functions above stay open to everyone)
revoke execute on function public.request_drug         from public, anon;
revoke execute on function public.import_stock         from public, anon;
revoke execute on function public.add_drug             from public, anon;
revoke execute on function public.approve_drug_request from public, anon;
revoke execute on function public.reject_drug_request  from public, anon;

grant execute on function public.request_drug         to authenticated;
grant execute on function public.import_stock         to authenticated;
grant execute on function public.add_drug             to authenticated;   -- admin check is inside
grant execute on function public.approve_drug_request to authenticated;   -- admin check is inside
grant execute on function public.reject_drug_request  to authenticated;   -- admin check is inside
