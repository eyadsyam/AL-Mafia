# P4 steps 2–5: Guard, Undertaker and Godfather on the server, in the UI and in the catalog (Claude, 2026-12-04)

Read `docs/plans/briefs/bigupdate_common_2026_12_03.md` first, including its Skills and Responsive sections. Then read:
- `docs/specs/19-new-roles.md` in full. §2 and §9 now hold the final minimums.
- «P4» in `docs/plans/BIG-UPDATE-2026-12-PLAN.md` (steps 2–5, tests, files).
- `docs/specs/05-zero-leakage-spec.md`, the sections on night screens, timing and the result screen.

Extra skills: `supabase`, `supabase-postgres-best-practices`, `flutter-add-widget-test`, `flutter-build-responsive-layout`, `test-driven-development`, `dart-use-pattern-matching`, `verification-before-completion` (under `C:\Users\MO\.agents\skills\` or `C:\Users\MO\.claude\skills\`).

## Scope
- **In:** الحارس (guard), التُّربي (undertaker), العرّاب (godfather).
- **Out:** المهرج. He stays in the engine with his switch off. No server, UI, setup row or catalog row for him in this step. The two Jester lever options stay off.
- **Minimums:** Guard 6, Undertaker 6, Godfather 11, and all three together 14. They are deck rules with refusal codes, the same way the existing minimums work.

## Do
1. **Server** (`supabase/functions/_shared/*` night and ballot cores, `submit_night_action`, `resolve_night`, `resolve_vote`, `start_match`, `purchase_access.ts`): the same rules as the Dart engine, refusal codes for illegal targets and for decks under the minimums. Add parity fixtures shared with the Dart engine for each role, including the Guard redirect with the Doctor, the Godfather mask spent once, and the Undertaker read of a dead seat. `outcomeReason` stays null for these roles.
2. **Migration** (a new file in `supabase/migrations/`, not applied): the catalog row `role_godfather` as a store item and `guard` and `undertaker` free (always owned), **inactive** behind a new `economy_config.new_roles_enabled`, default false. Rooms must refuse the three roles while the flag is off. A 1.7.0 client must keep working against the new server.
3. **UI:**
   - role cards and help sheets as small in-place sheets, never new screens;
   - night screens for the Guard and the Undertaker in the same layout as the existing ones, with the same duration and sounds (Doc 05). With the Undertaker in the deck, every role's grid lists dead seats dimmed (Doc 19 §7);
   - the Godfather's first check answer looks exactly like a Citizen answer;
   - setup rows and online room-settings rows with their minimums, hidden while `new_roles_enabled` is off;
   - the art is not approved yet. Use the existing role-card placeholder path, so the art can be dropped in later without code changes.
   - Every screen must fit every size in the common brief's Responsive list.
4. **Doc 05 widget tests:** the night screens are identical in size and time across all roles; the morning text never reveals a Guard or Undertaker action.

## Gates
- `flutter analyze --no-pub lib test`
- `flutter test --no-pub --concurrency=2 test/engine test/transport test/ui` (or the UI test folders that exist)
- the server tests: `node --test supabase/tests/*.test.mjs` and `node tool/test_sql_without_docker.mjs <the new migration>`
- the golden replay with all flags off, unchanged

Do not apply the migration, deploy functions, build the app or commit. Claude reviews, applies, deploys and commits.

## Report
- The gate output.
- Every refusal code you added.
- Any Doc 19 or Doc 05 rule that was ambiguous, and how you read it. If one cannot be built as written, stop and report.
- The skills you used.
