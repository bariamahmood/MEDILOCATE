-- MediLocate · Query 5 · Private bucket for pharmacy licence files

-- Files are saved as  licences/<user id>/<file name>
insert into storage.buckets (id, name, public)
values ('licences', 'licences', false)
on conflict (id) do nothing;

-- Staff upload into their own folder only
create policy "licences: upload own folder"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'licences' and (storage.foldername(name))[1] = (select auth.uid())::text);

-- Staff read their own files; admin reads all (to verify the licence)
create policy "licences: read own or admin"
  on storage.objects for select to authenticated
  using (bucket_id = 'licences'
         and ((storage.foldername(name))[1] = (select auth.uid())::text or public.is_admin()));
