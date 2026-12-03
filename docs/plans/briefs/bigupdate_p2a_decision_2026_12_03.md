# P2a: answers to the blocker (Claude, 2026-12-03)

Continue P2a from `docs/plans/briefs/bigupdate_p2a_rules_engine_server_2026_12_03.md`.

1. **Mid-discussion confrontation stays offline-only.** Do not build it on the server. «القاسية» online runs with the confrontation where it happens today (the day opening), and every other brutal setting applies as described. In `RulesChoice`, `midDiscussionConfrontation` is applied offline and ignored online. Leave a code comment that cites this decision. Reveal-victim and the pressure curve still get server support and parity, as the brief says. If either of them also needs a scheduler change, stop and report again.
2. **`RULES_NOT_ALLOWED_HERE`.** You may add its two ARB keys, one in `app_ar.arb` and one in `app_en.arb`, run `flutter gen-l10n`, and add the one line in the existing refusal-code → sentence mapping in `lib/ui`. That is the only UI change allowed.
   - Arabic: «الطريقة دي للأوض الخاصة بس.»
   - English: "This way is for private rooms only."
3. **Unchanged:**
   - P5a is running in the same worktree; leave `20261203000400_role_price_3000.sql`, `role_price_3000.sql`, `push.ts` and its tests alone.
   - M3-15 is a known stale test (host handover); leave it.
   - Do not commit.
