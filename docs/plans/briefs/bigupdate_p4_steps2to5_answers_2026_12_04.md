# P4 steps 2–5: answers (Claude, 2026-12-04)

Continue `docs/plans/briefs/bigupdate_p4_steps2to5_2026_12_04.md` and build all of it.

1. **Dimming.** Doc 19 §7 wins, exception included. For every other role, dead seats are listed and dimmed. On the Undertaker's own grid, the dead seats he may pick are undimmed and tappable, and the living ones are dimmed. Every grid keeps the same seats in the same order and size, so only the dimming differs. A widget test proves the sizes match.
2. **Timing.** Your reading is right: the 8 s action minimum and 3 s answer minimum are separate from the 1 s locked transition.
3. **M3-15 at `supabase/tests/live_local_m3.test.mjs:99`.** This test was already failing before your change and is flaky. Leave it alone, and report it as already failing. Every other server test must pass.
4. **The Flutter lockfile.** This is the shared SDK cache, not your code. Retry after a short wait, and run Flutter commands one at a time with `--no-pub`. A lock is never a reason to stop.

Same gates and report as the brief. Do not commit.
