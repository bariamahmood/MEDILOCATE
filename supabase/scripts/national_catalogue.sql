
-- MediLocate · Query 7 · National drug catalogue

-- Sources:
--   NHIS Medicines List 2025 (NHIA, March 2025)        → main source
--   Ghana Essential Medicines List, 7th Ed. 2017 (MOH) → medicines NHIS
--                                                        does not list
--   Vaccines and blood products are left out.
--
-- 797 medicines (generic products) + 7 common brands.
-- NO prices: each pharmacy sets its own. (NHIS prices are insurance
-- reimbursement prices, not shop prices.)
--
-- Unbranded medicines use the ingredient name as the brand, e.g. brand
-- "Paracetamol" = unbranded paracetamol 500 mg tablet.
--
-- add_drug(brand, ingredient(s), strength, form, class)
--   class: 'prescription_only' = A, 'pharmacist_only' = B, 'otc' = C
--
-- !! CLASSES ARE SUGGESTIONS made from general rules (injections and
--    antibiotics = A, common pain/malaria/vitamin/skin products = C ...).
--    They are NOT taken from the NHIS "Level of Prescribing" column,
--    which is about the type of health facility, not A/B/C.
--    A pharmacist must review them (see catalogue_review.csv) before
--    the app goes live. Change one in Table Editor → generic_products.
--
-- Needs: Queries 1–6 and migration 20261201000001_catalogue_matching.sql
-- =====================================================================

-- STEP 1: clear any earlier test catalogue (e.g. the 26-drug starter).
-- Refuses to run once pharmacies have stock or requests, so real data
-- can never be wiped by accident.
do $$
begin
  if exists (select 1 from public.stock_items) or exists (select 1 from public.drug_requests) then
    raise exception 'Catalogue is already in use (stock or requests exist). Add new drugs with add_drug instead of re-running this file.';
  end if;
  delete from public.drug_products;
  delete from public.generic_ingredients;
  delete from public.generic_products;
  delete from public.active_ingredients;
end $$;

-- STEP 2: the medicines (A–Z)

-- 5
select add_drug('5-Fluorouracil', '5-Fluorouracil', '50 mg/ml', 'injection', 'prescription_only');

-- A
select add_drug('Abacavir + Lamivudine', 'Abacavir + Lamivudine', '60 mg + 30 mg', 'tablet', 'prescription_only');
select add_drug('Abacavir + Lamivudine', 'Abacavir + Lamivudine', '600 mg + 300 mg', 'tablet', 'prescription_only');
select add_drug('Abatacept', 'Abatacept', '125 mg/ml', 'injection', 'prescription_only');
select add_drug('Acetazolamide', 'Acetazolamide', '500 mg', 'injection', 'prescription_only');
select add_drug('Acetazolamide', 'Acetazolamide', '250 mg', 'tablet', 'prescription_only');
select add_drug('Acetylcysteine', 'Acetylcysteine', '200 mg/ml', 'injection', 'prescription_only');
select add_drug('Acetylsalicylic Acid', 'Acetylsalicylic Acid', '75 mg', 'dispersible tablet', 'otc');
select add_drug('Acetylsalicylic Acid', 'Acetylsalicylic Acid', '300 mg', 'tablet', 'otc');
select add_drug('Actinomycin D', 'Actinomycin D', '0.5 mg', 'injection', 'prescription_only');
select add_drug('Activated Charcoal', 'Activated Charcoal', '50 g', 'powder', 'otc');
select add_drug('Acyclovir', 'Acyclovir', '5%', 'cream', 'prescription_only');
select add_drug('Acyclovir', 'Acyclovir', '3%', 'eye ointment', 'prescription_only');
select add_drug('Acyclovir', 'Acyclovir', '250 mg vial', 'injection', 'prescription_only');
select add_drug('Acyclovir', 'Acyclovir', '200 mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Acyclovir', 'Acyclovir', '200 mg', 'tablet', 'prescription_only');
select add_drug('Adalimumab', 'Adalimumab', '50 mg/ml', 'injection', 'prescription_only');
select add_drug('Adapalene', 'Adapalene', '0.1%', 'cream', 'pharmacist_only');
select add_drug('Adapalene', 'Adapalene', '0.1%', 'gel', 'pharmacist_only');
select add_drug('Adrenaline', 'Adrenaline', '1 mg/1 ml (1:1000)', 'injection', 'prescription_only');
select add_drug('Adrenaline', 'Adrenaline', '1:10,000', 'injection', 'prescription_only');
select add_drug('Adriamycin', 'Adriamycin', '10 mg', 'injection', 'prescription_only');
select add_drug('Adriamycin', 'Adriamycin', '50 mg', 'injection', 'prescription_only');
select add_drug('Albendazole', 'Albendazole', '100 mg/5 ml', 'syrup', 'otc');
select add_drug('Albendazole', 'Albendazole', '200 mg', 'tablet', 'otc');
select add_drug('Albendazole', 'Albendazole', '400 mg', 'tablet', 'otc');
select add_drug('Alendronate', 'Alendronate', 'standard', 'injection', 'prescription_only');
select add_drug('Alfuzosin', 'Alfuzosin', 'standard', 'tablet', 'prescription_only');
select add_drug('Allopurinol', 'Allopurinol', '100 mg', 'tablet', 'prescription_only');
select add_drug('Allopurinol', 'Allopurinol', '300 mg', 'tablet', 'prescription_only');
select add_drug('Alprazolam', 'Alprazolam', 'standard', 'tablet', 'prescription_only');
select add_drug('Alprostadil', 'Alprostadil', 'standard', 'tablet', 'prescription_only');
select add_drug('Aluminium Hydroxide', 'Aluminium Hydroxide', '500 mg', 'tablet', 'otc');
select add_drug('Amino Acid', 'Amino Acid', '10%', 'injection', 'prescription_only');
select add_drug('Amino Acid', 'Amino Acid', '20%', 'injection', 'prescription_only');
select add_drug('Aminophylline', 'Aminophylline', '250 mg/10 ml', 'injection', 'prescription_only');
select add_drug('Amiodarone', 'Amiodarone', '200 mg', 'tablet', 'prescription_only');
select add_drug('Amitriptyline', 'Amitriptyline', '10 mg', 'tablet', 'prescription_only');
select add_drug('Amitriptyline', 'Amitriptyline', '25 mg', 'tablet', 'prescription_only');
select add_drug('Amitriptyline', 'Amitriptyline', '50 mg', 'tablet', 'prescription_only');
select add_drug('Amlodipine', 'Amlodipine', '10 mg', 'tablet', 'prescription_only');
select add_drug('Amlodipine', 'Amlodipine', '5 mg', 'tablet', 'prescription_only');
select add_drug('Amodiaquine + Artesunate', 'Amodiaquine + Artesunate', '150 mg + 50 mg', 'granules', 'otc');
select add_drug('Amodiaquine + Artesunate', 'Amodiaquine + Artesunate', '75 mg + 25 mg', 'granules', 'otc');
select add_drug('Amodiaquine + Artesunate', 'Amodiaquine + Artesunate', '135 mg + 50 mg', 'tablet', 'otc');
select add_drug('Amodiaquine + Artesunate', 'Amodiaquine + Artesunate', '270 mg + 100 mg', 'tablet', 'otc');
select add_drug('Amodiaquine + Artesunate', 'Amodiaquine + Artesunate', '67.5 mg + 25 mg', 'tablet', 'otc');
select add_drug('Amoxicillin', 'Amoxicillin', '250 mg', 'capsule', 'prescription_only');
select add_drug('Amoxicillin', 'Amoxicillin', '500 mg', 'capsule', 'prescription_only');
select add_drug('Amoxicillin', 'Amoxicillin', '250 mg', 'dispersible tablet', 'prescription_only');
select add_drug('Amoxicillin', 'Amoxicillin', '125 mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Amoxicillin + Clavulanic Acid', 'Amoxicillin + Clavulanic Acid', '1.2 g', 'injection', 'prescription_only');
select add_drug('Amoxicillin + Clavulanic Acid', 'Amoxicillin + Clavulanic Acid', '500 mg + 100 mg', 'injection', 'prescription_only');
select add_drug('Amoxicillin + Clavulanic Acid', 'Amoxicillin + Clavulanic Acid', '250 mg + 62 mg', 'suspension', 'prescription_only');
select add_drug('Amoxicillin + Clavulanic Acid', 'Amoxicillin + Clavulanic Acid', '400 mg + 57 mg', 'suspension', 'prescription_only');
select add_drug('Amoxicillin + Clavulanic Acid', 'Amoxicillin + Clavulanic Acid', '500 mg + 125 mg', 'tablet', 'prescription_only');
select add_drug('Amoxicillin + Clavulanic Acid', 'Amoxicillin + Clavulanic Acid', '875 mg + 125 mg', 'tablet', 'prescription_only');
select add_drug('Ampicillin', 'Ampicillin', '500 mg', 'injection', 'prescription_only');
select add_drug('Anakinra', 'Anakinra', '150 mg/ml', 'injection', 'prescription_only');
select add_drug('Anastrozole', 'Anastrozole', '1 mg', 'tablet', 'prescription_only');
select add_drug('Anti RH Immunoglobulin', 'Anti RH Immunoglobulin', '1500 IU/5 ml', 'injection', 'prescription_only');
select add_drug('Anti Tetanus Serum', 'Anti Tetanus Serum', '1500 IU', 'injection', 'prescription_only');
select add_drug('Anti-Snake Serum (West African Polyvalent)', 'Anti-Snake Serum (West African Polyvalent)', '1500 IU/ml', 'injection', 'prescription_only');
select add_drug('Aqueous Cream', 'Aqueous Cream', 'standard', 'cream', 'otc');
select add_drug('Artemether', 'Artemether', '80 mg/ml', 'injection', 'prescription_only');
select add_drug('Artemether + Lumefantrine', 'Artemether + Lumefantrine', '20 mg + 120 mg', 'dispersible tablet', 'otc');
select add_drug('Artemether + Lumefantrine', 'Artemether + Lumefantrine', '(Powder For Reconstitution) 20 mg + 120 mg/5 ml', 'suspension', 'otc');
select add_drug('Artemether + Lumefantrine', 'Artemether + Lumefantrine', '20 mg + 120 mg', 'tablet', 'otc');
select add_drug('Artesunate', 'Artesunate', '120 mg', 'injection', 'prescription_only');
select add_drug('Artesunate', 'Artesunate', '30 mg', 'injection', 'prescription_only');
select add_drug('Artesunate', 'Artesunate', '60 mg', 'injection', 'prescription_only');
select add_drug('Artesunate', 'Artesunate', '100 mg', 'suppository', 'prescription_only');
select add_drug('Artesunate', 'Artesunate', '50 mg', 'suppository', 'prescription_only');
select add_drug('Atazanavir + Ritonavir', 'Atazanavir + Ritonavir', '300 mg + 100 mg', 'tablet', 'prescription_only');
select add_drug('Atenolol', 'Atenolol', '500 microgram/10 ml', 'injection', 'prescription_only');
select add_drug('Atenolol', 'Atenolol', '100 mg', 'tablet', 'prescription_only');
select add_drug('Atenolol', 'Atenolol', '25 mg', 'tablet', 'prescription_only');
select add_drug('Atenolol', 'Atenolol', '50 mg', 'tablet', 'prescription_only');
select add_drug('Atenolol + Hydrochlorothiazide', 'Atenolol + Hydrochlorothiazide', '100 mg + 25 mg', 'tablet', 'prescription_only');
select add_drug('Atenolol + Hydrochlorothiazide', 'Atenolol + Hydrochlorothiazide', '50 mg + 25 mg', 'tablet', 'prescription_only');
select add_drug('Atomoxetine', 'Atomoxetine', 'standard', 'tablet', 'prescription_only');
select add_drug('Atorvastatin', 'Atorvastatin', '10 mg', 'tablet', 'prescription_only');
select add_drug('Atorvastatin', 'Atorvastatin', '20 mg', 'tablet', 'prescription_only');
select add_drug('Atropine', 'Atropine', '1%', 'eye drops', 'prescription_only');
select add_drug('Atropine', 'Atropine', '0.6 mg/ml', 'injection', 'prescription_only');
select add_drug('Azathioprine', 'Azathioprine', '25 mg', 'injection', 'prescription_only');
select add_drug('Azathioprine', 'Azathioprine', '25 mg', 'tablet', 'prescription_only');
select add_drug('Azithromycin', 'Azithromycin', '250 mg', 'capsule', 'prescription_only');
select add_drug('Azithromycin', 'Azithromycin', '200 mg/5 ml/15 ml', 'suspension', 'prescription_only');
select add_drug('Azithromycin', 'Azithromycin', '200 mg/5 ml/30 ml', 'suspension', 'prescription_only');

