-- =====================================================================
-- MediLocate · Query 0 · RESET (development only)
-- File: supabase/scripts/reset_dev.sql
--
-- Deletes every MediLocate table, function, type and policy so you can
-- run Queries 1–5 again from a clean start.
-- !! It also deletes ALL DATA in those tables. Use it only while the
--    project is in development. NEVER run it once real pharmacies use it.
-- Safe to run even if some (or none) of the objects exist.
-- Login accounts (Authentication → Users) and the "licences" bucket stay.
-- =====================================================================

-- Trigger on Supabase's own users table
drop trigger if exists on_auth_user_created on auth.users;

-- Storage policies
drop policy if exists "licences: upload own folder" on storage.objects;
drop policy if exists "licences: read own or admin" on storage.objects;

-- Tables (cascade also removes their policies, triggers and indexes)
drop table if exists
  public.search_logs,
  public.reports,
  public.stock_history,
  public.stock_items,
  public.drug_requests,
  public.drug_products,
  public.generic_ingredients,
  public.generic_products,
  public.active_ingredients,
  public.profiles,
  public.pharmacies
cascade;

-- Functions
drop function if exists public.is_admin               cascade;
drop function if exists public.my_pharmacy_id         cascade;
drop function if exists public.handle_new_user        cascade;
drop function if exists public.guard_profile_update   cascade;
drop function if exists public.guard_pharmacy_update  cascade;
drop function if exists public.touch_stock_item       cascade;
drop function if exists public.log_stock_change       cascade;
drop function if exists public.check_chemical_shop_class cascade;
drop function if exists public.is_open_at             cascade;
drop function if exists public.search_drugs           cascade;
drop function if exists public.search_nearby          cascade;
drop function if exists public.find_alternatives      cascade;
drop function if exists public.register_pharmacy      cascade;
drop function if exists public.norm_text              cascade;
drop function if exists public.add_drug               cascade;
drop function if exists public.request_drug           cascade;
drop function if exists public.approve_drug_request   cascade;
drop function if exists public.reject_drug_request    cascade;
drop function if exists public.import_stock           cascade;

-- Types
drop type if exists
  public.user_role,
  public.pharmacy_type,
  public.pharmacy_status,
  public.stock_status,
  public.report_status,
  public.request_status,
  public.drug_class
cascade;
