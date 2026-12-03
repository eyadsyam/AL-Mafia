# P1 review: one change before it goes live (Claude, 2026-12-03)

The P1 work is accepted except for one point. Fix it, then re-run the P1 gate. The rules in `docs/plans/briefs/bigupdate_common_2026_12_03.md` still apply, including its Skills section; for this change use `supabase` and `supabase-postgres-best-practices`.

## The problem
The cron job calls the edge function every 5 seconds whether any room is due or not. That is 17,280 edge invocations a day, about 518,000 a month. The project is on the Supabase free plan, which allows 500,000 edge invocations a month in total. The clock alone would use all of it.

## The change
In `supabase/migrations/20261203000300_room_clock.sql`, make the cron command call `net.http_post` only when at least one room is due. Use the same predicate as `room_clock_due` with the same 6 s grace.

Shape:
`select net.http_post(...) where exists (select 1 from public.room_state s join public.rooms r ... <same where clause> )`

The check must stay cheap. It may use the partial index you added. Do not duplicate the predicate by hand in two places that can drift apart:
1. Add `public.room_clock_has_due(p_grace_seconds integer) returns boolean`, which is stable and executable by the service role only. The cron job and `room_clock_due` both read the same where clause through it, or through one shared SQL view or function.
2. Keep the grace value in one place on the SQL side, and leave a comment that it must match `GRACE_SECONDS` in `room_clock/index.ts`.

Add a SQL contract test proving the guard is false when no room is due, true when one is overdue, and false for a room still inside the grace.

## Also answer in your report
- Is every refactored handler (`advance_phase`, `open_phase`, `resolve_night`, `resolve_vote`, `generate_confrontation`) behaviour-identical for 1.7.0 clients? Compare request and response shapes and refusal codes. Say how you checked.
- Your open note says the abandonment job can archive a decided room during `reveal`. Which job is that (migration and function name)? In which real sequence does a room reach `finished` while in `reveal`? Report only; change nothing there.

Gate: the P1 gate, the new SQL test, and `node --test supabase/tests/` for every edge suite that imports a refactored handler. Do not commit; the index is read-only for you. Claude commits.
