# Phase P1: the server turns the phase

Before anything else, read `docs/plans/briefs/bigupdate_common_2026_12_03.md`. Then build exactly the section «P1. The server turns the phase (D7)» of `docs/plans/BIG-UPDATE-2026-12-PLAN.md`.

Facts to start from (check them; don't assume):
- The phase deadline is `room_state.phase_ends_at`. Phases open through the atomic phase-open SQL in `supabase/migrations/20260914000100_atomic_phase_open.sql` and its later replacements. Grep for the latest one.
- Today a phone asks `advance_phase` when its local deadline plus a drive grace has passed. See `_applyExpiryIfDue`, `_mayDrive` and `_driveDueAt` in `lib/transport/online_transport.dart`. Use the largest grace any seat waits as the clock's grace.
- The cron→edge pattern to copy is `proof-sweep` in `supabase/migrations/20261118000100_server_guards.sql`: `net.http_post` with the `x-sync-secret` header from the vault secret `play_sync_secret`, guarded by `pg_extension`. `proof_sweep/index.ts` shows how a function checks that header.
- The edge harness for tests lives in `tool/edge_harness/index.mjs`. Existing examples are `supabase/tests/online_fuzz.test.mjs` and `supabase/tests/match_edges.test.mjs`.

Name the migration `supabase/migrations/20261203000300_room_clock.sql`. Make the cron job id `room-clock` and run it every 5 seconds. Write the schedule as `'5 seconds'`, the pg_cron interval syntax.

Done means:
- the function, the migration and the tests from the section exist;
- the gate command in the section passes;
- your report includes the fuzz line showing `chaos:clock only` was reached.
