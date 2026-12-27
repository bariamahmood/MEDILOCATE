
-- MediLocate · Query 3 · Row Level Security

--switch RLS on for every table.
-- With RLS on and no policy, nobody can read or write the table.
-- We then open doors one at a time with policies.
alter table public.pharmacies          enable row level security;
alter table public.profiles            enable row level security;
alter table public.active_ingredients  enable row level security;
alter table public.generic_products    enable row level security;
alter table public.generic_ingredients enable row level security;
alter table public.drug_products       enable row level security;
alter table public.drug_requests       enable row level security;
alter table public.stock_items         enable row level security;
alter table public.stock_history       enable row level security;
alter table public.reports             enable row level security;
alter table public.search_logs         enable row level security;

-- PHARMACIES
-- New pharmacies are created ONLY through register_pharmacy(),
-- so there is no insert policy here.
create policy "pharmacies: read verified, own or admin"
  on public.pharmacies for select to anon, authenticated
  using (status = 'verified' or id = public.my_pharmacy_id() or public.is_admin());

create policy "pharmacies: staff update own"
  on public.pharmacies for update to authenticated
  using (id = public.my_pharmacy_id())
  with check (id = public.my_pharmacy_id());

create policy "pharmacies: admin update any"
  on public.pharmacies for update to authenticated
  using (public.is_admin()) with check (public.is_admin());

create policy "pharmacies: admin delete"
  on public.pharmacies for delete to authenticated
  using (public.is_admin());

-- PROFILES
create policy "profiles: read own or admin"
  on public.profiles for select to authenticated
  using (id = (select auth.uid()) or public.is_admin());

create policy "profiles: update own or admin"
  on public.profiles for update to authenticated
  using (id = (select auth.uid()) or public.is_admin())
  with check (id = (select auth.uid()) or public.is_admin());

-- DRUG CATALOGUE: everyone reads, only the admin writes 
create policy "ingredients: read all"    on public.active_ingredients  for select to anon, authenticated using (true);
create policy "ingredients: admin write" on public.active_ingredients  for all to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "generics: read all"       on public.generic_products    for select to anon, authenticated using (true);
create policy "generics: admin write"    on public.generic_products    for all to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "generic_ingr: read all"    on public.generic_ingredients for select to anon, authenticated using (true);
create policy "generic_ingr: admin write" on public.generic_ingredients for all to authenticated using (public.is_admin()) with check (public.is_admin());

create policy "products: read all"       on public.drug_products       for select to anon, authenticated using (true);
create policy "products: admin write"    on public.drug_products       for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- DRUG REQUESTS 

create policy "requests: read own pharmacy or admin"
  on public.drug_requests for select to authenticated
  using (pharmacy_id = public.my_pharmacy_id() or public.is_admin());

create policy "requests: staff cancel own pending"
  on public.drug_requests for delete to authenticated
  using (pharmacy_id = public.my_pharmacy_id() and status = 'pending');

create policy "requests: admin update"
  on public.drug_requests for update to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- STOCK: patients see stock of verified pharmacies; staff manage only
-- their own pharmacy's items
create policy "stock: read verified, own or admin"
  on public.stock_items for select to anon, authenticated
  using (
    exists (select 1 from public.pharmacies ph where ph.id = pharmacy_id and ph.status = 'verified')
    or pharmacy_id = public.my_pharmacy_id()
    or public.is_admin()
  );

create policy "stock: staff insert own"
  on public.stock_items for insert to authenticated
  with check (pharmacy_id = public.my_pharmacy_id() or public.is_admin());

create policy "stock: staff update own"
  on public.stock_items for update to authenticated
  using (pharmacy_id = public.my_pharmacy_id() or public.is_admin())
  with check (pharmacy_id = public.my_pharmacy_id() or public.is_admin());

create policy "stock: staff delete own"
  on public.stock_items for delete to authenticated
  using (pharmacy_id = public.my_pharmacy_id() or public.is_admin());

-- STOCK HISTORY: read-only (only the trigger writes to it)
create policy "history: read own or admin"
  on public.stock_history for select to authenticated
  using (
    public.is_admin()
    or exists (select 1 from public.stock_items s
               where s.id = stock_item_id and s.pharmacy_id = public.my_pharmacy_id())
  );

-- REPORTS: anyone may file one (always "open"); only the admin reads/resolves
create policy "reports: anyone create"
  on public.reports for insert to anon, authenticated
  with check (status = 'open' and resolved_at is null and resolved_by is null);

create policy "reports: admin read"
  on public.reports for select to authenticated using (public.is_admin());

create policy "reports: admin update"
  on public.reports for update to authenticated
  using (public.is_admin()) with check (public.is_admin());


-- SEARCH LOGS: no public policy. Only search_nearby() writes to it;
-- the admin reads it for the evaluation chapter.
create policy "search_logs: admin read"
  on public.search_logs for select to authenticated using (public.is_admin());
