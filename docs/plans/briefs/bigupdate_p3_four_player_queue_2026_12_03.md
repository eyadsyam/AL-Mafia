# Phase P3: four-player online and the queue at 4

Read `docs/plans/briefs/bigupdate_common_2026_12_03.md` first, including its Skills and Responsive sections. Then read «P3» and decisions D5, D6, D10 in `docs/plans/BIG-UPDATE-2026-12-PLAN.md`, and the Doc 05 rules in `docs/specs/05-zero-leakage-spec.md` (grep for the sections you need).

Why this matters: production shows almost no finished online matches, because five strangers rarely meet in the same minute. Four-player tables and a queue that forms at 4 are the main fix.

## Build
1. **Engine.**
   - Accept 4 players only with the online four-deck: Mafia, Doctor, 2 Citizens.
   - Only when the rules say online. This comes as a rules flag passed in by the online session (`RulesChoice` / `MatchSettings`, from P2a), never as an `isOnline` widget check.
   - The offline minimum stays 5. The four-deck is fixed; no store roles at 4.
   - The win check at 4 must be right: one Mafia left against one other ends the match. Write a test for every ending.
2. **Server.**
   - `min_players` becomes 4 for rooms where every seated client can play it.
   - First find out whether 1.7.0 (build 23) can render a 4-player match. Read its engine bounds and codecs at the 1.7.0 tag, or the code paths that are unchanged since then.
   - If 1.7.0 cannot, a room drops to 4 only when every seated client reports a build ≥ 24 (`client_build`). If `client_build` is missing from heartbeat or join, add it.
   - The 4-player game sits behind `four_player_enabled` in `operations_control` / `economy_config` (use the existing pattern), off by default.
3. **Queue.** `queue_tick` (or whatever forms queue rounds; grep it):
   - opens a round when 4 are waiting (today 5);
   - takes up to 8 who are present in that moment (today 10);
   - makes the room at 4 confirmed.
   - With the flag off, everything behaves exactly as today.
4. **Balance.** Run the engine fuzz or balance harness for the four-deck (at least 5,000 matches) and report the Mafia win rate. The target is 40–55%. If it falls outside, do not change the deck. Report the number and two options (timers, or the Doctor's self-save rule), and Claude decides.
5. **Abandoned rooms during the reveal (investigate, fix if it is a real bug).**
   - The archive-abandoned-rooms job (`supabase/migrations/20260902000300_abandoned_rooms.sql:48`; the function was last replaced in `20260928000900_unpublished_presence.sql:123`) can finish a room during `reveal` after `age_presence` strikes.
   - Now that `room_clock` turns phases on the server, check whether this ends a match that still has enough present players.
   - If it does, fix it in a new migration so that a room is archived only when its players are really gone.
   - Add a SQL contract test.
   - Report what you found either way.

## Tests
- Engine: the four-deck, the 4-player endings, and offline still refusing 4.
- Server: queue at 4 and at 8; a mixed-build room stays at 5; the flag off gives today's behaviour.
- A parity fixture for the four-deck deal and win check.
- Fuzz with 4-player matches: `FUZZ_MATCHES=2000 node --test supabase/tests/online_fuzz.test.mjs`.
- 1.7.0 safety: old-shape requests get the same replies and refusal codes as before.

## Boundaries
- No UI changes. The lobby already reads `min_players` from the server. If a widget hardcodes 5, list it in the report and do not change it; P7 does the screens.
- Do not touch the P2a files except where P3 needs to (the rules flag). Do not touch `build/review/` or `design-system/`.
- Do not commit. Claude reviews, commits and applies the server half live with the flag off.

## Report
- The gate output.
- The balance number.
- What 1.7.0 can do at 4.
- The abandonment finding.
- The skills you used.
