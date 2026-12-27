-- Backend tests
--
-- BEFORE running: create two test logins in
--   Authentication → Users → Add user → Create new user
--     staff1@test.com   (any password, tick "Auto Confirm User")
--     staff2@test.com   (any password, tick "Auto Confirm User")
--
-- What it does: plays the admin, two pharmacy staff and a patient,
-- tries every important rule, and records PASS or FAIL for each test.
-- At the end it UNDOES everything it created, so your database stays
-- clean. You can run it as many times as you like.
--


drop table if exists pg_temp.test_results;
create temp table test_results (n int, test text, result text, detail text);

do $$
declare
  e_admin  text := 'lubnazafar461@gmail.com';
  e_staff1 text := 'staff1@test.com';
  e_staff2 text := 'staff2@test.com';

  u_admin uuid; u_s1 uuid; u_s2 uuid;
  ph1 uuid; ph2 uuid; req uuid; v_pid uuid;
  cnt int; txt text; ok boolean;
  res text[] := '{}';   -- collected results; survive the final undo
  n int := 0;

begin
  select id into u_admin from auth.users where email = e_admin;
  select id into u_s1    from auth.users where email = e_staff1;
  select id into u_s2    from auth.users where email = e_staff2;
  if u_admin is null or u_s1 is null or u_s2 is null then
    raise exception 'Create the logins first: % / % / % (Authentication → Users)', e_admin, e_staff1, e_staff2;
  end if;

  begin   -- everything inside this block is undone at the end
    ---------------------------------------------------------------- 1
    n := n + 1;
    select count(*) into cnt from profiles where id in (u_s1, u_s2) and role = 'pharmacy_staff';
    res := res || format('%s|Sign-up gives new users the pharmacy_staff role|%s|%s of 2 staff profiles',
                         n, case when cnt = 2 then 'PASS' else 'FAIL' end, cnt);
    n := n + 1;
    select count(*) into cnt from profiles where id = u_admin and role = 'admin';
    res := res || format('%s|Admin account has the admin role|%s|', n, case when cnt = 1 then 'PASS' else 'FAIL' end);

    ---------------------------------------------------------------- staff 1 registers a pharmacy
    perform set_config('role', 'authenticated', true);
    perform set_config('request.jwt.claims', json_build_object('sub', u_s1, 'role', 'authenticated')::text, true);
    ph1 := register_pharmacy('TEST Kotokuraba Pharmacy', 'pharmacy', 'TEST-LIC-001', '0240000001',
                             'Kotokuraba, Cape Coast', 'CC-000-0001', 5.1053, -1.2466,
                             '{"mon":["00:00","24:00"],"tue":["00:00","24:00"],"wed":["00:00","24:00"],"thu":["00:00","24:00"],"fri":["00:00","24:00"],"sat":["00:00","24:00"],"sun":["00:00","24:00"]}');
    n := n + 1;
    select status::text into txt from pharmacies where id = ph1;
    res := res || format('%s|Staff 1 registers a pharmacy, it starts as pending|%s|status = %s',
                         n, case when txt = 'pending' then 'PASS' else 'FAIL' end, txt);

    -- staff 1 tries to verify their own pharmacy
    n := n + 1; ok := false;
    begin
      update pharmacies set status = 'verified' where id = ph1;
    exception when others then ok := true; txt := sqlerrm;
    end;
    res := res || format('%s|Staff cannot verify their own pharmacy|%s|%s', n, case when ok then 'PASS' else 'FAIL' end, coalesce(txt,''));

    -- staff 1 tries to become admin
    n := n + 1; ok := false; txt := null;
    begin
      update profiles set role = 'admin' where id = u_s1;
    exception when others then ok := true; txt := sqlerrm;
    end;
    res := res || format('%s|Staff cannot make themselves admin|%s|%s', n, case when ok then 'PASS' else 'FAIL' end, coalesce(txt,''));

    -- staff 1 uploads stock with the CSV pattern
    n := n + 1;
    select string_agg(r.result, ', ' order by r.row_no) into txt
    from import_stock('[
      {"brand_name":"Coartem","strength":"20mg/120mg","dosage_form":"tablet","price_ghs":"48.00","status":"in_stock"},
      {"brand_name":"Amoxil","strength":"500 mg","dosage_form":"capsule","price_ghs":"3.50"},
      {"brand_name":"Paracetamol","strength":"500mg","dosage_form":"Tablet","price_ghs":"0.50"},
      {"brand_name":"Made Up Brand","strength":"10 mg","dosage_form":"tablet","price_ghs":"5"},
      {"brand_name":"Amoxil","strength":"500 mg","dosage_form":"capsule","price_ghs":"abc"}]'::jsonb) r;
    res := res || format('%s|CSV upload: 3 added, 1 not in catalogue, 1 bad price|%s|%s', n,
                         case when txt = 'added, added, added, not_in_catalogue, error: price_ghs must be a number above 0, e.g. 25.50'
                              then 'PASS' else 'FAIL' end, txt);

    -- staff 1 requests a missing drug
    req := request_drug('Testocillin', 'Testocillin', '250 mg', 'tablet', 'Test Pharma', 'test request');
    n := n + 1;
    res := res || format('%s|Staff can request a missing drug|%s|', n, case when req is not null then 'PASS' else 'FAIL' end);

    n := n + 1; ok := false; txt := null;
    begin
      perform request_drug('Coartem', 'Artemether + Lumefantrine', '20 mg + 120 mg', 'tablet');
    exception when others then ok := true; txt := sqlerrm;
    end;
    res := res || format('%s|Requesting a drug already in the catalogue is refused|%s|%s', n, case when ok then 'PASS' else 'FAIL' end, coalesce(txt,''));

    ---------------------------------------------------------------- staff 2: a chemical shop
    perform set_config('request.jwt.claims', json_build_object('sub', u_s2, 'role', 'authenticated')::text, true);
    ph2 := register_pharmacy('TEST UCC Chemicals', 'chemical_shop', 'TEST-LIC-002', '0240000002',
                             'UCC Campus', 'CC-000-0002', 5.1157, -1.2903, '{}');
    n := n + 1;
    select string_agg(r.result, ', ' order by r.row_no) into txt
    from import_stock('[
      {"brand_name":"Lonart","strength":"20 mg/120 mg","dosage_form":"tablet","price_ghs":"35"},
      {"brand_name":"Amoxil","strength":"500 mg","dosage_form":"capsule","price_ghs":"3"}]'::jsonb) r;
    res := res || format('%s|Chemical shop: Class C allowed, Class A refused|%s|%s', n,
                         case when txt = 'added, error: chemical shops can only stock Class C (OTC) medicines'
                              then 'PASS' else 'FAIL' end, txt);

    n := n + 1;
    select count(*) into cnt from drug_requests;
    res := res || format('%s|Staff 2 cannot see staff 1''s drug requests|%s|sees %s', n, case when cnt = 0 then 'PASS' else 'FAIL' end, cnt);

    n := n + 1;
    update stock_items set price_ghs = 1 where pharmacy_id = ph1;
    get diagnostics cnt = row_count;
    res := res || format('%s|Staff 2 cannot change staff 1''s prices|%s|%s rows changed', n, case when cnt = 0 then 'PASS' else 'FAIL' end, cnt);

    n := n + 1; ok := false; txt := null;
    begin
      perform approve_drug_request(req, 'otc');
    exception when others then ok := true; txt := sqlerrm;
    end;
    res := res || format('%s|Staff cannot approve drug requests|%s|%s', n, case when ok then 'PASS' else 'FAIL' end, coalesce(txt,''));

    ---------------------------------------------------------------- patient (not logged in)
    perform set_config('role', 'anon', true);
    perform set_config('request.jwt.claims', json_build_object('role', 'anon')::text, true);
    n := n + 1;
    select count(*) into cnt from pharmacies where id in (ph1, ph2);
    res := res || format('%s|Patients cannot see pending pharmacies|%s|sees %s', n, case when cnt = 0 then 'PASS' else 'FAIL' end, cnt);

    ---------------------------------------------------------------- admin
    perform set_config('role', 'authenticated', true);
    perform set_config('request.jwt.claims', json_build_object('sub', u_admin, 'role', 'authenticated')::text, true);
    v_pid := approve_drug_request(req, 'prescription_only');
    n := n + 1;
    select count(*) into cnt from drug_products where id = v_pid and brand_name = 'Testocillin';
    res := res || format('%s|Admin approves the request, drug joins the catalogue|%s|', n, case when cnt = 1 then 'PASS' else 'FAIL' end);

    update pharmacies set status = 'verified' where id in (ph1, ph2);
    get diagnostics cnt = row_count;
    n := n + 1;
    res := res || format('%s|Admin verifies both pharmacies|%s|%s verified', n, case when cnt = 2 then 'PASS' else 'FAIL' end, cnt);

    ---------------------------------------------------------------- patient searches
    perform set_config('role', 'anon', true);
    perform set_config('request.jwt.claims', json_build_object('role', 'anon')::text, true);
    n := n + 1;
    select string_agg(s.brand_name || ' (' || s.drug_class || ')', ', ') into txt
    from search_drugs('coartem') s where s.brand_name = 'Coartem';
    res := res || format('%s|Search "coartem" finds Coartem with its class|%s|%s', n, case when txt = 'Coartem (otc)' then 'PASS' else 'FAIL' end, coalesce(txt,'nothing'));

    n := n + 1;
    select count(*) into cnt from search_drugs('paracetmol') s where s.brand_name = 'Paracetamol';
    res := res || format('%s|Misspelt search "paracetmol" still finds Paracetamol|%s|', n, case when cnt >= 1 then 'PASS' else 'FAIL' end);

    n := n + 1;
    select string_agg(s.pharmacy_name || ' GH¢' || s.price_ghs || ' ' || s.distance_km || ' km', ', ') into txt
    from search_nearby((select id from drug_products where brand_name = 'Coartem'), 5.1157, -1.2903, 10) s;
    res := res || format('%s|Nearby search shows Coartem at the verified pharmacy with price and distance|%s|%s',
                         n, case when txt like 'TEST Kotokuraba Pharmacy GH¢48.00%' then 'PASS' else 'FAIL' end, coalesce(txt,'nothing'));

    n := n + 1;
    select string_agg(a.brand_name || ' at ' || a.pharmacy_name, ', ') into txt
    from find_alternatives((select id from drug_products where brand_name = 'Coartem'), 5.1157, -1.2903, 10) a;
    res := res || format('%s|Alternatives for Coartem include Lonart at the chemical shop|%s|%s',
                         n, case when txt like '%Lonart at TEST UCC Chemicals%' then 'PASS' else 'FAIL' end, coalesce(txt,'nothing'));

    ---------------------------------------------------------------- audit trail
    perform set_config('role', 'postgres', true);
    n := n + 1;
    select count(*) into cnt from stock_history h join stock_items s on s.id = h.stock_item_id where s.pharmacy_id = ph1;
    res := res || format('%s|Every stock change is logged in stock_history|%s|%s entries', n, case when cnt >= 3 then 'PASS' else 'FAIL' end, cnt);

    -- undo everything above
    raise exception 'medilocate_test_undo';
  exception
    when others then
      if sqlerrm <> 'medilocate_test_undo' then
        res := res || format('%s|UNEXPECTED ERROR (test stopped here)|FAIL|%s', n + 1, sqlerrm);
      end if;
  end;

  perform set_config('role', 'postgres', true);
  insert into test_results
  select split_part(x, '|', 1)::int, split_part(x, '|', 2), split_part(x, '|', 3), split_part(x, '|', 4)
  from unnest(res) as x;
end $$;

select n as "#", test, result, detail from test_results order by n;
