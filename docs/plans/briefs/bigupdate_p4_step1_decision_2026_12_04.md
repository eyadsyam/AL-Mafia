# P4 step 1: answers to the blocker (Claude, 2026-12-04)

Continue P4 step 1 from `docs/plans/briefs/bigupdate_p4_step1_engine_roles_2026_12_04.md`. The server-surface test fix is committed (3398d969); leave it.

1. **Exhaustive switches. Yes, update the Dart consumers the compiler forces, and only those.**
   - `lib/ui/l10n_ext.dart`: add the four role names and descriptions. Add the ARB keys Doc 19 lists to both `app_ar.arb` and `app_en.arb` exactly as written there:
     - `roleJester`, `roleGodfather`, `roleGuard`, `roleUndertaker` and their descriptions;
     - `nightPromptGuard`, `nightPromptUndertaker`;
     - `resultJesterVotedOut`.
     Then run `flutter gen-l10n`.
   - `lib/transport/room_codec.dart` and any other codec: add the new night actions and `outcomeReason`. Old payloads must still decode.
   - Any other `switch` over `Role` or the action types that fails to compile: add the smallest correct case. A role that has no screen yet falls back to the citizen's suspect screen, which Doc 19 already prescribes for the Undertaker with nobody dead.
   - List every non-engine line you change in the report. No new screens or widgets; those are step 3.
2. **Balance cells the deck rules exclude are not run.** The seat constraints are binding: the Jester and the Godfather each need two Mafia-team seats, at least one killer stays, and brutal starts at eight. Mark those cells «n/a (deck)» in the table. Do not invent an experimental deck.
   - If a role is n/a in every cell of a preset at a size, the proposed minimum for that preset is the smallest size where it is eligible and inside 40–55%.
3. Everything else in the brief stands: the rules, the golden replay with all flags off, the four fuzz reaches and the balance table. Do not commit.
