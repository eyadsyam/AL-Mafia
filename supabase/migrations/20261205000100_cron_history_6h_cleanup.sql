-- Keep cron/net history to the last 6 hours (room_clock runs every 5 s).
select cron.unschedule('purge-cron-history') where exists (select 1 from cron.job where jobname='purge-cron-history');
select cron.schedule('purge-cron-history', '*/30 * * * *', $job$
  delete from cron.job_run_details where end_time < now() - interval '6 hours';
  delete from net._http_response where created < now() - interval '6 hours';
$job$);
insert into supabase_migrations.schema_migrations(version,name) values ('20261205000100','cron_history_6h_cleanup') on conflict do nothing;