-- B
select add_drug('Bacillus Calmette-Guerin', 'Bacillus Calmette-Guerin', '12.5 mg', 'injection', 'prescription_only');
select add_drug('Bacillus Calmette-Guerin', 'Bacillus Calmette-Guerin', '81 mg', 'injection', 'prescription_only');
select add_drug('Badoe''s Solution', 'Badoe''s Solution', '1000 ml', 'injection', 'prescription_only');
select add_drug('Beclometasone Dipropionate', 'Beclometasone Dipropionate', '100 microgram/metered dose', 'inhaler', 'prescription_only');
select add_drug('Beclometasone Dipropionate', 'Beclometasone Dipropionate', '200 microgram/metered dose', 'inhaler', 'prescription_only');
select add_drug('Beclometasone Dipropionate', 'Beclometasone Dipropionate', '50 microgram/metered dose', 'inhaler', 'prescription_only');
select add_drug('Belimumab', 'Belimumab', '120 mg', 'infusion', 'prescription_only');
select add_drug('Belimumab', 'Belimumab', '400 mg', 'infusion', 'prescription_only');
select add_drug('Bendroflumethiazide', 'Bendroflumethiazide', '2.5 mg', 'tablet', 'prescription_only');
select add_drug('Benzathine Benzylpenicillin', 'Benzathine Benzylpenicillin', '1.2 MU', 'injection', 'prescription_only');
select add_drug('Benzathine Benzylpenicillin', 'Benzathine Benzylpenicillin', '2.4 MU', 'injection', 'prescription_only');
select add_drug('Benzatropine', 'Benzatropine', '1 mg/ml', 'injection', 'prescription_only');
select add_drug('Benzatropine', 'Benzatropine', '2 mg', 'tablet', 'prescription_only');
select add_drug('Benzoic Acid + Salicylic Acid', 'Benzoic Acid + Salicylic Acid', '6% + 3%', 'ointment', 'otc');
select add_drug('Benzoyl Peroxide', 'Benzoyl Peroxide', '10%', 'cream', 'pharmacist_only');
select add_drug('Benzoyl Peroxide', 'Benzoyl Peroxide', '5%', 'cream', 'pharmacist_only');
select add_drug('Benzyl Benzoate', 'Benzyl Benzoate', '25%', 'lotion', 'otc');
select add_drug('Benzylpenicillin', 'Benzylpenicillin', '1 MU', 'injection', 'prescription_only');
select add_drug('Benzylpenicillin', 'Benzylpenicillin', '5 MU', 'injection', 'prescription_only');
select add_drug('Betamethasone Valerate', 'Betamethasone Valerate', '0.1%', 'cream', 'prescription_only');
select add_drug('Betaxolol', 'Betaxolol', '0.5%', 'eye drops', 'prescription_only');
select add_drug('Bicalutamide', 'Bicalutamide', '100 mg', 'tablet', 'prescription_only');
select add_drug('Bicalutamide', 'Bicalutamide', '50 mg', 'tablet', 'prescription_only');
select add_drug('Bimatoprost', 'Bimatoprost', '300 microgram/ml', 'eye drops', 'prescription_only');
select add_drug('Biperiden', 'Biperiden', '5 mg/ml', 'injection', 'prescription_only');
select add_drug('Biperiden', 'Biperiden', '2 mg', 'tablet', 'prescription_only');
select add_drug('Bisacodyl', 'Bisacodyl', '5 mg', 'tablet', 'otc');
select add_drug('Bisoprolol', 'Bisoprolol', '10 mg', 'tablet', 'prescription_only');
select add_drug('Bisoprolol', 'Bisoprolol', '5 mg', 'tablet', 'prescription_only');
select add_drug('Brinzolamide', 'Brinzolamide', '10 mg/ml', 'eye drops', 'prescription_only');
select add_drug('Bromocriptine', 'Bromocriptine', '2.5 mg', 'tablet', 'prescription_only');
select add_drug('Budesonide', 'Budesonide', '100 microgram', 'inhaler', 'prescription_only');
select add_drug('Budesonide', 'Budesonide', '200 microgram', 'inhaler', 'prescription_only');
select add_drug('Budesonide + Formoterol', 'Budesonide + Formoterol', '160 microgram/4.5 microgram', 'inhaler', 'prescription_only');
select add_drug('Budesonide + Formoterol', 'Budesonide + Formoterol', '80 microgram/4.5 microgram', 'inhaler', 'prescription_only');
select add_drug('Bupivacaine', 'Bupivacaine', '0.25% (plain)', 'injection', 'prescription_only');
select add_drug('Bupivacaine', 'Bupivacaine', '0.5% (heavy)', 'injection', 'prescription_only');
select add_drug('Bupivacaine', 'Bupivacaine', '5 mg/ml', 'injection', 'prescription_only');
select add_drug('Bupivacaine + Adrenaline', 'Bupivacaine + Adrenaline', '0.25% + 1:200 000', 'injection', 'prescription_only');
select add_drug('Bupivacaine + Adrenaline', 'Bupivacaine + Adrenaline', '0.5% + 1:200 000', 'injection', 'prescription_only');

