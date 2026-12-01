-- Casa Crew — abilita pg_cron e schedula la pulizia notturna delle bozze eliminate.

create extension if not exists pg_cron;

select cron.unschedule('purge-deleted-social-drafts')
where exists (
  select 1 from cron.job where jobname = 'purge-deleted-social-drafts'
);

select cron.schedule(
  'purge-deleted-social-drafts',
  '0 3 * * *',
  'select app.purge_deleted_social_drafts();'
);
