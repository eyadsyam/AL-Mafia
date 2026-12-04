# P4: test two Jester rule levers on the balance harness (Claude, 2026-12-04)

Read `docs/plans/briefs/bigupdate_common_2026_12_03.md` first, including its Skills section. Then read Doc 19 §2, §4.1, §5 and §9 (`docs/specs/19-new-roles.md`), and the committed balance work (9a1b0883): `test/support/balance_driver.dart`, `test/support/role_balance.dart`, `test/engine/p4_balance_test.dart`, `build/review/role_balance.md`.

Skills: `game-balance-check`, `test-driven-development`, `dart-add-unit-test`, `dart-use-pattern-matching`, `verification-before-completion` (all under `C:\Users\MO\.agents\skills\` or `C:\Users\MO\.claude\skills\`).

## Why
Guard, Undertaker and Godfather passed. The Jester did not: he raises the Mafia win rate by about 19 points on average and up to 37, with no size inside |Δ| ≤ 5. His switch stays off until a lever passes.

## Do
1. Add two engine options for the Jester, both **off by default**, so every existing match and the golden replay stay byte for byte the same:
   - **A. Strict majority.** The Jester's win counts only when the votes that eliminate him are more than half of the living seats at that vote. Below that he is simply out, like any voted-out seat.
   - **B. From Day 2.** The Jester's win counts only from the second day vote on. On Day 1 he is simply out.
   Unit-test each option (on, off, edge: exactly half the living seats for A; Day 1 vs Day 2 for B).
2. Rerun the harness for the Jester alone with: A, B, and A+B together. Same sizes, presets, deck rules, 2,000 matches per cell, the same baselines and seeds as the committed run.
3. Also run **Guard + Undertaker + Godfather together** (no Jester) against the baseline.
4. Write `build/review/role_balance_jester_levers.md`: per lever, the same columns and flags as `role_balance.md`, plus the proposed minimum per preset and the mean Δ. Do not overwrite `role_balance.md`.

Do not change Doc 19 or any default. Do not commit. Claude picks the lever.

## Gates
- `flutter test --no-pub --concurrency=1` for the engine and harness tests you touch, plus the golden replay.
- `flutter analyze --no-pub lib test`.

## Report
- Per lever: mean Δ, range and proposed minimums.
- The three-role combination: range and whether it holds |Δ| ≤ 5 from 11 up.
- Which lever you would pick and why, in two sentences.
- The skills you used.