-- C
select add_drug('Calamine', 'Calamine', '15%', 'cream', 'otc');
select add_drug('Calamine', 'Calamine', '15%', 'lotion', 'otc');
select add_drug('Calciferol', 'Calciferol', '10,000 units', 'tablet', 'prescription_only');
select add_drug('Calcium Carbonate', 'Calcium Carbonate', '500 mg', 'tablet', 'otc');
select add_drug('Calcium Gluconate', 'Calcium Gluconate', '100 mg/ml in 10 ml', 'injection', 'prescription_only');
select add_drug('Calcium With Vitamin D', 'Calcium With Vitamin D', '97 mg + 10 microgram', 'tablet', 'otc');
select add_drug('Candesartan', 'Candesartan', '16 mg', 'tablet', 'prescription_only');
select add_drug('Candesartan', 'Candesartan', '8 mg', 'tablet', 'prescription_only');
select add_drug('Capecitabine', 'Capecitabine', '500 mg', 'tablet', 'prescription_only');
select add_drug('Capreomycin', 'Capreomycin', 'standard', 'tablet', 'prescription_only');
select add_drug('Carbamazepine', 'Carbamazepine', '200 mg', 'sustained-release tablet', 'prescription_only');
select add_drug('Carbamazepine', 'Carbamazepine', '400 mg', 'sustained-release tablet', 'prescription_only');
select add_drug('Carbamazepine', 'Carbamazepine', '100 mg', 'tablet', 'prescription_only');
select add_drug('Carbamazepine', 'Carbamazepine', '200 mg', 'tablet', 'prescription_only');
select add_drug('Carbimazole', 'Carbimazole', '20 mg', 'tablet', 'prescription_only');
select add_drug('Carbimazole', 'Carbimazole', '5 mg', 'tablet', 'prescription_only');
select add_drug('Carbocisteine', 'Carbocisteine', '125 mg/5 ml', 'syrup', 'otc');
select add_drug('Carbocisteine', 'Carbocisteine', '250 mg/5 ml', 'syrup', 'otc');
select add_drug('Carboplatin', 'Carboplatin', '150 mg', 'injection', 'prescription_only');
select add_drug('Carboplatin', 'Carboplatin', '450 mg', 'injection', 'prescription_only');
select add_drug('Carvedilol', 'Carvedilol', '12.5 mg', 'tablet', 'prescription_only');
select add_drug('Carvedilol', 'Carvedilol', '3.125 mg', 'tablet', 'prescription_only');
select add_drug('Cefaclor', 'Cefaclor', '250 mg', 'capsule', 'prescription_only');
select add_drug('Cefaclor', 'Cefaclor', '500 mg', 'capsule', 'prescription_only');
select add_drug('Cefaclor', 'Cefaclor', '125 mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Cefaclor', 'Cefaclor', '250 mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Cefixime', 'Cefixime', '20 mg/ml', 'suspension', 'prescription_only');
select add_drug('Cefixime', 'Cefixime', '200 mg', 'tablet', 'prescription_only');
select add_drug('Cefotaxime', 'Cefotaxime', '1 g', 'injection', 'prescription_only');
select add_drug('Cefotaxime', 'Cefotaxime', '500 mg', 'injection', 'prescription_only');
select add_drug('Ceftriaxone', 'Ceftriaxone', '1 g', 'injection', 'prescription_only');
select add_drug('Ceftriaxone', 'Ceftriaxone', '500 mg', 'injection', 'prescription_only');
select add_drug('Cefuroxime', 'Cefuroxime', '1.5 g', 'injection', 'prescription_only');
select add_drug('Cefuroxime', 'Cefuroxime', '750 mg', 'injection', 'prescription_only');
select add_drug('Cefuroxime', 'Cefuroxime', '125 mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Cefuroxime', 'Cefuroxime', '125 mg', 'tablet', 'prescription_only');
select add_drug('Cefuroxime', 'Cefuroxime', '250 mg', 'tablet', 'prescription_only');
select add_drug('Celecoxib', 'Celecoxib', '100 mg', 'tablet', 'prescription_only');
select add_drug('Celecoxib', 'Celecoxib', '200 mg', 'tablet', 'prescription_only');
select add_drug('Cetirizine', 'Cetirizine', '5 mg/5 ml', 'syrup', 'otc');
select add_drug('Cetirizine', 'Cetirizine', '10 mg', 'tablet', 'otc');
select add_drug('Cetrimide', 'Cetrimide', 'standard', 'solution', 'otc');
select add_drug('Cetrimide + Chlorhexidine Gluconate', 'Cetrimide + Chlorhexidine Gluconate', '15% + 1.5%', 'solution', 'otc');
select add_drug('Chloral Hydrate', 'Chloral Hydrate', '28.66 mg/ml', 'oral solution', 'prescription_only');
select add_drug('Chloral Hydrate', 'Chloral Hydrate', '707 mg', 'tablet', 'prescription_only');
select add_drug('Chloramphenicol', 'Chloramphenicol', '5%', 'ear drops', 'prescription_only');
select add_drug('Chloramphenicol', 'Chloramphenicol', '0.5%', 'eye drops', 'prescription_only');
select add_drug('Chloramphenicol', 'Chloramphenicol', '1%', 'eye ointment', 'prescription_only');
select add_drug('Chloramphenicol', 'Chloramphenicol', '1 g', 'injection', 'prescription_only');
select add_drug('Chloramphenicol', 'Chloramphenicol', '125 mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Chlordiazepoxide Hydrochloride', 'Chlordiazepoxide Hydrochloride', '5 mg', 'tablet', 'prescription_only');
select add_drug('Chlorhexidine', 'Chlorhexidine', '1%', 'cream', 'otc');
select add_drug('Chlorhexidine', 'Chlorhexidine', '7.1% (digluconate) delivering 4% chlorhexidine', 'gel', 'otc');
select add_drug('Chlorhexidine', 'Chlorhexidine', '0.12%', 'mouthwash', 'otc');
select add_drug('Chlorhexidine', 'Chlorhexidine', '2.5%', 'solution', 'otc');
select add_drug('Chlorphenamine', 'Chlorphenamine', '2 mg/5 ml', 'syrup', 'otc');
select add_drug('Chlorphenamine', 'Chlorphenamine', '4 mg', 'tablet', 'otc');
select add_drug('Chlorpromazine', 'Chlorpromazine', '25 mg/ml in 2 ml', 'injection', 'prescription_only');
select add_drug('Chlorpromazine', 'Chlorpromazine', '100 mg', 'tablet', 'prescription_only');
select add_drug('Chlorpromazine', 'Chlorpromazine', '25 mg', 'tablet', 'prescription_only');
select add_drug('Chlorpromazine', 'Chlorpromazine', '50 mg', 'tablet', 'prescription_only');
select add_drug('Cholera Replacement Fluid', 'Cholera Replacement Fluid', '(5:4:1) 1 Litre', 'injection', 'prescription_only');
select add_drug('Cholera Replacement Fluid', 'Cholera Replacement Fluid', '(5:4:1) 500 ml', 'injection', 'prescription_only');
select add_drug('Ciclopirox Olamine', 'Ciclopirox Olamine', '1%', 'cream', 'pharmacist_only');
select add_drug('Cinnarizine', 'Cinnarizine', '15 mg', 'injection', 'prescription_only');
select add_drug('Ciprofloxacin', 'Ciprofloxacin', '0.3%', 'eye drops', 'prescription_only');
select add_drug('Ciprofloxacin', 'Ciprofloxacin', '2 mg/ml in 100 ml', 'infusion', 'prescription_only');
select add_drug('Ciprofloxacin', 'Ciprofloxacin', '250 mg', 'tablet', 'prescription_only');
select add_drug('Ciprofloxacin', 'Ciprofloxacin', '500 mg', 'tablet', 'prescription_only');
select add_drug('Ciprofloxacin + Tinidazole', 'Ciprofloxacin + Tinidazole', '500 mg + 500 mg', 'tablet', 'prescription_only');
select add_drug('Cisplatin', 'Cisplatin', '50 mg', 'injection', 'prescription_only');
select add_drug('Citalopram', 'Citalopram', '10 mg', 'tablet', 'prescription_only');
select add_drug('Citalopram', 'Citalopram', '20 mg', 'tablet', 'prescription_only');
select add_drug('Citalopram', 'Citalopram', '40 mg', 'tablet', 'prescription_only');
select add_drug('Clarithromycin', 'Clarithromycin', '250 mg', 'capsule', 'prescription_only');
select add_drug('Clarithromycin', 'Clarithromycin', '500 mg', 'capsule', 'prescription_only');
select add_drug('Clarithromycin', 'Clarithromycin', '125 mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Clindamycin', 'Clindamycin', '150 mg', 'capsule', 'prescription_only');
select add_drug('Clindamycin', 'Clindamycin', '150 mg/ml in 2 ml', 'injection', 'prescription_only');
select add_drug('Clindamycin', 'Clindamycin', '75 mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Clindamycin', 'Clindamycin', '1%', 'topical solution', 'prescription_only');
select add_drug('Clobetasol Propionate', 'Clobetasol Propionate', '0.05%', 'cream', 'prescription_only');
select add_drug('Clomifene Citrate', 'Clomifene Citrate', '50 mg', 'tablet', 'prescription_only');
select add_drug('Clonidine', 'Clonidine', '100 microgram', 'tablet', 'prescription_only');
select add_drug('Clonidine', 'Clonidine', '25 microgram', 'tablet', 'prescription_only');
select add_drug('Clonidine', 'Clonidine', 'standard', 'tablet', 'prescription_only');
select add_drug('Clopidogrel', 'Clopidogrel', '75 mg', 'tablet', 'prescription_only');
select add_drug('Clotrimazole', 'Clotrimazole', '1%', 'cream', 'otc');
select add_drug('Clotrimazole', 'Clotrimazole', '2%', 'cream', 'otc');
select add_drug('Clotrimazole', 'Clotrimazole', '100 mg', 'pessary', 'pharmacist_only');
select add_drug('Clotrimazole', 'Clotrimazole', '200 mg', 'pessary', 'pharmacist_only');
select add_drug('Clotrimazole', 'Clotrimazole', '500 mg', 'pessary', 'pharmacist_only');
select add_drug('Clotrimazole + Hydrocortisone', 'Clotrimazole + Hydrocortisone', '1% + 1%', 'cream', 'pharmacist_only');
select add_drug('Cloxacillin', 'Cloxacillin', '250 mg', 'injection', 'prescription_only');
select add_drug('Cloxacillin', 'Cloxacillin', '500 mg', 'injection', 'prescription_only');
select add_drug('Co-trimoxazole', 'Co-trimoxazole', '(200+40) mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Co-trimoxazole', 'Co-trimoxazole', '(400+80) mg', 'tablet', 'prescription_only');
select add_drug('Codeine', 'Codeine', '30 mg', 'tablet', 'prescription_only');
select add_drug('Codeine Containing Cough Preparations', 'Codeine Containing Cough Preparations', 'standard', 'syrup', 'prescription_only');
select add_drug('Colchicine', 'Colchicine', 'standard', 'tablet', 'prescription_only');
select add_drug('Conjugated Oestrogen', 'Conjugated Oestrogen', '625 microgram', 'tablet', 'prescription_only');
select add_drug('Conjugated Oestrogen', 'Conjugated Oestrogen', '625 microgram/g', 'vaginal cream', 'prescription_only');
select add_drug('Conjugated Oestrogen + Norgesterol', 'Conjugated Oestrogen + Norgesterol', '625 microgram + 150 microgram', 'tablet', 'prescription_only');
select add_drug('Corticosteroid + Antibiotic', 'Corticosteroid + Antibiotic', 'standard', 'eye drops', 'prescription_only');
select add_drug('Corticosteroid + Antibiotic', 'Corticosteroid + Antibiotic', 'standard', 'eye ointment', 'prescription_only');
select add_drug('Cyclizine', 'Cyclizine', '50 mg/ml', 'injection', 'prescription_only');
select add_drug('Cyclizine', 'Cyclizine', '50 mg', 'tablet', 'pharmacist_only');
select add_drug('Cyclobenzaprine', 'Cyclobenzaprine', 'standard', 'tablet', 'prescription_only');
select add_drug('Cyclopentolate', 'Cyclopentolate', '1%', 'eye drops', 'prescription_only');
select add_drug('Cyclophosphamide', 'Cyclophosphamide', '500 mg', 'injection', 'prescription_only');
select add_drug('Cycloserine', 'Cycloserine', '250 mg', 'capsule', 'prescription_only');
select add_drug('Cycloserine', 'Cycloserine', 'standard', 'tablet', 'prescription_only');
select add_drug('Cyclosporine', 'Cyclosporine', '50 mg/ml', 'injection', 'prescription_only');
select add_drug('Cyclosporine', 'Cyclosporine', '100 mg/ml', 'oral solution', 'prescription_only');
select add_drug('Cyclosporine', 'Cyclosporine', '10 mg', 'tablet', 'prescription_only');
select add_drug('Cyclosporine', 'Cyclosporine', '25 mg', 'tablet', 'prescription_only');

-- D
select add_drug('D-penicillamine', 'D-penicillamine', '125 mg', 'tablet', 'prescription_only');
select add_drug('Dalteparin', 'Dalteparin', '10 000 units/ml', 'injection', 'prescription_only');
select add_drug('Dalteparin', 'Dalteparin', '25 000 units/ml', 'injection', 'prescription_only');
select add_drug('Dalteparin', 'Dalteparin', '2500 units/ml', 'injection', 'prescription_only');
select add_drug('Dalteparin Sodium', 'Dalteparin Sodium', '5000 units/0.2 ml', 'injection', 'prescription_only');
select add_drug('Darrow''s Solution', 'Darrow''s Solution', 'Half Strength 250 ml', 'injection', 'prescription_only');
select add_drug('Denosumab', 'Denosumab', '60 mg/ml', 'injection', 'prescription_only');
select add_drug('Denosumab', 'Denosumab', '70 mg/ml', 'injection', 'prescription_only');
select add_drug('Desferrioxamine', 'Desferrioxamine', '500 mg', 'injection', 'prescription_only');
select add_drug('Dexamethasone', 'Dexamethasone', '1%', 'eye drops', 'prescription_only');
select add_drug('Dexamethasone', 'Dexamethasone', '1%', 'eye ointment', 'prescription_only');
select add_drug('Dexamethasone', 'Dexamethasone', '4 mg/ml', 'injection', 'prescription_only');
select add_drug('Dexamethasone', 'Dexamethasone', '8 mg/2 ml', 'injection', 'prescription_only');
select add_drug('Dexamethasone', 'Dexamethasone', '2 mg', 'tablet', 'prescription_only');
select add_drug('Dexamethasone', 'Dexamethasone', '4 mg', 'tablet', 'prescription_only');
select add_drug('Dexamethasone', 'Dexamethasone', '500 microgram', 'tablet', 'prescription_only');
select add_drug('Dextromethorphan Cough Syrup', 'Dextromethorphan Cough Syrup', 'standard', 'syrup', 'pharmacist_only');
select add_drug('Dextrose', 'Dextrose', '10% (250 ml)', 'infusion', 'prescription_only');
select add_drug('Dextrose', 'Dextrose', '10% (500 ml)', 'infusion', 'prescription_only');
select add_drug('Dextrose', 'Dextrose', '5% (250 ml)', 'infusion', 'prescription_only');
select add_drug('Dextrose', 'Dextrose', '5% (500 ml)', 'infusion', 'prescription_only');
select add_drug('Dextrose', 'Dextrose', '50% (250 ml)', 'infusion', 'prescription_only');
select add_drug('Dextrose In Sodium Chloride', 'Dextrose In Sodium Chloride', '4.3% in 0.18% (250 ml)', 'infusion', 'prescription_only');
select add_drug('Dextrose In Sodium Chloride', 'Dextrose In Sodium Chloride', '5% in 0.9% (500 ml)', 'infusion', 'prescription_only');
select add_drug('Diazepam', 'Diazepam', '5 mg/ml in 2 ml', 'injection', 'prescription_only');
select add_drug('Diazepam', 'Diazepam', '2 mg/ml in 1.25 ml', 'rectal tube', 'prescription_only');
select add_drug('Diazepam', 'Diazepam', '10 mg', 'tablet', 'prescription_only');
select add_drug('Diazepam', 'Diazepam', '5 mg', 'tablet', 'prescription_only');
select add_drug('Diclofenac', 'Diclofenac', '75 mg', 'capsule', 'pharmacist_only');
select add_drug('Diclofenac', 'Diclofenac', 'standard', 'gel', 'pharmacist_only');
select add_drug('Diclofenac', 'Diclofenac', '75 mg/3 ml', 'injection', 'prescription_only');
select add_drug('Diclofenac', 'Diclofenac', '100 mg', 'suppository', 'pharmacist_only');
select add_drug('Diclofenac', 'Diclofenac', '50 mg', 'suppository', 'pharmacist_only');
select add_drug('Diclofenac', 'Diclofenac', '50 mg', 'tablet', 'pharmacist_only');
select add_drug('Diethylstilboestrol', 'Diethylstilboestrol', '1 mg', 'tablet', 'prescription_only');
select add_drug('Diethylstilboestrol', 'Diethylstilboestrol', '5 mg', 'tablet', 'prescription_only');
select add_drug('Digoxin', 'Digoxin', '50 microgram/ml', 'elixir', 'prescription_only');
select add_drug('Digoxin', 'Digoxin', '125 microgram', 'tablet', 'prescription_only');
select add_drug('Digoxin', 'Digoxin', '250 microgram', 'tablet', 'prescription_only');
select add_drug('Digoxin', 'Digoxin', '62.5 microgram', 'tablet', 'prescription_only');
select add_drug('Dihydroartemisinin + Piperaquine', 'Dihydroartemisinin + Piperaquine', '10 mg + 80 mg', 'granules', 'otc');
select add_drug('Dihydrocodeine', 'Dihydrocodeine', '30 mg', 'tablet', 'prescription_only');
select add_drug('Diloxanide Furoate', 'Diloxanide Furoate', 'standard', 'suspension', 'prescription_only');
select add_drug('Diloxanide Furoate', 'Diloxanide Furoate', 'standard', 'tablet', 'prescription_only');
select add_drug('Diphtheria Antitoxin', 'Diphtheria Antitoxin', 'standard', 'infusion', 'prescription_only');
select add_drug('Disopyramide', 'Disopyramide', '100 mg', 'capsule', 'prescription_only');
select add_drug('Disopyramide Phosphate', 'Disopyramide Phosphate', '10 mg/ml in 5 ml', 'injection', 'prescription_only');
select add_drug('Dobutamine', 'Dobutamine', '5 mg/ml', 'infusion', 'prescription_only');
select add_drug('Docetaxel', 'Docetaxel', '20 mg/ml', 'injection', 'prescription_only');
select add_drug('Domperidone', 'Domperidone', '10 mg', 'tablet', 'pharmacist_only');
select add_drug('Dopamine', 'Dopamine', '40 mg/ml in 5 ml', 'injection', 'prescription_only');
select add_drug('Dorzolamide', 'Dorzolamide', '20 mg/ml', 'eye drops', 'prescription_only');
select add_drug('Doxapram', 'Doxapram', '20 mg/ml in 5 ml', 'injection', 'prescription_only');
select add_drug('Doxorubicin', 'Doxorubicin', '50 mg', 'injection', 'prescription_only');
select add_drug('Doxycycline', 'Doxycycline', '100 mg', 'capsule', 'prescription_only');
select add_drug('Duloxetine Hydrochloride', 'Duloxetine Hydrochloride', '20 mg', 'tablet', 'prescription_only');
select add_drug('Duloxetine Hydrochloride', 'Duloxetine Hydrochloride', '30 mg', 'tablet', 'prescription_only');

