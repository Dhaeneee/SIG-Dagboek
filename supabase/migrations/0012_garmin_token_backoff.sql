-- Garmin gaf geen toegangstoken (storing of limiet): bijhouden hoe vaak op rij, en tot wanneer we wachten
alter table public.garmin_personal add column if not exists token_fails integer not null default 0;
alter table public.garmin_personal add column if not exists token_wait timestamptz;
