-- MediLocate · Query 2 · Helper functions and triggers

-- Who is calling? (used by RLS policies and functions)
-- security definer so the lookup itself is not blocked by RLS on profiles
create or replace function public.is_admin()
returns boolean
language sql stable security definer
set search_path = public
as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'admin');
$$;

create or replace function public.my_pharmacy_id()
returns uuid
language sql stable security definer
set search_path = public
as $$
  select pharmacy_id from public.profiles where id = auth.uid();
$$;

-- New login user → profiles row.

create or replace function public.handle_new_user()
returns trigger
language plpgsql security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, full_name, role)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'full_name', ''), 'pharmacy_staff');
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- Profiles: only an admin (or the database owner in Studio) may change
-- role or pharmacy_id.
create or replace function public.guard_profile_update()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  -- register_pharmacy() sets this flag for the one update that links a new pharmacy
  if current_setting('medilocate.linking_pharmacy', true) = 'on' then
    return new;
  end if;
  if auth.uid() is not null and not public.is_admin() then
    if new.role is distinct from old.role then
      raise exception 'You cannot change your own role';
    end if;
    if new.pharmacy_id is distinct from old.pharmacy_id then
      raise exception 'Pharmacy link can only be changed by an administrator';
    end if;
  end if;
  return new;
end;
$$;

create trigger profiles_guard
  before update on public.profiles
  for each row execute function public.guard_profile_update();

-- Pharmacies: staff may edit their own profile details but never
-- status, licence number or the demo flag.
create or replace function public.guard_pharmacy_update()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  if auth.uid() is not null and not public.is_admin() then
    if new.status is distinct from old.status then
      raise exception 'Only an administrator can change a pharmacy''s status';
    end if;
    if new.licence_no is distinct from old.licence_no then
      raise exception 'Licence number cannot be changed after registration';
    end if;
    if new.created_by is distinct from old.created_by then
      raise exception 'Not allowed';
    end if;
  end if;
  return new;
end;
$$;

create trigger pharmacies_guard
  before update on public.pharmacies
  for each row execute function public.guard_pharmacy_update();

-- Stock: stamp updated_at / updated_by on every change
create or replace function public.touch_stock_item()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  -- A real user is saving (not a seed script): stamp who and when.
  -- An update with no change also refreshes the time ("still accurate").
  if auth.uid() is not null then
    new.updated_at := now();
    new.updated_by := auth.uid();
  end if;
  return new;
end;
$$;

create trigger stock_items_touch
  before insert or update on public.stock_items
  for each row execute function public.touch_stock_item();

-- Stock: chemical shops (Over-the-Counter Medicine Sellers) may only
-- stock Class C / OTC medicines. Ghana law, enforced in the database.
create or replace function public.check_chemical_shop_class()
returns trigger
language plpgsql security definer
set search_path = public
as $$
begin
  if exists (
    select 1
    from pharmacies ph, drug_products dp
    join generic_products gp on gp.id = dp.generic_id
    where ph.id = new.pharmacy_id
      and dp.id = new.product_id
      and ph.type = 'chemical_shop'
      and gp.drug_class <> 'otc'
  ) then
    raise exception 'Chemical shops can only stock over-the-counter (Class C) medicines';
  end if;
  return new;
end;
$$;

create trigger stock_items_class_check
  before insert or update on public.stock_items
  for each row execute function public.check_chemical_shop_class();

-- Stock: audit trail into stock_history 
create or replace function public.log_stock_change()
returns trigger
language plpgsql security definer
set search_path = public
as $$
begin
  if tg_op = 'INSERT' then
    insert into public.stock_history (stock_item_id, old_status, new_status, old_price, new_price, changed_by)
    values (new.id, null, new.status, null, new.price_ghs, auth.uid());
  elsif new.status is distinct from old.status or new.price_ghs is distinct from old.price_ghs then
    insert into public.stock_history (stock_item_id, old_status, new_status, old_price, new_price, changed_by)
    values (new.id, old.status, new.status, old.price_ghs, new.price_ghs, auth.uid());
  end if;
  return new;
end;
$$;

create trigger stock_items_history
  after insert or update on public.stock_items
  for each row execute function public.log_stock_change();

-- Opening hours: is a pharmacy open at a given moment?
-- Ghana is on GMT all year (Africa/Accra).
create or replace function public.is_open_at(p_hours jsonb, p_at timestamptz default now())
returns boolean
language plpgsql stable
set search_path = public
as $$
declare
  local_ts timestamp := p_at at time zone 'Africa/Accra';
  day_key  text      := lower(to_char(local_ts, 'Dy'));     -- mon, tue, ...
  slot     jsonb     := p_hours -> day_key;
  t        time      := local_ts::time;
  t_open   time;
  t_close  time;
begin
  if slot is null or jsonb_typeof(slot) <> 'array' or jsonb_array_length(slot) < 2 then
    return false;
  end if;
  t_open  := (slot ->> 0)::time;
  t_close := (slot ->> 1)::time;
  if t_close > t_open then
    return t >= t_open and t < t_close;
  else
    -- closes after midnight, e.g. ["20:00","02:00"]
    return t >= t_open or t < t_close;
  end if;
end;
$$;