-- E
select add_drug('Efavirenz', 'Efavirenz', '200 mg', 'tablet', 'prescription_only');
select add_drug('Efavirenz', 'Efavirenz', '50 mg', 'tablet', 'prescription_only');
select add_drug('Efavirenz', 'Efavirenz', '600 mg', 'tablet', 'prescription_only');
select add_drug('Emtricitabine + Tenofovir', 'Emtricitabine + Tenofovir', '200 mg + 300 mg', 'tablet', 'prescription_only');
select add_drug('Enalapril', 'Enalapril', '10 mg', 'tablet', 'prescription_only');
select add_drug('Enalapril', 'Enalapril', '2.5 mg', 'tablet', 'prescription_only');
select add_drug('Enoxaparin', 'Enoxaparin', '100 mg/ml', 'injection', 'prescription_only');
select add_drug('Enoxaparin Sodium', 'Enoxaparin Sodium', '40 mg/0.4 ml', 'injection', 'prescription_only');
select add_drug('Entecavir', 'Entecavir', '50 microgram/ml', 'tablet', 'prescription_only');
select add_drug('Entecavir', 'Entecavir', '500 microgram', 'tablet', 'prescription_only');
select add_drug('Ephedrine', 'Ephedrine', '30 mg/ml', 'injection', 'prescription_only');
select add_drug('Ephedrine', 'Ephedrine', '0.5%', 'nasal drops', 'pharmacist_only');
select add_drug('Ephedrine', 'Ephedrine', '1%', 'nasal drops', 'pharmacist_only');
select add_drug('Ergometrine', 'Ergometrine', '0.2 mg/ml', 'injection', 'prescription_only');
select add_drug('Ergometrine', 'Ergometrine', '0.5 mg/ml', 'injection', 'prescription_only');
select add_drug('Ergometrine', 'Ergometrine', '0.5 mg', 'tablet', 'prescription_only');
select add_drug('Ergotamine', 'Ergotamine', '2 mg', 'tablet', 'prescription_only');
select add_drug('Erythromycin', 'Erythromycin', '125 mg/5 ml', 'syrup', 'prescription_only');
select add_drug('Erythromycin', 'Erythromycin', '250 mg', 'tablet', 'prescription_only');
select add_drug('Esomeprazole', 'Esomeprazole', '20 mg', 'capsule', 'pharmacist_only');
select add_drug('Esomeprazole', 'Esomeprazole', '40 mg', 'capsule', 'pharmacist_only');
select add_drug('Etanercept', 'Etanercept', '50 mg/ml', 'injection', 'prescription_only');
select add_drug('Ethambutol', 'Ethambutol', '100 mg', 'tablet', 'prescription_only');
select add_drug('Ethambutol', 'Ethambutol', '400 mg', 'tablet', 'prescription_only');
select add_drug('Ethanol', 'Ethanol', '10%', 'solution', 'prescription_only');
select add_drug('Ethinylestradiol + Levonorgestrel', 'Ethinylestradiol + Levonorgestrel', 'standard', 'injection', 'prescription_only');
select add_drug('Ethinylestradiol + Levonorgestrel', 'Ethinylestradiol + Levonorgestrel', 'standard', 'tablet', 'pharmacist_only');
select add_drug('Ethinylestradiol + Norethisterone', 'Ethinylestradiol + Norethisterone', 'standard', 'tablet', 'pharmacist_only');
select add_drug('Ethionamide', 'Ethionamide', 'standard', 'tablet', 'prescription_only');
select add_drug('Ethosuximide', 'Ethosuximide', '250 mg/5 ml', 'syrup', 'prescription_only');
select add_drug('Ethosuximide', 'Ethosuximide', '250 mg', 'tablet', 'prescription_only');
select add_drug('Etoposide', 'Etoposide', '100 mg', 'injection', 'prescription_only');

-- F
select add_drug('Fentanyl', 'Fentanyl', '50 microgram', 'injection', 'prescription_only');
select add_drug('Ferric Ammonium Citrate', 'Ferric Ammonium Citrate', 'standard', 'mixture', 'otc');
select add_drug('Ferrous Fumarate', 'Ferrous Fumarate', '100 mg', 'tablet', 'otc');
select add_drug('Ferrous Sulphate', 'Ferrous Sulphate', '60 mg/5 ml', 'syrup', 'otc');
select add_drug('Ferrous Sulphate', 'Ferrous Sulphate', '60 mg', 'tablet', 'otc');
select add_drug('Ferrous Sulphate + Folic Acid', 'Ferrous Sulphate + Folic Acid', '50 mg + 400 microgram', 'tablet', 'otc');
select add_drug('Finasteride', 'Finasteride', '5 mg', 'tablet', 'prescription_only');
select add_drug('Flucloxacillin', 'Flucloxacillin', '250 mg', 'capsule', 'prescription_only');
select add_drug('Flucloxacillin', 'Flucloxacillin', '250 mg', 'injection', 'prescription_only');
select add_drug('Flucloxacillin', 'Flucloxacillin', '500 mg', 'injection', 'prescription_only');
select add_drug('Flucloxacillin', 'Flucloxacillin', '125 mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Fluconazole', 'Fluconazole', '150 mg', 'capsule', 'prescription_only');
select add_drug('Fluconazole', 'Fluconazole', '200 mg', 'capsule', 'prescription_only');
select add_drug('Fluconazole', 'Fluconazole', '10 mg/ml', 'suspension', 'prescription_only');
select add_drug('Fluconazole', 'Fluconazole', '50 mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Fluconazole', 'Fluconazole', '50 mg', 'tablet', 'prescription_only');
select add_drug('Fludrocortisone', 'Fludrocortisone', '100 microgram', 'tablet', 'prescription_only');
select add_drug('Flumazenil', 'Flumazenil', '0.2 mg', 'injection', 'prescription_only');
select add_drug('Fluorescein', 'Fluorescein', 'standard', 'eye drops', 'prescription_only');
select add_drug('Fluorescein', 'Fluorescein', '2%', 'solution', 'prescription_only');
select add_drug('Fluoxetine', 'Fluoxetine', '20 mg', 'capsule', 'prescription_only');
select add_drug('Flupenthixol Decanoate', 'Flupenthixol Decanoate', '20 mg/ml', 'injection', 'prescription_only');
select add_drug('Flupentixol', 'Flupentixol', '1 mg', 'tablet', 'prescription_only');
select add_drug('Flupentixol', 'Flupentixol', '500 microgram', 'tablet', 'prescription_only');
select add_drug('Fluphenazine Decanoate', 'Fluphenazine Decanoate', '25 mg/ml', 'injection', 'prescription_only');
select add_drug('Flutamide', 'Flutamide', '250 mg', 'tablet', 'prescription_only');
select add_drug('Fluticasone', 'Fluticasone', '125 microgram (120 Dose)', 'inhaler', 'prescription_only');
select add_drug('Fluticasone', 'Fluticasone', '250 microgram (120 Dose)', 'inhaler', 'prescription_only');
select add_drug('Fluticasone + Salmeterol', 'Fluticasone + Salmeterol', '250 microgram/50 microgram', 'inhaler', 'prescription_only');
select add_drug('Fluvastatin', 'Fluvastatin', '20 mg', 'capsule', 'prescription_only');
select add_drug('Folic Acid', 'Folic Acid', '5 mg', 'tablet', 'otc');
select add_drug('Furosemide', 'Furosemide', '10 mg/ml in 2 ml', 'injection', 'prescription_only');
select add_drug('Furosemide', 'Furosemide', '40 mg', 'tablet', 'prescription_only');
select add_drug('Fusidic Acid', 'Fusidic Acid', '2%', 'cream', 'pharmacist_only');

-- G
select add_drug('Gabapentin', 'Gabapentin', 'standard', 'tablet', 'prescription_only');
select add_drug('Gelatin', 'Gelatin', 'standard', 'infusion', 'prescription_only');
select add_drug('Gentamicin', 'Gentamicin', '0.3%', 'ear drops', 'prescription_only');
select add_drug('Gentamicin', 'Gentamicin', '0.3%', 'eye drops', 'prescription_only');
select add_drug('Gentamicin', 'Gentamicin', '40 mg/ml in 2 ml', 'injection', 'prescription_only');
select add_drug('Glibenclamide', 'Glibenclamide', '5 mg', 'tablet', 'prescription_only');
select add_drug('Gliclazide', 'Gliclazide', '80 mg', 'tablet', 'prescription_only');
select add_drug('Glimepiride', 'Glimepiride', '1 mg', 'tablet', 'prescription_only');
select add_drug('Glimepiride', 'Glimepiride', '2 mg', 'tablet', 'prescription_only');
select add_drug('Glimepiride', 'Glimepiride', '3 mg', 'tablet', 'prescription_only');
select add_drug('Glimepiride', 'Glimepiride', '4 mg', 'tablet', 'prescription_only');
select add_drug('Glucagon', 'Glucagon', '1 mg', 'injection', 'prescription_only');
select add_drug('Glycerol', 'Glycerol', '1 g', 'suppository', 'otc');
select add_drug('Glycerol', 'Glycerol', '2 g', 'suppository', 'otc');
select add_drug('Glycerol', 'Glycerol', '4 g', 'suppository', 'otc');
select add_drug('Glyceryl Trinitrate', 'Glyceryl Trinitrate', '500 microgram', 'sublingual tablet', 'prescription_only');
select add_drug('Golimumab', 'Golimumab', '100 mg/ml', 'injection', 'prescription_only');
select add_drug('Goserelin', 'Goserelin', '10.8 mg', 'injection', 'prescription_only');
select add_drug('Goserelin', 'Goserelin', '3.6 mg', 'injection', 'prescription_only');
select add_drug('Granisetron', 'Granisetron', '1 mg/1 ml', 'injection', 'prescription_only');
select add_drug('Granisetron', 'Granisetron', '1 mg', 'tablet', 'prescription_only');
select add_drug('Griseofulvin', 'Griseofulvin', '125 mg/5 ml', 'suspension', 'prescription_only');
select add_drug('Griseofulvin', 'Griseofulvin', '125 mg', 'tablet', 'prescription_only');
select add_drug('Griseofulvin', 'Griseofulvin', '500 mg', 'tablet', 'prescription_only');
select add_drug('Guaifenesin Expectorant', 'Guaifenesin Expectorant', 'standard', 'syrup', 'otc');

