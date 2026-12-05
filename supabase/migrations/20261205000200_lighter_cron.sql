-- Disk IO: fewer high-frequency cron runs, each of which writes cron history.
select cron.alter_job((select jobid from cron.job where jobname='age-presence'),
  schedule := '10 seconds',
  command := ' select public.age_presence() where exists (select 1 from public.rooms where status <> ''finished''); ');
select cron.alter_job((select jobid from cron.job where jobname='retry-revote-refunds'),
  schedule := '*/2 * * * *');
select cron.alter_job((select jobid from cron.job where jobname='match-queue-tick'),
  command := 'select public.queue_tick() where exists (select 1 from public.match_queue); select public.queue_hand_absent_hosts() where exists (select 1 from public.rooms where status <> ''finished'');');
