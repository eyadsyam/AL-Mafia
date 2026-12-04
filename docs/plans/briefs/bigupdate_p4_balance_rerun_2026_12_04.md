# P4 balance run, redone on the Doc 13 harness (Claude, 2026-12-04)

The engine work is committed (375294aa). The balance table in `build/review/role_balance.md` cannot be used, because it was driven by the fuzz driver's **uniform random legal moves**. Under random play the town votes blindly, so the Mafia win 66–89% in every cell, with or without a new role, and the absolute 40–55% target says nothing about the roles. Stop the old worker if it still runs.

## Redo it like this
1. **Driver.** Use the Doc 13 balance harness, `test/support/balance_driver.dart`: the town policies of Doc 13 §6, with the Mafia playing as the harness plays them. P3 used the same harness for the four-deck (50.58%). Extend the driver's policies to the four new roles, following Doc 19:
   - the Guard picks a ward the way the Doctor picks;
   - the Undertaker's read feeds the town's reads the way a Detective answer does;
   - the Jester acts as a Mafia seat at night and draws suspicion like a Mafia seat by day;
   - the Godfather is a Mafia seat whose first check reads «مواطن».

   Keep the harness's no-clairvoyance rule: no policy reads hidden state.
2. **Baseline first.** For every preset and size, run the same cell **without** any new role. The new roles are judged by the change they make against this baseline, not against an absolute band.
3. **Cells.**
   - Sizes 5–30.
   - Presets fast, classic and brutal, with the deck rules binding (`n/a (deck)` as before).
   - Scenarios: the baseline, each role alone, and all four together.
   - 2,000 matches per cell (±2.2 points). If time allows after the whole grid, add more to the cells within 2 points of a threshold.
4. **The table**, written to `build/review/role_balance.md` (replace the old one, and keep the old one as `role_balance_random_moves.md`):
   - per cell: the Mafia win %, its 95% interval, n, and **Δ against the baseline**;
   - flag |Δ| > 5 points with † and |Δ| > 8 points with ‡;
   - also flag a baseline cell outside 40–55%, because that is the existing game, so Claude can see where the harness itself sits.
5. **Proposed minimum per role and preset:** the smallest eligible size from which every larger size has |Δ| ≤ 5. If there is none, say so, and say which direction the role pushes (Mafia up or down) and by how much.

## Gates
- The table.
- `flutter test --no-pub --concurrency=1` for the harness tests you touch.
- `flutter analyze --no-pub lib test`.

Do not change engine rules. If a role is clearly too strong or too weak, report it with numbers and two possible rule tweaks from Doc 19's own levers. Claude decides. Do not commit.

## Report
- The baseline band.
- The proposed minimums.
- Any role outside |Δ| ≤ 5 at every size.
- The skills you used.