-- H
select add_drug('Haloperidol', 'Haloperidol', '5 mg/5 ml', 'injection', 'prescription_only');
select add_drug('Haloperidol', 'Haloperidol', '0.5 mg', 'tablet', 'prescription_only');
select add_drug('Haloperidol', 'Haloperidol', '10 mg', 'tablet', 'prescription_only');
select add_drug('Haloperidol', 'Haloperidol', '5 mg', 'tablet', 'prescription_only');
select add_drug('Heparin', 'Heparin', '1000 units/ml in 5 ml', 'injection', 'prescription_only');
select add_drug('Heparin', 'Heparin', '5000 units/ml in 1 ml', 'injection', 'prescription_only');
select add_drug('Heparin', 'Heparin', '5000 units/ml in 5 ml', 'injection', 'prescription_only');
select add_drug('Human Immune Tetanus Globulins', 'Human Immune Tetanus Globulins', '250 IU/ml', 'injection', 'prescription_only');
select add_drug('Human Immune Tetanus Globulins', 'Human Immune Tetanus Globulins', '500 IU/ml', 'injection', 'prescription_only');
select add_drug('Hydralazine', 'Hydralazine', '20 mg', 'injection', 'prescription_only');
select add_drug('Hydralazine', 'Hydralazine', '25 mg', 'tablet', 'prescription_only');
select add_drug('Hydrochlorothiazide', 'Hydrochlorothiazide', '12.5 mg', 'tablet', 'prescription_only');
select add_drug('Hydrochlorothiazide', 'Hydrochlorothiazide', '25 mg', 'tablet', 'prescription_only');
select add_drug('Hydrocortisone', 'Hydrocortisone', '1%', 'cream', 'pharmacist_only');
select add_drug('Hydrocortisone', 'Hydrocortisone', '1%', 'eye drops', 'prescription_only');
select add_drug('Hydrocortisone', 'Hydrocortisone', '1%', 'eye ointment', 'prescription_only');
select add_drug('Hydrocortisone Sodium Succinate', 'Hydrocortisone Sodium Succinate', '100 mg', 'injection', 'prescription_only');
select add_drug('Hydroxocobalamin', 'Hydroxocobalamin', '1 mg/ml', 'injection', 'prescription_only');
select add_drug('Hydroxycarbamide', 'Hydroxycarbamide', '500 mg', 'capsule', 'prescription_only');
select add_drug('Hydroxychloroquine', 'Hydroxychloroquine', '200 mg', 'tablet', 'prescription_only');
select add_drug('Hydroxymethyl Cellulose', 'Hydroxymethyl Cellulose', '0.3%', 'eye drops', 'pharmacist_only');
select add_drug('Hydroxyurea', 'Hydroxyurea', '500 mg', 'capsule', 'prescription_only');
select add_drug('Hyoscine Butylbromide', 'Hyoscine Butylbromide', '20 mg/ml', 'injection', 'prescription_only');
select add_drug('Hyoscine Butylbromide', 'Hyoscine Butylbromide', '10 mg', 'tablet', 'pharmacist_only');
select add_drug('Hypertonic Saline', 'Hypertonic Saline', '3%', 'injection', 'prescription_only');

-- I
select add_drug('Ibuprofen', 'Ibuprofen', '100 mg/5 ml', 'suspension', 'pharmacist_only');
select add_drug('Ibuprofen', 'Ibuprofen', '200 mg', 'tablet', 'pharmacist_only');
select add_drug('Ibuprofen', 'Ibuprofen', '400 mg', 'tablet', 'pharmacist_only');
select add_drug('Imipramine', 'Imipramine', '25 mg', 'tablet', 'prescription_only');
select add_drug('Imiquimod', 'Imiquimod', '5%', 'cream', 'prescription_only');
select add_drug('Indomethacin', 'Indomethacin', '25 mg', 'tablet', 'prescription_only');
select add_drug('Indomethacin', 'Indomethacin', '75 mg', 'tablet', 'prescription_only');
select add_drug('Infliximab', 'Infliximab', '100 mg', 'injection', 'prescription_only');
select add_drug('Insulin Aspart', 'Insulin Aspart', '100 units/ml', 'injection', 'prescription_only');
select add_drug('Insulin Detemir', 'Insulin Detemir', '100 units/ml', 'injection', 'prescription_only');
select add_drug('Insulin Glargine', 'Insulin Glargine', '100 units/ml', 'injection', 'prescription_only');
select add_drug('Insulin Lispro', 'Insulin Lispro', '100 units/ml', 'injection', 'prescription_only');
select add_drug('Insulin Premixed (30/70)', 'Insulin Premixed (30/70)', '100 units/ml', 'injection', 'prescription_only');
select add_drug('Insulin Soluble', 'Insulin Soluble', '100 units/ml in 10 ml', 'injection', 'prescription_only');
select add_drug('Intralipid', 'Intralipid', 'standard', 'solution', 'prescription_only');
select add_drug('Intravenous Immunoglobulin', 'Intravenous Immunoglobulin', 'standard', 'injection', 'prescription_only');
select add_drug('Ipratropium Bromide', 'Ipratropium Bromide', '250 microgram', 'nebuliser solution', 'prescription_only');
select add_drug('Ipratropium Bromide', 'Ipratropium Bromide', '500 microgram', 'nebuliser solution', 'prescription_only');
select add_drug('Iron (III) Polymaltose Complex', 'Iron (III) Polymaltose Complex', 'standard', 'capsule', 'otc');
select add_drug('Iron (III) Polymaltose Complex', 'Iron (III) Polymaltose Complex', 'standard', 'suspension', 'otc');
select add_drug('Iron Dextran', 'Iron Dextran', '100 mg/2 ml', 'injection', 'prescription_only');
select add_drug('Iron Sucrose', 'Iron Sucrose', '20 mg/ml', 'injection', 'prescription_only');
select add_drug('Isoniazid', 'Isoniazid', '100 mg', 'tablet', 'prescription_only');
select add_drug('Isoniazid', 'Isoniazid', '300 mg', 'tablet', 'prescription_only');
select add_drug('Isophane Insulin', 'Isophane Insulin', '100 units/ml', 'injection', 'prescription_only');
select add_drug('Isophane Insulin', 'Isophane Insulin', '100 units/ml in 10 ml', 'injection', 'prescription_only');
select add_drug('Isosorbide Dinitrate', 'Isosorbide Dinitrate', '10 mg', 'tablet', 'prescription_only');
select add_drug('Itraconazole', 'Itraconazole', '100 mg', 'capsule', 'prescription_only');
select add_drug('Itraconazole', 'Itraconazole', '10 mg/ml', 'suspension', 'prescription_only');

-- K
select add_drug('Kanamycin', 'Kanamycin', 'standard', 'tablet', 'prescription_only');
select add_drug('Ketamine', 'Ketamine', '10 mg/ml', 'injection', 'prescription_only');
select add_drug('Ketamine', 'Ketamine', '50 mg/ml', 'injection', 'prescription_only');
select add_drug('Ketoconazole', 'Ketoconazole', '30 g', 'cream', 'pharmacist_only');
select add_drug('Ketoconazole', 'Ketoconazole', '200 mg', 'tablet', 'prescription_only');

-- L
select add_drug('Labetalol', 'Labetalol', '5 mg/ml in 20 ml', 'injection', 'prescription_only');
select add_drug('Labetalol', 'Labetalol', '100 mg', 'tablet', 'prescription_only');
select add_drug('Labetalol', 'Labetalol', '200 mg', 'tablet', 'prescription_only');
select add_drug('Lactulose', 'Lactulose', '3.1–3.7 g/5 ml', 'liquid', 'pharmacist_only');
select add_drug('Lamivudine', 'Lamivudine', '150 mg', 'tablet', 'prescription_only');
select add_drug('Lamivudine + Tenofovir', 'Lamivudine + Tenofovir', '150 mg + 300 mg', 'tablet', 'prescription_only');
select add_drug('Lamotrigine', 'Lamotrigine', '100 mg', 'tablet', 'prescription_only');
select add_drug('Latanoprost', 'Latanoprost', '50 microgram/ml', 'eye drops', 'prescription_only');
select add_drug('Leflunomide', 'Leflunomide', '10 mg', 'tablet', 'prescription_only');
select add_drug('Leflunomide', 'Leflunomide', '100 mg', 'tablet', 'prescription_only');
select add_drug('Leflunomide', 'Leflunomide', '15 mg', 'tablet', 'prescription_only');
select add_drug('Leuprolide Acetate', 'Leuprolide Acetate', '3.75 mg/ml', 'injection', 'prescription_only');
select add_drug('Levetiracetam', 'Levetiracetam', '100 mg/ml', 'injection', 'prescription_only');
select add_drug('Levetiracetam', 'Levetiracetam', '100 mg/ml', 'oral solution', 'prescription_only');
select add_drug('Levetiracetam', 'Levetiracetam', '250 mg', 'tablet', 'prescription_only');
select add_drug('Levetiracetam', 'Levetiracetam', '750 mg', 'tablet', 'prescription_only');
select add_drug('Levobunolol', 'Levobunolol', '0.5%', 'eye drops', 'prescription_only');
select add_drug('Levofloxacin', 'Levofloxacin', '500 mg', 'infusion', 'prescription_only');
select add_drug('Levothyroxine', 'Levothyroxine', '100 microgram', 'tablet', 'prescription_only');
select add_drug('Levothyroxine', 'Levothyroxine', '50 microgram', 'tablet', 'prescription_only');
select add_drug('Levothyroxine Sodium', 'Levothyroxine Sodium', '100 microgram', 'tablet', 'prescription_only');
select add_drug('Levothyroxine Sodium', 'Levothyroxine Sodium', '25 microgram', 'tablet', 'prescription_only');
select add_drug('Levothyroxine Sodium', 'Levothyroxine Sodium', '50 microgram', 'tablet', 'prescription_only');
select add_drug('Lidocaine', 'Lidocaine', '2%', 'cream', 'pharmacist_only');
select add_drug('Lidocaine', 'Lidocaine', '4%', 'gel', 'pharmacist_only');
select add_drug('Lidocaine + Adrenaline', 'Lidocaine + Adrenaline', '10 mg/ml + 5 microgram/ml', 'injection', 'prescription_only');
select add_drug('Lidocaine + Adrenaline', 'Lidocaine + Adrenaline', '20 mg/ml + 5 microgram/ml', 'injection', 'prescription_only');
select add_drug('Lisinopril', 'Lisinopril', '10 mg', 'tablet', 'prescription_only');
select add_drug('Lisinopril', 'Lisinopril', '2.5 mg', 'tablet', 'prescription_only');
select add_drug('Lisinopril', 'Lisinopril', '20 mg', 'tablet', 'prescription_only');
select add_drug('Lisinopril', 'Lisinopril', '5 mg', 'tablet', 'prescription_only');
select add_drug('Lisinopril + Hydrochlorothiazide', 'Lisinopril + Hydrochlorothiazide', '10 mg + 12.5 mg', 'tablet', 'prescription_only');
select add_drug('Lisinopril + Hydrochlorothiazide', 'Lisinopril + Hydrochlorothiazide', '20 mg + 12.5 mg', 'tablet', 'prescription_only');
select add_drug('Lodoxamide', 'Lodoxamide', '0.1%', 'eye drops', 'prescription_only');
select add_drug('Lopinavir + Ritonavir', 'Lopinavir + Ritonavir', '100 mg + 25 mg', 'tablet', 'prescription_only');
select add_drug('Lopinavir + Ritonavir', 'Lopinavir + Ritonavir', '200 mg + 50 mg', 'tablet', 'prescription_only');
select add_drug('Lorazepam', 'Lorazepam', '4 mg/ml in 1 ml', 'injection', 'prescription_only');
select add_drug('Lorazepam', 'Lorazepam', '1 mg', 'tablet', 'prescription_only');
select add_drug('Lorazepam', 'Lorazepam', '2 mg', 'tablet', 'prescription_only');
select add_drug('Lorazepam', 'Lorazepam', '2.5 mg', 'tablet', 'prescription_only');
select add_drug('Losartan', 'Losartan', '100 mg', 'tablet', 'prescription_only');
select add_drug('Losartan', 'Losartan', '25 mg', 'tablet', 'prescription_only');
select add_drug('Losartan', 'Losartan', '50 mg', 'tablet', 'prescription_only');

