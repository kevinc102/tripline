-- Removes the 30 sample travellers and all of their trips. Real accounts are not touched.
delete from auth.users where email like 'sample__@tripline.invalid';
