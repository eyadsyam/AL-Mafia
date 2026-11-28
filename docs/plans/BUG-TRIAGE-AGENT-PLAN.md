# Report a problem v2 + AI triage agent: plan

Status: **draft, waiting for the owner's OK**. Branch `feature/bug-triage-agent`, cut from `origin/main` at `39fd4587` (1.7.0+23).
Nothing here is built or shipped yet. The feature rides with the next planned update (no extra version for it). It ships behind a flag that stays off until the owner turns it on.

This feature is also the owner's New Trend course final project (n8n + AI Agent, discussion 7/12). The n8n workflow lives in `D:\ACU\New Trend\Tasks\Final Project - Bug Triage Agent\`. The game and the course share one workflow: the course demo uses its own web screen, and the game sends real reports.

---

## 1. Why: what is wrong today

The only way a player can report a problem today is the «مشكلة» tile inside «اقترح تحسين» (`lib/ui/feedback/feedback_sheet.dart`, edge `player_feedback`, table `player_feedback`). The owner judges it weak. Concretely:

| # | Today | Effect |
|---|---|---|
| 1 | A problem is just one of six suggestion tiles, at most 500 characters. | Bugs and ideas sit in one inbox, and nothing marks a bug as urgent. |
| 2 | Only `kind`, `body`, `build` and `platform` are sent: no device, no OS version, no mode or phase, no room, no error. | The owner has to guess how to reproduce a bug, and most reports cannot be acted on. |
| 3 | The player gets «اقتراحك وصل» and never hears back. | The player has no report number, no status and no answer, so they don't report again and leave a 1-star review instead. |
| 4 | The owner reads every row by hand in the admin screen. Statuses are new, read and planned. | There is no duplicate detection, no severity and no link to a tracker. Ten players with the same crash become ten rows to read. |
| 5 | Nothing is ever captured when the app actually fails: no crash or error reporting at all. | The most useful evidence, the error the player just hit, is lost. |
| 6 | Sign-in is required before reporting. | A player whose sign-in is the thing that is broken cannot report it. |

## 2. What we build: the target experience

**For the player**, a separate «بلّغ عن مشكلة» entry in Settings, in the profile menu, and on the error and «الاتصال اتقطع» states.
- The suggestion sheet keeps «اقترح تحسين» for ideas only. Its «مشكلة» tile moves the player to the new sheet.
- **One bottom sheet** (house rule: sheets over screens). It asks:
  - «حصل إيه؟»: free text, 10–1500 characters;
  - «كنت فين؟»: chips (before the match, night, day, vote, end of match, store, profile, online lobby);
  - «حصلت كام مرة؟»: once, sometimes, every time.
  - It also offers an optional screenshot, the last one the app captured, which the player can untick.
- **Collected automatically, and shown under «بيتبعت معاه لوحده»:**
  - build, platform, OS version and device model;
  - app language and screen size;
  - mode, phase and room code of the current or last match;
  - the last 20 lines of the in-app error log (§4.3).
  - Roles are never included, and neither is anything Doc 05 protects.
- The player gets a **report number** at once (`MM-xxxxxx`), and a **«بلاغاتي»** list shows each report's status: received, being reviewed, known problem, needs info, fixed in version X.
- **The answer comes back inside the game** (and by e-mail when the player has one) within about a minute. Three kinds of answer:
  - a known problem: «دي مشكلة معروفة، بنصلحها»;
  - a FAQ answer: «ده مش عطل: الدور ده بيشتغل كده…»;
  - a question back: «محتاجين تعرفنا كنت أونلاين ولا قعدة».
- **No sign-in needed.** An anonymous player can report too; the e-mail field is optional for them. This is safe because the rate limits move to the device and the account.

**For the owner:**
- Every report is **triaged in under a minute** by the agent: new bug, duplicate, needs info, critical, or not a bug.
- New bugs become **GitHub issues**, labelled by area and severity, with reproduction context. The issue never carries the player's e-mail or id.
- Duplicates become a comment plus a «+1» on the existing issue, so the issue with the most +1s is the next fix.
- **Critical problems ping the owner at once:** crash on start, purchases or coins lost, online unjoinable, data loss. They arrive as a push (the existing `push_owner`) and an e-mail.
- The admin screen shows, for every report: the decision, the severity, the issue link and the reply that was sent.
  - When the owner marks an issue fixed in build N, every player on that issue sees «اتصلحت في نسخة N» in «بلاغاتي».