-- M
select add_drug('Magnesium Sulphate', 'Magnesium Sulphate', '20% (10 ml)', 'injection', 'prescription_only');
select add_drug('Magnesium Sulphate', 'Magnesium Sulphate', '50% (10 ml)', 'injection', 'prescription_only');
select add_drug('Magnesium Sulphate', 'Magnesium Sulphate', 'standard', 'powder', 'otc');
select add_drug('Magnesium Trisilicate', 'Magnesium Trisilicate', 'standard', 'mixture', 'otc');
select add_drug('Magnesium Trisilicate', 'Magnesium Trisilicate', '500 mg', 'tablet', 'otc');
select add_drug('Magnesium Trisilicate + Aluminium Hydroxide', 'Magnesium Trisilicate + Aluminium Hydroxide', 'standard', 'mixture', 'otc');
select add_drug('Magnesium Trisilicate + Aluminium Hydroxide', 'Magnesium Trisilicate + Aluminium Hydroxide', 'standard', 'tablet', 'otc');
select add_drug('Malathion', 'Malathion', '0.5%', 'liquid', 'pharmacist_only');
select add_drug('Mannitol', 'Mannitol', '10%', 'injection', 'prescription_only');
select add_drug('Mannitol', 'Mannitol', '20%', 'injection', 'prescription_only');
select add_drug('Mebendazole', 'Mebendazole', '100 mg/5 ml', 'suspension', 'otc');
select add_drug('Mebendazole', 'Mebendazole', '100 mg', 'tablet', 'otc');
select add_drug('Mebendazole', 'Mebendazole', '500 mg', 'tablet', 'otc');
select add_drug('Mebeverine', 'Mebeverine', '135 mg', 'tablet', 'pharmacist_only');
select add_drug('Medroxyprogesterone Acetate', 'Medroxyprogesterone Acetate', '5 mg', 'tablet', 'prescription_only');
select add_drug('Mefenamic Acid', 'Mefenamic Acid', '250 mg', 'capsule', 'pharmacist_only');
select add_drug('Mefenamic Acid', 'Mefenamic Acid', '500 mg', 'tablet', 'pharmacist_only');
select add_drug('Metformin', 'Metformin', '500 mg', 'tablet', 'prescription_only');
select add_drug('Methocarbamol', 'Methocarbamol', '750 mg', 'tablet', 'prescription_only');
select add_drug('Methotrexate', 'Methotrexate', '2.5 mg/ml', 'injection', 'prescription_only');
select add_drug('Methotrexate', 'Methotrexate', '25 mg/ml in 2 ml', 'injection', 'prescription_only');
select add_drug('Methotrexate', 'Methotrexate', '10 mg', 'tablet', 'prescription_only');
select add_drug('Methotrexate', 'Methotrexate', '2.5 mg', 'tablet', 'prescription_only');
select add_drug('Methyl Cellulose', 'Methyl Cellulose', '0.3%', 'eye drops', 'pharmacist_only');
select add_drug('Methyldopa', 'Methyldopa', '250 mg', 'tablet', 'prescription_only');
select add_drug('Methylphenidate Hydrochloride', 'Methylphenidate Hydrochloride', '5 mg', 'tablet', 'prescription_only');
select add_drug('Methylprednisolone', 'Methylprednisolone', 'standard', 'infusion', 'prescription_only');
select add_drug('Metoclopramide', 'Metoclopramide', '5 mg/ml in 2 ml', 'injection', 'prescription_only');
select add_drug('Metoclopramide', 'Metoclopramide', '5 mg/5 ml', 'syrup', 'prescription_only');
select add_drug('Metoclopramide', 'Metoclopramide', '10 mg', 'tablet', 'prescription_only');
select add_drug('Metolazone', 'Metolazone', '5 mg', 'tablet', 'prescription_only');
select add_drug('Metoprolol Tartrate', 'Metoprolol Tartrate', '100 mg', 'tablet', 'prescription_only');
select add_drug('Metronidazole', 'Metronidazole', '5 mg/ml in 100 ml', 'injection', 'prescription_only');
select add_drug('Metronidazole', 'Metronidazole', '500 mg', 'suppository', 'prescription_only');
select add_drug('Metronidazole', 'Metronidazole', '100 mg/5 ml (as benzoate)', 'suspension', 'prescription_only');
select add_drug('Metronidazole', 'Metronidazole', '200 mg/5 ml(as benzoate)', 'suspension', 'prescription_only');
select add_drug('Metronidazole', 'Metronidazole', '200 mg', 'tablet', 'prescription_only');
select add_drug('Metronidazole', 'Metronidazole', '400 mg', 'tablet', 'prescription_only');
select add_drug('Miconazole', 'Miconazole', '2%', 'cream', 'otc');
select add_drug('Miconazole', 'Miconazole', '25 mg/ml', 'oral gel', 'otc');
select add_drug('Miconazole', 'Miconazole', '200 mg', 'pessary', 'pharmacist_only');
select add_drug('Miconazole', 'Miconazole', '400 mg', 'pessary', 'pharmacist_only');
select add_drug('Miconazole + Hydrocortisone', 'Miconazole + Hydrocortisone', '2% + 1%', 'cream', 'pharmacist_only');
select add_drug('Midazolam', 'Midazolam', '5 mg/5 ml', 'injection', 'prescription_only');
select add_drug('Midazolam', 'Midazolam', '5 mg/ml', 'oromucosal solution', 'prescription_only');
select add_drug('Midazolam', 'Midazolam', '15 mg', 'tablet', 'prescription_only');
select add_drug('Mometasone', 'Mometasone', '0.1%', 'cream', 'prescription_only');
select add_drug('Montelukast', 'Montelukast', '4 mg', 'chewable tablet', 'prescription_only');
select add_drug('Montelukast', 'Montelukast', '5 mg', 'chewable tablet', 'prescription_only');
select add_drug('Montelukast', 'Montelukast', '10 mg', 'tablet', 'prescription_only');
select add_drug('Morphine', 'Morphine', '10 mg/ml', 'injection', 'prescription_only');
select add_drug('Morphine', 'Morphine', '10 mg/ml (Preservative Free)', 'injection', 'prescription_only');
select add_drug('Morphine Sulphate', 'Morphine Sulphate', '10 mg (Slow release)', 'tablet', 'prescription_only');
select add_drug('Morphine Sulphate', 'Morphine Sulphate', '30 mg (Slow release)', 'tablet', 'prescription_only');
select add_drug('Multivitamin', 'Multivitamin', 'standard', 'drops', 'otc');
select add_drug('Multivitamin', 'Multivitamin', 'standard', 'syrup', 'otc');
select add_drug('Multivitamin', 'Multivitamin', 'standard', 'tablet', 'otc');
select add_drug('Mupirocin', 'Mupirocin', '2%', 'ointment', 'pharmacist_only');
select add_drug('Mycophenolate Mofetil', 'Mycophenolate Mofetil', '250 mg', 'capsule', 'prescription_only');
select add_drug('Mycophenolate Mofetil', 'Mycophenolate Mofetil', '500 mg', 'injection', 'prescription_only');
select add_drug('Mycophenolate Mofetil', 'Mycophenolate Mofetil', '200 mg/ml', 'suspension', 'prescription_only');

-- N
select add_drug('Naloxone', 'Naloxone', '400 microgram/ml in 1 ml', 'injection', 'prescription_only');
select add_drug('Neomycin', 'Neomycin', '500 mg', 'tablet', 'prescription_only');
select add_drug('Neomycin + Hydrocortisone', 'Neomycin + Hydrocortisone', '0.5% + 1.5%', 'nasal drops', 'prescription_only');
select add_drug('Neostigmine', 'Neostigmine', '2.5 mg/ml', 'injection', 'prescription_only');
select add_drug('Neostigmine Bromide', 'Neostigmine Bromide', '15 mg', 'tablet', 'prescription_only');
select add_drug('Nevirapine', 'Nevirapine', '50 mg', 'dispersible tablet', 'prescription_only');
select add_drug('Nevirapine', 'Nevirapine', '10 mg/ml', 'suspension', 'prescription_only');
select add_drug('Nevirapine', 'Nevirapine', '200 mg', 'tablet', 'prescription_only');
select add_drug('Niclosamide', 'Niclosamide', '500 mg', 'tablet', 'prescription_only');
select add_drug('Nifedipine', 'Nifedipine', '10 mg', 'capsule', 'prescription_only');
select add_drug('Nifedipine', 'Nifedipine', '10 mg (slow release)', 'tablet', 'prescription_only');
select add_drug('Nifedipine', 'Nifedipine', '20 mg (slow release)', 'tablet', 'prescription_only');
select add_drug('Nifedipine', 'Nifedipine', '30 mg (GITS)', 'tablet', 'prescription_only');
select add_drug('Nitrofurantoin', 'Nitrofurantoin', '100 mg', 'tablet', 'prescription_only');
select add_drug('Norethisterone', 'Norethisterone', '5 mg', 'tablet', 'prescription_only');
select add_drug('Norfloxacin', 'Norfloxacin', 'standard', 'injection', 'prescription_only');
select add_drug('Nystatin', 'Nystatin', '100,000 IU', 'ointment', 'pharmacist_only');
select add_drug('Nystatin', 'Nystatin', '100,000 IU', 'pessary', 'pharmacist_only');
select add_drug('Nystatin', 'Nystatin', '100,000 IU/ml', 'suspension', 'pharmacist_only');
select add_drug('Nystatin', 'Nystatin', '500,000 IU', 'tablet', 'pharmacist_only');

-- O
select add_drug('Olanzapine', 'Olanzapine', '10 mg', 'tablet', 'prescription_only');
select add_drug('Omeprazole', 'Omeprazole', '40 mg', 'injection', 'prescription_only');
select add_drug('Omeprazole', 'Omeprazole', '20 mg', 'tablet', 'pharmacist_only');
select add_drug('Ondansetron', 'Ondansetron', '4 mg', 'tablet', 'prescription_only');
select add_drug('Oral Rehydration Salts', 'Oral Rehydration Salts', 'standard', 'powder', 'otc');
select add_drug('Oxytocin', 'Oxytocin', '10 units/ml', 'injection', 'prescription_only');
select add_drug('Oxytocin', 'Oxytocin', '5 units/ml', 'injection', 'prescription_only');

