# Phase P4 step 1: the four new roles in the engine, then the balance run

Read `docs/plans/briefs/bigupdate_common_2026_12_03.md` first, including its Skills section. Then read:
- `docs/specs/19-new-roles.md` in full. It is the rule book for this phase, and where it disagrees with the plan's draft, Doc 19 wins.
- «P4a» and «P4» in `docs/plans/BIG-UPDATE-2026-12-PLAN.md`.

Extra skills for this phase: `game-balance-check`, `test-driven-development`, `dart-add-unit-test`, `dart-use-pattern-matching`.

## Part A. Engine only (pure Dart in `lib/engine/**`, plus tests)
1. Add المهرج (jester), العرّاب (godfather), الحارس (guard) and التُّربي (undertaker) exactly as Doc 19 describes. That covers:
   - the deck rules (special Mafia seats replace plain Mafia; at least one killer);
   - the night order: the Godfather tie-break at step 1, the Guard redirect at step 4, the lock after the redirect, and the Doctor protecting the final target;
   - the Godfather mask: the first check that would show his role answers «مواطن», and tools that replace the answer do not spend the mask;
   - the Undertaker's read of one dead seat;
   - the win check in Doc 19's order, including the Jester voted out → Mafia wins with `outcomeReason` = `jester`.
2. Add new `*Enabled` flags and role counts, following the pattern of the existing optional roles (`optional_roles.dart`, `MatchSettings`). Every flag defaults off, so a match without them is unchanged byte for byte. Prove it with a golden test that replays existing seeded matches.
3. `views.dart`:
   - each new role's private view;
   - when the Undertaker is in the deck, the grids list dead seats too, dimmed, for every role (Doc 19, Doc 05 section);
   - `outcomeReason` in the public result.
4. Make legal moves and refusals precise: the Guard can't pick himself, the Undertaker only picks the dead, and the Jester never chooses or votes the kill.
5. Write a unit test per rule in Doc 19, including every interaction it lists (Guard and Doctor, Guard and Sniper, Godfather and the Elder or tools, the Jester at night or by the Sniper, and the Jester voted out on a tie rule).
6. Add the new roles to the engine fuzz, with these reaches required: `guard intercepted`, `undertaker read`, `jester voted out`, `godfather masked`.

Do not touch the server, the UI, the ARB files or the catalog in this step. Those are steps 2–5, after the minimums are fixed.

## Part B. The balance run (Doc 19 §9)
Run the sims Doc 19 §9 describes:
- each new role alone, and the combinations it lists;
- every table size it lists, across the three ready ways (fast, classic, brutal);
- 10,000 matches per cell, or fewer only if the machine cannot, and say how many.

Write the win-rate table to `build/review/role_balance.md`, with the Mafia win rate and its 95% interval per cell. Mark every cell outside 40–55% and every cell outside 35–60%. Propose a minimum table size per role from the table, but do not edit Doc 19's minimums; Claude fixes them.

The machine is low on RAM. Run the sims as a Dart script or test with `--concurrency=1`, in chunks if needed.

## Also: fix a stale test from P1
P1 moved the phase commits into `supabase/functions/_shared/phase_*.ts` and added `room_clock`, so three checks in `test/transport/server_surface_test.dart` now fail. Update the test, not the server:
- add `room_clock` to the own-auth list with its real `sameSecret(req.headers.get("x-sync-secret") ?? "", secret)` check;
- exempt it from the room-membership check with a reason (it is the scheduler, not a player);
- make the «no phase mover writes room_state directly» check scan the shared phase modules as well as the six functions.

The test must keep its teeth. Do not weaken any assertion beyond these three facts.

## Gates
- `flutter analyze lib test`
- `flutter test --no-pub --concurrency=2 test/engine test/transport`
- the fuzz with the new reaches
- the balance table

Do not commit. Claude reviews, commits and decides the minimums.

## Report
- The gate output.
- The balance table summary, with the proposed minimums.
- Any Doc 19 rule that was ambiguous, and how you read it. If a rule cannot be built as written, stop and report.
- The skills you used.
