-- MediLocate · Migration 8 · Better catalogue matching
-- File: supabase/migrations/20261201000001_catalogue_matching.sql
-- Run once, AFTER Queries 1–5 (it changes two functions from Query 4).
--
-- 1. norm_text now treats "+" and "/" as the same, so a pharmacy that
--    writes "20mg/120mg" matches the catalogue's "20 mg + 120 mg".
-- 2. add_drug keeps the capitals you type ("Iron (III)", "Co-trimoxazole")
--    instead of forcing Title Case.
-- "create or replace" swaps the old version for the new one; no data is
-- touched.

create or replace function public.norm_text(p text)
returns text
language sql immutable
as $$
  select lower(regexp_replace(translate(coalesce(p, ''), '+', '/'), '\s+', '', 'g'));
$$;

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
  -- keep the capitals the admin typed ("Iron (III)"); only all-lowercase input is capitalised
  v_gtitle text := case when trim(p_generic_name) = lower(trim(p_generic_name))
                        then initcap(trim(p_generic_name)) else trim(p_generic_name) end;
  v_gname  text := v_gtitle || ' ' || trim(p_strength) || ' ' || lower(trim(p_dosage_form));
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
      select distinct case when trim(x) = lower(trim(x)) then initcap(trim(x)) else trim(x) end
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