-- P
select add_drug('Paclitaxel', 'Paclitaxel', '100 mg/16.7 ml', 'injection', 'prescription_only');
select add_drug('Pamidronate', 'Pamidronate', '15 mg/ml', 'injection', 'prescription_only');
select add_drug('Pamidronate', 'Pamidronate', '6 mg/ml', 'injection', 'prescription_only');
select add_drug('Pantoprazole', 'Pantoprazole', '40 mg', 'tablet', 'pharmacist_only');
select add_drug('Para-aminosalicylic Acid', 'Para-aminosalicylic Acid', 'standard', 'tablet', 'prescription_only');
select add_drug('Paracetamol', 'Paracetamol', '125 mg', 'suppository', 'otc');
select add_drug('Paracetamol', 'Paracetamol', '250 mg', 'suppository', 'otc');
select add_drug('Paracetamol', 'Paracetamol', '500 mg', 'suppository', 'otc');
select add_drug('Paracetamol', 'Paracetamol', '120 mg/5 ml', 'syrup', 'otc');
select add_drug('Paracetamol', 'Paracetamol', '500 mg', 'tablet', 'otc');
select add_drug('Paraffin', 'Paraffin', 'standard', 'liquid', 'otc');
select add_drug('Paromomycin', 'Paromomycin', 'standard', 'suspension', 'prescription_only');
select add_drug('Paromomycin', 'Paromomycin', 'standard', 'tablet', 'prescription_only');
select add_drug('Permethrin', 'Permethrin', '1%', 'lotion', 'otc');
select add_drug('Pethidine', 'Pethidine', '50 mg/ml in 2 ml', 'injection', 'prescription_only');
select add_drug('Phenobarbital', 'Phenobarbital', '15 mg/5 ml', 'elixir', 'prescription_only');
select add_drug('Phenobarbital', 'Phenobarbital', '200 mg/ml', 'injection', 'prescription_only');
select add_drug('Phenobarbital', 'Phenobarbital', '30 mg', 'tablet', 'prescription_only');
select add_drug('Phenobarbital', 'Phenobarbital', '60 mg', 'tablet', 'prescription_only');
select add_drug('Phenol', 'Phenol', '5% in Almond Oil', 'injection', 'prescription_only');
select add_drug('Phenoxymethyl Penicillin', 'Phenoxymethyl Penicillin', '250 mg', 'tablet', 'prescription_only');
select add_drug('Phenylephrine', 'Phenylephrine', '10%', 'eye drops', 'prescription_only');
select add_drug('Phenylephrine', 'Phenylephrine', '2.5%', 'eye drops', 'prescription_only');
select add_drug('Phenytoin', 'Phenytoin', '50 mg/ml in 5 ml', 'injection', 'prescription_only');
select add_drug('Phenytoin Sodium', 'Phenytoin Sodium', '100 mg', 'capsule', 'prescription_only');
select add_drug('Phenytoin Sodium', 'Phenytoin Sodium', '100 mg', 'tablet', 'prescription_only');
select add_drug('Phytomenadione', 'Phytomenadione', '1 mg/ml (Paediatric)', 'injection', 'prescription_only');
select add_drug('Phytomenadione', 'Phytomenadione', '10 mg/ml', 'injection', 'prescription_only');
select add_drug('Pilocarpine', 'Pilocarpine', '2%', 'eye drops', 'prescription_only');
select add_drug('Pilocarpine', 'Pilocarpine', '4%', 'eye drops', 'prescription_only');
select add_drug('Pioglitazone', 'Pioglitazone', '15 mg', 'tablet', 'prescription_only');
select add_drug('Pioglitazone', 'Pioglitazone', '30 mg', 'tablet', 'prescription_only');
select add_drug('Piracetam', 'Piracetam', '800 mg', 'tablet', 'prescription_only');
select add_drug('Polygeline', 'Polygeline', '3.5%', 'infusion', 'prescription_only');
select add_drug('Polyvinyl Alcohol', 'Polyvinyl Alcohol', '1.4%', 'eye drops', 'pharmacist_only');
select add_drug('Polyvinyl Alcohol', 'Polyvinyl Alcohol', '2%', 'eye drops', 'pharmacist_only');
select add_drug('Potassium Chloride', 'Potassium Chloride', '20 mEq/10 ml', 'injection', 'prescription_only');
select add_drug('Potassium Chloride', 'Potassium Chloride', '600 mg (Enteric Coated)', 'tablet', 'prescription_only');
select add_drug('Potassium Citrate', 'Potassium Citrate', 'standard', 'mixture', 'otc');
select add_drug('Povidone Iodine', 'Povidone Iodine', '10%', 'ointment', 'otc');
select add_drug('Povidone Iodine', 'Povidone Iodine', '10%', 'solution', 'otc');
select add_drug('Praziquantel', 'Praziquantel', '600 mg', 'tablet', 'pharmacist_only');
select add_drug('Prazosin', 'Prazosin', '500 microgram', 'tablet', 'prescription_only');
select add_drug('Prednisolone', 'Prednisolone', '5 mg', 'dispersible tablet', 'prescription_only');
select add_drug('Prednisolone', 'Prednisolone', '0.5%', 'eye drops', 'prescription_only');
select add_drug('Prednisolone', 'Prednisolone', '1%', 'eye drops', 'prescription_only');
select add_drug('Prednisolone', 'Prednisolone', '5 mg/5 ml', 'oral solution', 'prescription_only');
select add_drug('Prednisolone', 'Prednisolone', '5 mg', 'tablet', 'prescription_only');
select add_drug('Pregabalin', 'Pregabalin', 'standard', 'tablet', 'prescription_only');
select add_drug('Primidone', 'Primidone', '250 mg', 'tablet', 'prescription_only');
select add_drug('Procaine Benzylpenicillin', 'Procaine Benzylpenicillin', '4 MU', 'injection', 'prescription_only');
select add_drug('Promethazine Hydrochloride', 'Promethazine Hydrochloride', '5 mg/5 ml', 'elixir', 'pharmacist_only');
select add_drug('Promethazine Hydrochloride', 'Promethazine Hydrochloride', '25 mg/ml in 2 ml', 'injection', 'prescription_only');
select add_drug('Promethazine Hydrochloride', 'Promethazine Hydrochloride', '25 mg', 'tablet', 'pharmacist_only');
select add_drug('Promethazine Theoclate', 'Promethazine Theoclate', '25 mg', 'tablet', 'pharmacist_only');
select add_drug('Proparacaine Hydrochloride', 'Proparacaine Hydrochloride', '0.5%', 'eye drops', 'prescription_only');
select add_drug('Propranolol', 'Propranolol', '1 mg/ml in 1 ml', 'injection', 'prescription_only');
select add_drug('Propranolol', 'Propranolol', '10 mg', 'tablet', 'prescription_only');
select add_drug('Propranolol', 'Propranolol', '40 mg', 'tablet', 'prescription_only');
select add_drug('Propranolol', 'Propranolol', '80 mg', 'tablet', 'prescription_only');
select add_drug('Propylthiouracil', 'Propylthiouracil', '50 mg', 'tablet', 'prescription_only');
select add_drug('Protamine Sulphate', 'Protamine Sulphate', '10 mg/ml in 5 ml', 'injection', 'prescription_only');
select add_drug('Prothionamide', 'Prothionamide', 'standard', 'tablet', 'prescription_only');
select add_drug('Pyrazinamide', 'Pyrazinamide', '150 mg', 'tablet', 'prescription_only');
select add_drug('Pyrazinamide', 'Pyrazinamide', '400 mg', 'tablet', 'prescription_only');
select add_drug('Pyridoxine', 'Pyridoxine', '100 mg', 'tablet', 'otc');
select add_drug('Pyridoxine', 'Pyridoxine', '50 mg', 'tablet', 'otc');

-- Q
select add_drug('Quinine', 'Quinine', '300 mg/ml in 2 ml', 'injection', 'prescription_only');
select add_drug('Quinine', 'Quinine', '75 mg/5 ml', 'syrup', 'prescription_only');
select add_drug('Quinine', 'Quinine', '300 mg', 'tablet', 'prescription_only');
select add_drug('Quinine + Clindamycin', 'Quinine + Clindamycin', 'standard', 'tablet', 'prescription_only');

-- R
select add_drug('Rabeprazole', 'Rabeprazole', '10 mg', 'capsule', 'pharmacist_only');
select add_drug('Rabeprazole', 'Rabeprazole', '20 mg', 'capsule', 'pharmacist_only');
select add_drug('Ramipril', 'Ramipril', '2.5 mg', 'tablet', 'prescription_only');
select add_drug('Ramipril', 'Ramipril', '5 mg', 'tablet', 'prescription_only');
select add_drug('Ranitidine', 'Ranitidine', '150 mg', 'tablet', 'pharmacist_only');
select add_drug('Retinol', 'Retinol', '200,000 IU', 'capsule', 'pharmacist_only');
select add_drug('Ribavirin', 'Ribavirin', '200 mg', 'tablet', 'prescription_only');
select add_drug('Ribavirin', 'Ribavirin', '400 mg', 'tablet', 'prescription_only');
select add_drug('Rifampicin', 'Rifampicin', '300 mg', 'tablet', 'prescription_only');
select add_drug('Rifampicin + Isoniazid', 'Rifampicin + Isoniazid', '150 mg + 75 mg', 'tablet', 'prescription_only');
select add_drug('Rifampicin + Isoniazid', 'Rifampicin + Isoniazid', '60 mg + 30 mg', 'tablet', 'prescription_only');
select add_drug('Rifaximin', 'Rifaximin', '200 mg', 'tablet', 'prescription_only');
select add_drug('Rifaximin', 'Rifaximin', '550 mg', 'tablet', 'prescription_only');
select add_drug('Ringer - Lactate', 'Ringer - Lactate', '500 ml', 'solution', 'prescription_only');
select add_drug('Risperidone', 'Risperidone', '1 mg/ml', 'liquid', 'prescription_only');
select add_drug('Risperidone', 'Risperidone', '1 mg', 'tablet', 'prescription_only');
select add_drug('Risperidone', 'Risperidone', '2 mg', 'tablet', 'prescription_only');
select add_drug('Risperidone', 'Risperidone', '500 microgram', 'tablet', 'prescription_only');
select add_drug('Rituximab', 'Rituximab', '100 mg/10 ml', 'injection', 'prescription_only');
select add_drug('Rituximab', 'Rituximab', '500 mg/10 ml', 'injection', 'prescription_only');
select add_drug('Ropivacaine', 'Ropivacaine', '7.5 mg/ml', 'injection', 'prescription_only');
select add_drug('Rosuvastatin', 'Rosuvastatin', '10 mg', 'tablet', 'prescription_only');
select add_drug('Rosuvastatin', 'Rosuvastatin', '5 mg', 'tablet', 'prescription_only');

-- S
select add_drug('Salbutamol', 'Salbutamol', '100 microgram/metered dose', 'inhaler', 'prescription_only');
select add_drug('Salbutamol', 'Salbutamol', '2.5 mg', 'nebuliser solution', 'prescription_only');
select add_drug('Salbutamol', 'Salbutamol', '5 mg', 'nebuliser solution', 'prescription_only');
select add_drug('Salbutamol', 'Salbutamol', '2 mg/5 ml', 'syrup', 'prescription_only');
select add_drug('Salbutamol Sulphate', 'Salbutamol Sulphate', '500 microgram/ml in 1 ml', 'injection', 'prescription_only');
select add_drug('Salicylic Acid', 'Salicylic Acid', '2%', 'ointment', 'otc');
select add_drug('Saxagliptin', 'Saxagliptin', '2.5 mg', 'tablet', 'prescription_only');
select add_drug('Secnidazole', 'Secnidazole', '500 mg', 'tablet', 'prescription_only');
select add_drug('Selenium Sulphide', 'Selenium Sulphide', '2.5%', 'shampoo', 'otc');
select add_drug('Senna', 'Senna', '7.5 mg/5 ml', 'syrup', 'otc');
select add_drug('Senna', 'Senna', '7.5 mg', 'tablet', 'otc');
select add_drug('Sertraline', 'Sertraline', '100 mg', 'tablet', 'prescription_only');
select add_drug('Sertraline', 'Sertraline', '50 mg', 'tablet', 'prescription_only');
select add_drug('Shea Butter', 'Shea Butter', 'standard', 'cream', 'otc');
select add_drug('Sildenafil Citrate', 'Sildenafil Citrate', 'standard', 'tablet', 'prescription_only');
select add_drug('Silver Sulphadiazine', 'Silver Sulphadiazine', '1%', 'cream', 'prescription_only');
select add_drug('Simple', 'Simple', 'Paediatric', 'syrup', 'prescription_only');
select add_drug('Simple', 'Simple', 'standard', 'syrup', 'prescription_only');
select add_drug('Simvastatin', 'Simvastatin', '10 mg', 'tablet', 'prescription_only');
select add_drug('Simvastatin', 'Simvastatin', '20 mg', 'tablet', 'prescription_only');
select add_drug('Simvastatin', 'Simvastatin', '40 mg', 'tablet', 'prescription_only');
select add_drug('Simvastatin', 'Simvastatin', '80 mg', 'tablet', 'prescription_only');
select add_drug('Sitagliptin', 'Sitagliptin', '100 mg', 'tablet', 'prescription_only');
select add_drug('Sitagliptin', 'Sitagliptin', '25 mg', 'tablet', 'prescription_only');
select add_drug('Sodium Aurothiomalate', 'Sodium Aurothiomalate', '100 mg/ml', 'injection', 'prescription_only');
select add_drug('Sodium Aurothiomalate', 'Sodium Aurothiomalate', '20 mg/ml', 'injection', 'prescription_only');
select add_drug('Sodium Bicarbonate', 'Sodium Bicarbonate', '8.4% in 10 ml', 'injection', 'prescription_only');
select add_drug('Sodium Chloride', 'Sodium Chloride', '0.45% (250 ml)', 'infusion', 'prescription_only');
select add_drug('Sodium Chloride', 'Sodium Chloride', '0.9% (500 ml)', 'infusion', 'prescription_only');
select add_drug('Sodium Chloride', 'Sodium Chloride', '0.9%', 'nasal drops', 'otc');
select add_drug('Sodium Cromoglycate', 'Sodium Cromoglycate', '2%', 'eye drops', 'prescription_only');
select add_drug('Sodium Valproate', 'Sodium Valproate', '(Slow Release), 500 mg', 'capsule', 'prescription_only');
select add_drug('Sodium Valproate', 'Sodium Valproate', '200 mg', 'capsule', 'prescription_only');
select add_drug('Sodium Valproate', 'Sodium Valproate', '200 mg/5 Ml', 'syrup', 'prescription_only');
select add_drug('Sodium Valproate', 'Sodium Valproate', '200 mg', 'tablet', 'prescription_only');
select add_drug('Soothing Agent + Local Anaesthetic', 'Soothing Agent + Local Anaesthetic', 'standard', 'ointment', 'pharmacist_only');
select add_drug('Soothing Agent + Local Anaesthetic', 'Soothing Agent + Local Anaesthetic', 'standard', 'suppository', 'pharmacist_only');
select add_drug('Soothing Agent + Local Anaesthetic + Steroid', 'Soothing Agent + Local Anaesthetic + Steroid', 'standard', 'ointment', 'pharmacist_only');
select add_drug('Soothing Agent + Local Anaesthetic + Steroid', 'Soothing Agent + Local Anaesthetic + Steroid', 'standard', 'suppository', 'pharmacist_only');
select add_drug('Spironolactone', 'Spironolactone', '25 mg', 'tablet', 'prescription_only');
select add_drug('Spironolactone', 'Spironolactone', '50 mg', 'tablet', 'prescription_only');
select add_drug('Stilboestrol', 'Stilboestrol', '1 mg', 'tablet', 'prescription_only');
select add_drug('Stilboestrol', 'Stilboestrol', '2 mg', 'tablet', 'prescription_only');
select add_drug('Stilboestrol', 'Stilboestrol', '5 mg', 'tablet', 'prescription_only');
select add_drug('Streptokinase', 'Streptokinase', '100,000 unit-vial', 'injection', 'prescription_only');
select add_drug('Streptokinase', 'Streptokinase', '250,000 unit-vial', 'injection', 'prescription_only');
select add_drug('Streptokinase', 'Streptokinase', '750,000 unit-vial', 'injection', 'prescription_only');
select add_drug('Streptomycin Sulphate', 'Streptomycin Sulphate', '1 g', 'injection', 'prescription_only');
select add_drug('Sulfasalazine', 'Sulfasalazine', '500 mg', 'tablet', 'prescription_only');

