# Big update (2026-12): shared rules for every phase (read first)

Project: Flutter app «سيد المافيا: Mafia Master», an Egyptian Arabic party game with offline pass-and-play and online rooms on Supabase.
The plan is `docs/plans/BIG-UPDATE-2026-12-PLAN.md`. Its §0 lists the owner's decisions; do not reopen them. Your phase section is your brief. Do exactly what it says. If something in it is impossible or unclear, stop and report. Do not choose a different design.

## Read before coding
- `CLAUDE.md` (non-negotiables).
- `docs/specs/05-zero-leakage-spec.md`, the parts your phase touches.
- `docs/specs/19-new-roles.md` for any role work.
- Grep before you read, and read ranges, not whole files.

## Skills (the owner wants every useful skill used)
Your skill scan stops early: `C:\Users\MO\.agents\skills` holds more than 2,000 entries. So open the SKILL.md files below by their exact path, `C:\Users\MO\.agents\skills\<name>\SKILL.md`. When a skill is not there, try `C:\Users\MO\.claude\skills\<name>\SKILL.md`. Read only the skills your phase needs, and apply them. The route table, «Routes by task type» in `C:\Users\MO\.agents\GIGS-SKILL-REGISTRY.md`, lists more.

| Kind of work | Skills |
|---|---|
| Always | `systematic-debugging` before any fix, `test-driven-development`, `verification-before-completion` |
| Server and SQL | `supabase`, `supabase-postgres-best-practices`, `api-and-interface-design`, `security-and-hardening` |
| Flutter | `flutter-expert`, `flutter-apply-architecture-best-practices`, `flutter-add-widget-test`, `dart-add-unit-test`, `vgv-flutter-animations`, `flutter-build-responsive-layout` |
| UI | `frontend-design`, `ui-ux-pro-max`, `impeccable`, `high-end-visual-design`, `emil-design-eng`, `accessibility`, plus `unslop` as a last pass |
| Arabic copy | `arabic-natural-writing` |
| Game rules and balance | `game-balance-check`, `game-design-review` |
| Before the commit | `code-review-and-quality` |

Skills raise the quality bar. They do not override this brief or the plan.

Name the skills you used in your final report.

## Non-negotiables (breaking one fails the review)
1. **Doc 05, zero leakage.** Nothing on any screen may differ by a player's role: same text length, timing, geometry and sounds. If a change could let a player infer another's role, stop and report.
2. **`lib/engine/**` is pure Dart.** No Flutter imports, no `DateTime.now()`, no unseeded `Random()`.
3. **One engine, two transports.** No `OnlineGameEngine`. No `if (isOnline)` in widgets, except voice controls and the connection banner. Online-only rules arrive as data (rules flags), not as widget checks.
4. **No hardcoded colours, sizes or durations.** Use `lib/ui/theme/design_tokens.dart`, and add tokens there when needed.
5. **No literal user-visible strings** in `lib/ui`. Add keys to both `lib/app/l10n/app_ar.arb` and `lib/app/l10n/app_en.arb`, then run `flutter gen-l10n`. Arabic is Egyptian, short and plain. No tips or advice lines. Western digits.
6. **Arabic text:** line-height 1.6, letter-spacing 0, text scale locked at 1.0.
7. **The server and the Dart engine agree.** Any rule implemented on both sides gets a shared-fixture parity test.
8. **1.7.0 (build 23) players are live.** A server change must not break them. If it would, put it behind a flag in `economy_config` / `operations_control`, off by default, and say so.
9. **Nothing overlaps.** Check at 360×640, 390×844, 640×360, 1280×800 and 800×1280 with 20-character Arabic names.
10. **Every screen fits every device (owner, 2026-12-03).** See «Responsive» below. A screen that only works on a portrait phone fails the review.
11. **Off limits:** rewards amounts (unless the phase says so), ads (do not reduce them), the app name. No secrets in code or output.

## Responsive (owner, 2026-12-03: «لازم يبقا responsive جدا»)
Every new or touched screen works on a portrait phone, a phone on its side, a tablet both ways, a desktop window and the web, at any size between them. Skills: `flutter-build-responsive-layout`, `flutter-fix-layout-issues`, `flutter-accessibility-audit` (and for HTML mockups `ui-ux-pro-max`, `web-design-guidelines`).
- **Layout by available space, not by device.** Use `LayoutBuilder` / `MediaQuery.sizeOf` and the breakpoints in `design_tokens.dart` (`desktopMinWidth`, `compactHeight`, `wideCouncilBreakpoint`, `compactBelow`; add tokens, never literals). Never branch on `Platform` or `kIsWeb` for layout.
- **Landscape.** The Android app is still locked to portrait in `AndroidManifest.xml` (`screenOrientation="portrait"`). Do not unlock it in a phase; the lock comes off once in P9 after every screen passes the landscape checks. Build every screen as if it were already unlocked: on a short, wide window, put side by side what sits one under the other (art beside the text, the table beside the controls).
- **Player seats and pictures scale with the player count and the space.** One function computes seat size from (players, available width, available height): seats grow when there are few players or a big screen and shrink when there are many, between a minimum and maximum token. Avatars, card art, the host crown, names and badges scale with the seat; a 20-character Arabic name truncates, never overlaps. Check 5, 10, 15 seats online and 5, 20, 30 offline.
- **Sheets and dialogs** (the role sheet, rules sheet): bottom sheet on a portrait phone; a centred panel with a max width token on wide screens and landscape. They never cover the whole screen on a tablet or desktop.
- **Text and touch:** text scale stays locked at 1.0; touch targets at least 48 dp; content width capped by `maxContentWidth` on wide screens, with the art filling the rest instead of empty bars.
- **Check sizes (screenshots in the report):** 360×640, 390×844, 412×915, 640×360, 915×412, 800×1280, 1280×800, 1440×900, and 1920×1080 on the web.

## Gates (run them, read the output, report honestly)
- `flutter analyze lib test 2>&1 | tail -30` must show no issues.
- Run the tests you add or touch: `flutter test --no-pub <paths> 2>&1 | tail -40`.
- SQL contracts run locally: `node tool/test_sql_without_docker.mjs <file.sql>`.
- Edge suites: `node --test supabase/tests/<file>.test.mjs`.
- The machine is low on RAM. Never run the whole Flutter suite above `--concurrency=2`.

## Boundaries
- No `flutter build`. No deploys. No hosted Supabase changes: migrations and functions are files only, and Claude applies them live. No Play, AdMob or browser actions.
- Commit your work in this worktree when the gates pass. The message ends with `Co-Authored-By: Codex <noreply@openai.com>`. Do not push.
- **Final report** (English):
  - files changed, and what each does;
  - the gates you ran, with the real tail of their output;
  - anything left open, and any Doc 05 doubt.
