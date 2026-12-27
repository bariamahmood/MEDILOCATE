-- =====================================================================
-- MediLocate · Query 6 · Make the administrator
-- Turns the account lubnazafar461@gmail.com into the admin.
-- =====================================================================

-- Create the profile if it is missing, or fix it if it exists,
-- and set its role to admin.
insert into public.profiles (id, full_name, role)
select u.id, 'MediLocate Administrator', 'admin'
from auth.users u
where u.email = 'lubnazafar461@gmail.com'
on conflict (id) do update set role = 'admin';

-- Check: you should see exactly ONE row with role = admin
select u.email, p.full_name, p.role
from public.profiles p
join auth.users u on u.id = p.id
where p.role = 'admin';