-- MediLocate · Query 1 · Extensions, types and tables

-- Extensions (Supabase keeps them in the "extensions" schema)
--   postgis = distances and "within 5 km" searches
--   pg_trgm = spelling-tolerant search ("amoxcilin" finds Amoxicillin)
create schema if not exists extensions;
create extension if not exists postgis with schema extensions;
create extension if not exists pg_trgm with schema extensions;

-- Types (fixed lists of allowed values)
create type public.user_role       as enum ('pharmacy_staff', 'admin');
create type public.pharmacy_type   as enum ('pharmacy', 'chemical_shop');
create type public.pharmacy_status as enum ('pending', 'verified', 'rejected', 'suspended');
create type public.stock_status    as enum ('in_stock', 'low', 'out');
create type public.report_status   as enum ('open', 'resolved');
create type public.request_status  as enum ('pending', 'approved', 'rejected');

-- Ghana medicine classes (Pharmacy Council / FDA):
--   prescription_only = Class A  (sold only on a valid prescription)
--   pharmacist_only   = Class B  (a pharmacist must supply it, no prescription needed)
--   otc               = Class C  (over the counter; the ONLY class chemical shops may sell)
create type public.drug_class      as enum ('prescription_only', 'pharmacist_only', 'otc');

-- Pharmacies (created by pharmacies themselves through register_pharmacy)
create table public.pharmacies (
  id                uuid primary key default gen_random_uuid(),
  name              text not null check (length(trim(name)) > 1),
  type              public.pharmacy_type not null default 'pharmacy',
  licence_no        text not null unique,
  phone             text,
  address           text,
  gps_address       text,                                   -- Ghana Post GPS, e.g. CC-123-4567
  location          extensions.geography(Point, 4326) not null,
  opening_hours     jsonb not null default '{}'::jsonb,     -- {"mon":["08:00","21:00"], "sun":null}
  status            public.pharmacy_status not null default 'pending',
  licence_file_path text,                                   -- path inside the "licences" storage bucket
  created_by        uuid references auth.users (id) on delete set null,
  created_at        timestamptz not null default now()
);

comment on column public.pharmacies.opening_hours is
  'Keys mon..sun. Value ["HH:MM","HH:MM"] or null when closed. Use ["00:00","24:00"] for 24 hours.';

-- Profiles (one row per login user, made automatically on sign-up)
create table public.profiles (
  id          uuid primary key references auth.users (id) on delete cascade,
  full_name   text,
  role        public.user_role not null default 'pharmacy_staff',
  pharmacy_id uuid references public.pharmacies (id) on delete set null,
  created_at  timestamptz not null default now()
);

-- Drug catalogue (the master list, written only by the admin)

create table public.active_ingredients (
  id   uuid primary key default gen_random_uuid(),
  name text not null unique
);

create table public.generic_products (
  id          uuid primary key default gen_random_uuid(),
  name        text not null unique,          -- display name, e.g. "Amoxicillin 500 mg capsule"
  dosage_form text not null,                 -- tablet, capsule, suspension, syrup, injection, inhaler, cream
  strength    text not null,                 -- e.g. "500 mg", "20 mg/120 mg"
  route       text not null default 'oral',
  -- Class A/B/C. Safest default: prescription only, until the admin says otherwise.
  drug_class  public.drug_class not null default 'prescription_only'
);

create table public.generic_ingredients (
  generic_id    uuid not null references public.generic_products (id) on delete cascade,
  ingredient_id uuid not null references public.active_ingredients (id) on delete restrict,
  amount        text,                        -- e.g. "500 mg"
  primary key (generic_id, ingredient_id)
);

create table public.drug_products (
  id           uuid primary key default gen_random_uuid(),
  brand_name   text not null,
  generic_id   uuid not null references public.generic_products (id) on delete restrict,
  manufacturer text,
  created_at   timestamptz not null default now(),
  unique (brand_name, generic_id)
);

-- Drug requests 

create table public.drug_requests (
  id           uuid primary key default gen_random_uuid(),
  pharmacy_id  uuid not null references public.pharmacies (id) on delete cascade,
  requested_by uuid references auth.users (id) on delete set null,
  brand_name   text not null check (length(trim(brand_name)) > 1),
  generic_name text not null check (length(trim(generic_name)) > 1),   -- active ingredient(s), e.g. "Artemether/Lumefantrine"
  strength     text not null,
  dosage_form  text not null,
  manufacturer text,
  note         text check (note is null or length(note) <= 500),
  status       public.request_status not null default 'pending',
  product_id   uuid references public.drug_products (id) on delete set null,
  review_note  text,
  reviewed_by  uuid references auth.users (id) on delete set null,
  reviewed_at  timestamptz,
  created_at   timestamptz not null default now(),
  -- an approved request must point to the catalogue drug it created
  check (status <> 'approved' or product_id is not null)
);

-- Stock (each pharmacy's own price and status for a catalogue drug)
create table public.stock_items (
  id          uuid primary key default gen_random_uuid(),
  pharmacy_id uuid not null references public.pharmacies (id) on delete restrict,   -- blocks deleting a pharmacy that has stock
  product_id  uuid not null references public.drug_products (id) on delete restrict,
  status      public.stock_status not null default 'in_stock',
  price_ghs   numeric(10, 2) not null check (price_ghs > 0),
  updated_at  timestamptz not null default now(),
  updated_by  uuid references auth.users (id) on delete set null,
  unique (pharmacy_id, product_id)
);

create table public.stock_history (
  id            bigint generated always as identity primary key,
  stock_item_id uuid not null references public.stock_items (id) on delete cascade,
  old_status    public.stock_status,
  new_status    public.stock_status,
  old_price     numeric(10, 2),
  new_price     numeric(10, 2),
  changed_by    uuid references auth.users (id) on delete set null,
  changed_at    timestamptz not null default now()
);

-- Patient reports and anonymous search logs
create table public.reports (
  id            uuid primary key default gen_random_uuid(),
  stock_item_id uuid not null references public.stock_items (id) on delete cascade,
  reason        text not null check (reason in ('not_in_stock', 'wrong_price', 'pharmacy_closed', 'other')),
  note          text check (note is null or length(note) <= 500),
  status        public.report_status not null default 'open',
  created_at    timestamptz not null default now(),
  resolved_at   timestamptz,
  resolved_by   uuid references auth.users (id) on delete set null
);

create table public.search_logs (
  id           bigint generated always as identity primary key,
  query_text   text,
  product_id   uuid references public.drug_products (id) on delete set null,
  result_count integer not null default 0,
  created_at   timestamptz not null default now()
);

-- Indexes (location, lookups, spelling-tolerant search)
create index pharmacies_location_gix   on public.pharmacies using gist (location);
create index pharmacies_status_idx     on public.pharmacies (status);
create index stock_items_product_idx   on public.stock_items (product_id);
create index stock_history_item_idx    on public.stock_history (stock_item_id);
create index drug_products_generic_idx on public.drug_products (generic_id);
create index drug_requests_status_idx  on public.drug_requests (status);
create index drug_requests_pharm_idx   on public.drug_requests (pharmacy_id);
create index reports_status_idx        on public.reports (status);

create index drug_products_brand_trgm     on public.drug_products      using gin (brand_name extensions.gin_trgm_ops);
create index generic_products_name_trgm   on public.generic_products   using gin (name extensions.gin_trgm_ops);
create index active_ingredients_name_trgm on public.active_ingredients using gin (name extensions.gin_trgm_ops);