- A weekly line: reports, % answered automatically, duplicate rate, time to first reply, and the top 3 areas.

## 3. Architecture

```
Game (Android / web)                Supabase                                n8n (AI Bug Triage Agent)
 «بلّغ عن مشكلة» sheet  ── call ──▶  edge `bug_report`                       Webhook (header secret)
   + auto diagnostics                 · validate, rate-limit (device+user)    → Normalize / IF valid
   + error-log tail                   · insert `bug_reports` (status=received)→ AI Agent (Gemini + fallback)
   + optional screenshot              · upload screenshot (private bucket)        tools: search issues, create issue,
 «بلاغاتي» list  ◀── select ──        · if flag on: POST to n8n (waitUntil,        comment +1, lookup team, lookup FAQ
   status + reply                       3s timeout; failure = stays received)   → Switch on decision → emails, log
                                    edge `bug_report_triaged`  ◀── POST ───  → callback with decision, severity,
                                      (header secret) updates the row,          issue number/url, reply_to_player
                                      push_owner if critical
 Admin «البلاغات» tab ◀── admin rpc
```

Decisions and why:
- **The game never calls n8n directly.** The edge function holds the webhook URL and secret (Supabase secrets `TRIAGE_WEBHOOK_URL`, `TRIAGE_WEBHOOK_SECRET`). The app ships no secret, and n8n can move without an app update.
- **Losing a report is impossible by design.** The row is written first, and triage is a best-effort side effect. If n8n is down, the report stays «received» in the owner's admin screen exactly as today. A nightly retry re-sends rows still `received` after 30 minutes.
- **A new table, `bug_reports`, not more columns on `player_feedback`.** The two have different fields, statuses and limits, and the suggestion inbox stays clean. Old `kind='problem'` rows stay readable in the old admin tab.
- **The agent decides and fixed automation executes.** n8n sends e-mails from fixed templates, and the agent has no close or delete tool. The GitHub token is fine-grained: one private repo, Issues read and write.
- **Privacy:**
  - GitHub issues hold the report text, the diagnostics and the report number only. They never hold the e-mail, user id or room code. The room code stays in Supabase and the admin screen only.
  - The privacy text gains one line: problem reports are read by an AI service (Google Gemini) to sort them. The Play Data safety form gets the matching line, which is the owner's step.

## 4. Pieces in the game repo

### 4.1 Database (`supabase/migrations/2026120xxxxxxx_bug_reports.sql`)
- `bug_reports` columns:
  - id uuid, code text unique (`MM-` + 6 chars), user_id (nullable for anonymous), device_hash, email (nullable)
  - body, where_phase, frequency, mode, room_code, build, platform, os, device, locale, error_tail jsonb, screenshot_path
  - status (`received|triaging|known|need_info|new_bug|critical|not_bug|fixed`)
  - decision, severity, area, issue_number, issue_url, reply_text, fixed_in_build, created_at, triaged_at
- Access: RLS on, with no direct access for anon or authenticated. All access goes through security-definer functions:
  - `submit_bug_report(...)` checks limits: 1 per 2 minutes, 10 a day per user or device;
  - `my_bug_reports(p_user, p_device_hash)` returns the player's own reports;
  - `triage_bug_report(...)` is service only;
  - `admin_bug_reports(...)` and `admin_bug_mark_fixed(p_issue, p_build)`.
- A flag `bug_triage_enabled` in `economy_config`, off by default.
- Tests in `supabase/tests/bug_reports.sql`:
  - limits;
  - anonymous vs signed-in;
  - a player sees only their own reports;
  - the secret-only functions are not executable by anon or authenticated;
  - mark-fixed reaches every linked report.

### 4.2 Edge functions
- `bug_report`: validates, inserts, signs a screenshot upload URL, and forwards to n8n with `EdgeRuntime.waitUntil` and a 3 s timeout. Refusals by code: `TOO_SHORT`, `RATE_LIMITED`, `BAD_REQUEST`.
- `bug_report_triaged`: checks `X-Triage-Secret` with a constant-time compare, validates the agent's JSON against the schema, updates the row, and calls `push_owner` when the decision is `critical`.
- `*.test.mjs` for both: good path, bad secret, n8n down, malformed agent output.

