-- Removes the 90 sample trips (and the sample reviews on them). The 30 sample accounts and all real accounts and trips are kept.
delete from public.trips
where owner in (select id from auth.users where email like 'sample__@tripline.invalid');
