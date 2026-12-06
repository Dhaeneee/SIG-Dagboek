-- Garmin weigert sinds 4 dec. 2026 token-aanvragen vanuit sommige cloudregio's (HTTP 500 zonder uitleg),
-- ook vanuit eu-central-1 waar de functie standaard draaide. Vanuit us-east-1 werkt het wel.
-- De kwartier-ophaling vraagt daarom expliciet de regio us-east-1 (de website doet hetzelfde met ?forceFunctionRegion).
select cron.alter_job((select jobid from cron.job where jobname = 'garmin-kwartier'), command := $cmd$
  select net.http_post(
    url := 'https://ckpizktozroqaxfoqwpy.supabase.co/functions/v1/garmin/cron?forceFunctionRegion=us-east-1',
    headers := jsonb_build_object('Content-Type', 'application/json', 'x-region', 'us-east-1',
      'x-cron-key', (select decrypted_secret from vault.decrypted_secrets where name = 'garmin_cron_key')),
    body := '{}'::jsonb,
    timeout_milliseconds := 60000);
$cmd$);