### 4.3 Client (Flutter)
- `lib/ui/report/`: `report_problem_sheet.dart`, `my_reports_sheet.dart`, `report_api.dart`, `diagnostics.dart`.
- `diagnostics.dart`:
  - build and platform come from `app_build.dart`;
  - OS and device come from the platform channel or the web user agent (this may need `device_info_plus`, which is the only new dependency; it is a decision point, §7);
  - the current or last match context is read from the match controller as mode, phase and room code only.
- **In-app error log**: a ring buffer of the last 50 `FlutterError.onError` and `PlatformDispatcher.onError` entries plus key breadcrumbs (screen opened, online reconnect, purchase result). It stays in memory and on disk, leaves the device only inside a report the player sends, and has no outside crash SDK.
- Entry points:
  - Settings: a row of its own, under «اقترح تحسين»;
  - profile;
  - the generic error and offline states.
  - The «مشكلة» tile in the suggestion sheet opens the new sheet.
- Strings in `app_ar.arb` / `app_en.arb`. Every colour and size comes from `design_tokens.dart`. Arabic line-height is 1.6.
- Tests:
  - widget tests for the sheet (validation, chips, the auto block, send states) and the reports list (each status);
  - a unit test that the diagnostics never contain a role;
  - `flutter analyze` and `flutter test` must stay green.

### 4.4 Admin
- A «البلاغات» tab in `owner_review_screen.dart`:
  - filters by decision and severity;
  - each row shows the issue link, the reply sent, the player's device and the error tail;
  - a «اتصلحت في نسخة…» button calls `admin_bug_mark_fixed`.

## 5. Pieces in n8n (course repo)

- Phases 2 and 3 of the course plan are already planned: the agent, its five tools, structured output, the Switch, e-mails, the log, and an error workflow.
- For the game they add:
  - **header auth** on the webhook, a `Header Auth` credential with the same secret;
  - a **callback node** (HTTP Request to `bug_report_triaged`) after the decision;
  - **«+1» counting** on duplicates (a comment plus a reaction, or a `reports: N` line in the issue body);
  - the agent's reply text in **Egyptian Arabic or English**, following the report's locale.
- **Hosting.** Supabase cannot reach `localhost:5678`. Production needs n8n on a public URL, which is a decision point (§7). The course demo keeps running on the local n8n.

## 6. Phases and gates (game side)

| Phase | What | Gate |
|---|---|---|
| G0 | This plan and the branch | Owner OK on the plan |
| G1 | HTML mockups: the report sheet, «بلاغاتي» with every status, the admin tab (house rule: mockups before code) | Owner OK on the mockups |
| G2 | Migration, SQL tests, flag (off) | `node tool/test_sql_without_docker.mjs` passes, plus the new SQL test |
| G3 | Edge functions and their tests | Edge `*.test.mjs` pass |
| G4 | Client sheet, list, diagnostics, error log, entry points | `flutter analyze` with 0 errors and 0 warnings, `flutter test` green, emulator screenshots of each state |
| G5 | Admin tab | Widget test and an emulator screenshot |
| G6 | n8n: header auth, callback, +1, locale reply. Hosted n8n | End to end on staging: report → issue → reply visible in «بلاغاتي» |
| G7 | Owner-only rollout (flag on for owner accounts), then everyone with the next update | **Owner's word** for migrations live, deploy, upload and flag flips |

The course deadline comes first: course phases 2–4 (agent, emails, tests) must be done by Wed 2/12 for the 7/12 discussion. G1 can run in parallel with them, because the mockups only need the owner's eyes.

## 7. Decisions for the owner

1. **Where n8n runs for real players:**
   - a small always-on host (VPS or n8n Cloud);
   - the owner's PC through a Cloudflare tunnel (only while the PC is on);
   - or keep triage for the course demo only, so the game gets v2 reporting and the owner reads reports in admin.
2. **Gemini quota.** The free tier is about 20 requests per model per day. That is enough for a soft launch, but real volume needs a paid key or a cheaper model.
3. **`device_info_plus`** as a new dependency, against user-agent parsing only.
4. **The screenshot attachment**: in v1 or later. It costs storage (a private bucket, deleted after 30 days).
5. **Reply by e-mail too**, or only inside the game.