-- T
select add_drug('Tacrolimus', 'Tacrolimus', '5 mg/ml', 'injection', 'prescription_only');
select add_drug('Tacrolimus', 'Tacrolimus', '2 mg', 'tablet', 'prescription_only');
select add_drug('Tacrolimus', 'Tacrolimus', '5 mg', 'tablet', 'prescription_only');
select add_drug('Tacrolimus', 'Tacrolimus', '500 microgram', 'tablet', 'prescription_only');
select add_drug('Tadalafil', 'Tadalafil', 'standard', 'tablet', 'prescription_only');
select add_drug('Tamoxifen', 'Tamoxifen', '10 mg', 'tablet', 'prescription_only');
select add_drug('Tamoxifen', 'Tamoxifen', '20 mg', 'tablet', 'prescription_only');
select add_drug('Tamsulosin', 'Tamsulosin', '400 microgram', 'capsule', 'prescription_only');
select add_drug('Tenofovir Disoproxil Fumarate', 'Tenofovir Disoproxil Fumarate', '300 mg', 'tablet', 'prescription_only');
select add_drug('Terazosin', 'Terazosin', '2 mg', 'tablet', 'prescription_only');
select add_drug('Terazosin', 'Terazosin', '5 mg', 'tablet', 'prescription_only');
select add_drug('Terbinafine', 'Terbinafine', '250 mg', 'tablet', 'prescription_only');
select add_drug('Terbinafine Hydrochloride', 'Terbinafine Hydrochloride', '250 mg', 'tablet', 'prescription_only');
select add_drug('Tetanus Immunoglobulin', 'Tetanus Immunoglobulin', '250 IU/ml', 'injection', 'prescription_only');
select add_drug('Tetanus Immunoglobulin', 'Tetanus Immunoglobulin', '5000 IU/amp', 'injection', 'prescription_only');
select add_drug('Tetanus Toxoid', 'Tetanus Toxoid', '40 IU (0.5 ml)', 'injection', 'prescription_only');
select add_drug('Tetracaine Hydrochloride', 'Tetracaine Hydrochloride', '0.5%', 'eye drops', 'prescription_only');
select add_drug('Tetracycline', 'Tetracycline', '250 mg', 'capsule', 'prescription_only');
select add_drug('Tetracycline', 'Tetracycline', '1%', 'eye ointment', 'prescription_only');
select add_drug('Theophylline', 'Theophylline', '200 mg (slow release)', 'tablet', 'prescription_only');
select add_drug('Thiamine', 'Thiamine', '100 mg/2 ml', 'injection', 'prescription_only');
select add_drug('Thiamine', 'Thiamine', '100 mg', 'tablet', 'prescription_only');
select add_drug('Thiamine', 'Thiamine', '50 mg', 'tablet', 'prescription_only');
select add_drug('Thiopentone Sodium', 'Thiopentone Sodium', '1 g', 'injection', 'prescription_only');
select add_drug('Thiotepa', 'Thiotepa', '15 mg', 'injection', 'prescription_only');
select add_drug('Tiabendazole', 'Tiabendazole', '500 mg', 'tablet', 'prescription_only');
select add_drug('Timolol Maleate', 'Timolol Maleate', '0.5%', 'eye drops', 'prescription_only');
select add_drug('Tinidazole', 'Tinidazole', '500 mg', 'capsule', 'prescription_only');
select add_drug('Tinidazole', 'Tinidazole', '500 mg', 'tablet', 'prescription_only');
select add_drug('Tirofiban', 'Tirofiban', '250 microgram/ml (concentrate)', 'infusion', 'prescription_only');
select add_drug('Tirofiban', 'Tirofiban', '50 microgram/ml', 'infusion', 'prescription_only');
select add_drug('Tizanidine', 'Tizanidine', '2 mg', 'tablet', 'prescription_only');
select add_drug('Tocilizumab', 'Tocilizumab', '180 mg/ml', 'injection', 'prescription_only');
select add_drug('Tocilizumab', 'Tocilizumab', '20 mg/ml', 'injection', 'prescription_only');
select add_drug('Tofacitinib', 'Tofacitinib', '11 mg', 'tablet', 'prescription_only');
select add_drug('Tofacitinib', 'Tofacitinib', '5 mg', 'tablet', 'prescription_only');
select add_drug('Tolbutamide', 'Tolbutamide', '500 mg', 'tablet', 'prescription_only');
select add_drug('Tramadol Hydrochloride', 'Tramadol Hydrochloride', '50 mg', 'capsule', 'prescription_only');
select add_drug('Tramadol Hydrochloride', 'Tramadol Hydrochloride', '50 mg/ml', 'injection', 'prescription_only');
select add_drug('Tranexamic Acid', 'Tranexamic Acid', '250 mg', 'capsule', 'prescription_only');
select add_drug('Tranexamic Acid', 'Tranexamic Acid', '500 mg/5 ml', 'injection', 'prescription_only');
select add_drug('Tranexamic Acid', 'Tranexamic Acid', '500 mg', 'tablet', 'prescription_only');
select add_drug('Travoprost', 'Travoprost', '40 microgram/ml', 'eye drops', 'prescription_only');
select add_drug('Tretinoin', 'Tretinoin', '0.01%', 'gel', 'prescription_only');
select add_drug('Triamcinolone', 'Triamcinolone', 'standard', 'injection', 'prescription_only');
select add_drug('Triazolam', 'Triazolam', 'standard', 'tablet', 'prescription_only');
select add_drug('Trihexyphenidyl', 'Trihexyphenidyl', '2 mg', 'tablet', 'prescription_only');
select add_drug('Trihexyphenidyl', 'Trihexyphenidyl', '5 mg', 'tablet', 'prescription_only');
select add_drug('Tropicamide', 'Tropicamide', '1%', 'eye drops', 'prescription_only');

-- V
select add_drug('Valsartan', 'Valsartan', '160 mg', 'tablet', 'prescription_only');
select add_drug('Valsartan', 'Valsartan', '40 mg', 'tablet', 'prescription_only');
select add_drug('Vancomycin', 'Vancomycin', '500 mg', 'injection', 'prescription_only');
select add_drug('Vardenafil', 'Vardenafil', 'standard', 'tablet', 'prescription_only');
select add_drug('Verapamil', 'Verapamil', '40 mg', 'tablet', 'prescription_only');
select add_drug('Verapamil', 'Verapamil', '80 mg', 'tablet', 'prescription_only');
select add_drug('Vildagliptin', 'Vildagliptin', '50 mg', 'tablet', 'prescription_only');
select add_drug('Vinblastine', 'Vinblastine', '1 mg/ml', 'injection', 'prescription_only');
select add_drug('Vincristine', 'Vincristine', '1 mg', 'injection', 'prescription_only');
select add_drug('Vincristine', 'Vincristine', '2 mg', 'injection', 'prescription_only');

-- W
select add_drug('Warfarin', 'Warfarin', '1 mg', 'tablet', 'prescription_only');
select add_drug('Warfarin', 'Warfarin', '3 mg', 'tablet', 'prescription_only');
select add_drug('Warfarin', 'Warfarin', '5 mg', 'tablet', 'prescription_only');
select add_drug('Water For', 'Water For', 'standard', 'injection', 'prescription_only');

-- Z
select add_drug('Zidovudine', 'Zidovudine', '10 mg/ml', 'syrup', 'prescription_only');
select add_drug('Zidovudine', 'Zidovudine', '300 mg', 'tablet', 'prescription_only');
select add_drug('Zidovudine + Lamivudine', 'Zidovudine + Lamivudine', '300 mg + 150 mg', 'tablet', 'prescription_only');
select add_drug('Zidovudine + Lamivudine', 'Zidovudine + Lamivudine', '60 mg + 30 mg', 'tablet', 'prescription_only');
select add_drug('Zinc', 'Zinc', '10 mg', 'tablet', 'otc');
select add_drug('Zinc', 'Zinc', '20 mg', 'tablet', 'otc');
select add_drug('Zinc Oxide', 'Zinc Oxide', 'standard', 'cream', 'otc');

-- STEP 3: common brands, attached to the same generic as the unbranded
-- version, so each shows up as an alternative to the other.
select add_drug('Panadol', 'Paracetamol', '500 mg', 'tablet', 'otc', 'Haleon');
select add_drug('Coartem', 'Artemether + Lumefantrine', '20 mg + 120 mg', 'tablet', 'otc', 'Novartis');
select add_drug('Lonart', 'Artemether + Lumefantrine', '20 mg + 120 mg', 'tablet', 'otc', 'Bliss GVS Pharma');
select add_drug('Amoxil', 'Amoxicillin', '500 mg', 'capsule', 'prescription_only', 'GSK');
select add_drug('Augmentin', 'Amoxicillin + Clavulanic Acid', '500 mg + 125 mg', 'tablet', 'prescription_only', 'GSK');
select add_drug('Flagyl', 'Metronidazole', '400 mg', 'tablet', 'prescription_only', 'Sanofi');
select add_drug('Glucophage', 'Metformin', '500 mg', 'tablet', 'prescription_only', 'Merck');

-- STEP 4: check: number of medicines per class
select gp.drug_class, count(*) as medicines
from public.generic_products gp
group by gp.drug_class
order by gp.drug_class;
