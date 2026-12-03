# Phase P2a: one rules system, engine and server half

Read `docs/plans/briefs/bigupdate_common_2026_12_03.md` first, including its Skills section. Then read section «P2. One rules system» of `docs/plans/BIG-UPDATE-2026-12-PLAN.md`.

The screens wait for the owner to approve mockup #m3. This phase is everything in P2 **except the UI**. Do not touch `lib/ui/**` or ARB files, apart from the one compile-only change described under Boundaries.

## Build (the P2 step numbers)
- **Step 1.** Create `lib/engine/rules_choice.dart`, pure Dart: `RulesChoice` with `preset` ∈ {fast, classic, brutal, custom}, `MatchSettings` and role counts.
  - A ready way derives its settings and counts from `MatchPreset` exactly as today.
  - Custom validates: at least 1 Mafia, Mafia-team below half, at most 1 Detective, and the existing per-role minimums.
  - Give it a `toJson`/`fromJson` pair that the server mirrors.
- **Step 3, server half.**
  - Extend `supabase/functions/_shared/room_configuration.ts`: speech 30/45/60/90, discussion 120/180/300/420.
  - Accept the existing booleans plus `dayTieRule`, `abstainAllowed`, `bulletsEnabled`, `openingRoundEnabled` and `confrontationSeconds`. Grep what is already accepted before adding.
  - Add server support with Dart parity fixtures for three things:
    - reveal-victim (the night victim's role in the morning payload);
    - the pressure curve;
    - mid-discussion confrontation.
  - If any of these needs more than the shared TS core and the existing functions, stop and report before building it.
- **Step 4.**
  - Room settings gain `preset` and `roleCounts`, validated on the server with the same rules as `RulesChoice`.
  - `start_match` deals from the stored `roleCounts` when they are present. When absent, which is what 1.7.0 hosts send, it keeps today's behaviour exactly.
  - Settings survive a host change. They already live on the room; prove it with a test.
- **Step 5.** Private rooms accept the four ways. Public and queue rooms accept the three ready ways only. The server refuses `custom` there with `RULES_NOT_ALLOWED_HERE`; add the refusal sentence the way other codes have theirs (grep an existing code).
- **Step 6, server half.** Store the host's last way in the profile settings, using the existing pattern for profile preferences. New rooms created without explicit settings start from it.
- **Step 7, engine half.**
  - Offline bounds become 5–30 in `match_engine.dart` and the balance guard. Online stays 15.
  - Deck rule for 21–30: extend the current classic, fast and brutal formulas unchanged for now. The balance run that tunes 21–30 comes later; say so in a code comment.
- **Step 8.** Write a test where a 1.7.0-shaped client joins a room whose settings carry the new keys, plays and finishes (edge harness). Show that `GameSnapshot` and `RoomOptions` parsing ignores unknown keys.

## Boundaries
- `lib/ui/**` may change only where a compile error forces it, for example a renamed engine API. List every such line in the report.
- 1.7.0 must keep working against the new server: same replies for old-shape requests. Prove it with the old-shape test above, and compare refusal codes for old requests before and after.
- Do not commit; Claude commits and deploys.

## Gates
- `flutter analyze lib test`
- the engine tests you add or touch
- `node --test supabase/tests/online_fuzz.test.mjs supabase/tests/match_edges.test.mjs` plus every edge suite that covers `room_settings`, `start_match` or `create_room`
- the parity fixtures

**This runs in parallel with P5a**, which touches only a new migration and a SQL test. Leave those files alone.
