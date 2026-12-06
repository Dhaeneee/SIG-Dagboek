-- nieuwe foutcode 'token': Garmin gaf geen toegangstoken (storing bij Garmin)
alter table public.garmin_personal drop constraint if exists garmin_personal_last_error_check;
alter table public.garmin_personal add constraint garmin_personal_last_error_check check (last_error = any (array['sleutel'::text, 'garmin'::text, 'token'::text]));
