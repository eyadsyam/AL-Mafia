# Report a problem v2 + AI triage agent: plan (v2)

Status: **plan only; the owner answered §9 on 28/11. Building waits for the owner's word.**
- Branch `feature/bug-triage-agent`, cut from `origin/main` at `39fd4587` (1.7.0+23). No game code has changed.
- It ships with the next planned update (no extra version for it), behind flags that stay off until the owner turns them on.
- Code is written per the repo's rules: mockups first, Sonnet/Codex implement, Claude reviews and runs the gates.

v2 replaces the first draft after the owner's review ("think more: will this really be worth it, and will it be built right"). What changed is listed in §12.

This feature is also the owner's New Trend course final project (n8n + AI Agent, discussion Mon 7/12). The n8n side lives in `D:\ACU\New Trend\Tasks\Final Project - Bug Triage Agent\`. §10 says how the course and the game share it without the course deadline bending the game's quality.

---

## 1. The point: what "worth it" means, in numbers

The feature earns its place only if it moves these. Each one is measured before launch (the baseline) and every week after.

| Metric | Today (baseline to measure) | Target 4 weeks after launch |
|---|---|---|
| Problem reports that can be acted on (have the device, the place in the game and the steps) | almost none: the text is ≤500 characters and carries no context | ≥ 80% |
| Time to the player's first answer | never (no reply exists) | ≤ 2 min median while n8n is up |
| Reports answered with no owner work (FAQ, known issue, payment status) | 0% | ≥ 40% |
| Owner minutes per 10 reports | read every row by hand | ≤ 5 (only critical and low-confidence ones) |
| Duplicate collapse (reports per GitHub issue) | no issues exist | measured; the top-3 issues drive the next update's fix list |
| Report → fix → player told | the loop does not exist | 100% of fixed issues tell their reporters in the app |
| 1–2★ Play reviews that mention a bug | measured from the Play Console | going down |

If after 4 weeks the auto-answer rate is under 20% and actionable reports are under 50%, the agent is not paying for itself. Then we keep the v2 report sheet (which is useful on its own) and switch triage off with the flag.

## 2. What is wrong today (checked in the code)

| # | Fact | Where |
|---|---|---|
| 1 | «مشكلة» is one of six tiles in «اقترح تحسين»; bugs and ideas share one inbox | `lib/ui/feedback/feedback_sheet.dart` |
| 2 | The payload is `kind, body (≤500), build, platform`: no OS, no device, no mode or phase, no room, no error | `feedback_api.dart`, edge `player_feedback` |
| 3 | Sign-in is required (`SIGN_IN_REQUIRED`), so a player whose sign-in is broken cannot report it | migration `20261109000200_feedback_rules.sql` |
| 4 | The player gets «اقتراحك وصل» and nothing after it: no number, no status, no answer | `feedback_sheet.dart` |
| 5 | The owner reads each row by hand. Status is only new, read or planned, with no severity, no duplicates and no tracker | `owner_review_screen.dart`, `admin_feedback` |
| 6 | Crashlytics exists **on Android only**. Every Dart error is sent as `fatal: true` (non-fatal ones too). **Web has no error reporting**. Nothing links a player's report to the crash it describes | `lib/platform/crash_reporting.dart` |
| 7 | A 1–3★ in-app rating goes to a separate table and leads nowhere | `rating_sheet.dart`, `submit_rating` |

## 3. The player's side

### 3.1 Where the player can report
- **Always available:** a «بلّغ عن مشكلة» row in Settings and in the profile menu.
  - The «مشكلة» tile in «اقترح تحسين» opens the new sheet, so the suggestion sheet becomes ideas only.
- **Offered at the right moment (the main gain).** A small dismissible banner, at most one a day and never during a match (Doc 05: nothing appears over match phases). It is pre-filled with what happened:
  - next launch after the app **closed unexpectedly** (a clean-exit flag left unset): «اللعبة قفلت فجأة؟ ابعتلنا في ثانية»;
  - an online match that **ended by a disconnect** or a room closed under the player;
  - a **purchase or transfer that failed** or is still pending after its time limit;
  - a **1–3★ rating** in the rating sheet: the thanks state also offers «فيه مشكلة معينة؟».
    - It never hides or blocks the Play review option. That would be review gating, which Play policy forbids.

### 3.2 The sheet (one bottom sheet, house rule)
- The player fills in:
  - «حصل إيه؟» (10–1500 characters);
  - «كنت فين؟» chips (before the match, night, day, vote, end, store, profile, online lobby), pre-selected when the app knows;
  - «حصلت كام مرة؟» (once, sometimes, every time).
- **The block «بيتبعت معاه لوحده» is visible and can be expanded**, so the player sees exactly what leaves the phone. It holds:
  - build, platform, OS and device, language, screen size, app uptime;
  - network type, online health (last RTT, reconnects in this session, voice state: mic permission and ICE state);
  - the current or last match as mode, phase name, player count and room code;
  - **the last 20 error-log lines** (§5.3).
  - **Never included:** roles, night targets, whisper text, chat, or any field Doc 05 protects.
- **The screenshot is opt-in** (off by default). It can only be taken from non-match screens, so a card face or night screen can never be captured.
- **Anonymous players can report.** E-mail is optional for them. The limits sit on the account plus a device hash (§5.1).

### 3.3 After sending
- A **report number** right away (`MM-7K2QX4`).
- A **«بلاغاتي»** list. Each report shows:
  - its status: received, being reviewed, known problem, need info, sent to the team, fixed;
  - the agent's answer;
  - a reply box when the agent asked for more information. The reply re-runs triage on the same report and does not open a new one.
- **Closing the loop:** when the fixing build is installed, the report shows «اتصلحت في نسخة N، شكرًا إنك بلّغت».
  - There is no reward. The owner's priority is the reporting itself, so nothing invites spam.
- **Known problems banner:** when an open issue is critical or has many reports, the owner flips one switch and every player sees «عارفين إن … وبنصلحها». Players stop reporting what is already known.

## 4. The owner's side

- **Critical in under 2 minutes:** a push (existing `push_owner`) and an e-mail. Critical means paid but nothing delivered, the app will not open, a match crashes for everyone, or saved data or an account is lost.
- **GitHub issues** written in English, labelled by area and severity, with steps to reproduce. They never contain the player's e-mail, user id, room code or screenshot.
  - Duplicates add a comment and raise a `reports: N` counter in the issue body, so the issue list sorted by that counter is the fix list.
- **An admin «البلاغات» tab.** Filters: decision, severity, area, needs a human. Each row shows:
  - the player's text;
  - the diagnostics and error tail;
  - the screenshot, through a signed link;
  - the agent's decision with its confidence;
  - the issue link and the reply sent;
  - buttons «صحّح القرار», «رد بنفسك» and «اقفل».
- **Low confidence goes to the owner, not the player.** When the agent is unsure (confidence < 0.6) or a guard check fails (§6.4), the player gets a neutral «وصلنا، بنراجعه» and the row is marked «needs a human».
- **Fixes close the loop automatically.** n8n polls GitHub every 15 minutes for issues closed with a `fixed-in:N` label, and marks every linked report fixed in build N. The players see it when they update. The owner does nothing extra.
- **A weekly digest e-mail every Sunday:**
  - the number of reports;
  - the % answered automatically;
  - the median time to the first answer;
  - the top 5 issues by reports, new critical issues, the agent's corrected decisions, and the Gemini quota used.

## 5. Architecture

```
Game (Android / web)                 Supabase                                 n8n (free Oracle VM, outbound only)
 report sheet ─ call ─▶ edge `bug_report`                                    ┌ «Queue Poller» (every 1 min)
   + diagnostics           · validate, limits, insert `bug_reports`          │   claims up to 5 reports ─┐
   + error tail            · status = queued                                  │                           ▼
   + opt-in screenshot     · screenshot → private bucket (30-day TTL)          │      «Triage Core» (sub-workflow)
 «بلاغاتي» ◀ select ─ rpc `my_bug_reports`                                    │      guards → AI Agent → guards
 known-issue banner ◀ `economy_config` / `known_issues`                       │      → GitHub / e-mails / log
                       edge `triage_api` (secret, service only)  ◀──────────┤ claim / snapshot / result
                         · claim_next(n)  · support_snapshot(report)          │
                         · post_result(report, decision…)                     ├ «Course Demo» webhook → Triage Core
                         · mark_fixed(issue, build)                           ├ «GitHub Fixed» (poll every 15 min) → mark_fixed
 admin «البلاغات» ◀ admin rpcs                                                ├ «Weekly Digest» (Sunday 10:00)
                                                                              └ «Error Handler» (error trigger)
```

### 5.1 Key decisions
1. **n8n pulls from a queue instead of Supabase pushing to n8n.**
   - n8n calls out and nothing calls in, so it can run on the owner's PC without a public URL, a tunnel or an exposed port.
   - When n8n is off, reports wait in the queue and nothing is lost. When it comes back, it catches up.
   - Moving to an always-on host later changes nothing in the app or in Supabase.
   - Claims use `for update skip locked`, so two pollers never take the same report. A claim older than 10 minutes returns to the queue. After 3 failed attempts a report goes to `needs_human`.
2. **The report is saved before any AI runs.** Triage is a side process that can fail without losing anything.
3. **A new `bug_reports` table**, not columns on `player_feedback`. The suggestion inbox stays clean, and the old `kind='problem'` rows are imported once, so the first GitHub backlog comes from real history.
4. **The app ships no secret.** Only `triage_api` holds the n8n shared secret. Supabase secret `TRIAGE_API_SECRET` matches an n8n Header Auth credential, compared in constant time.
5. **One Triage Core sub-workflow** serves every way in (the game queue, the course demo screen, the "need info" reply). The behaviour is identical and is tested once.

### 5.2 Data (`supabase/migrations/2026120x_bug_reports.sql`)
- **`bug_reports`** columns:
  - id, code (unique), user_id (nullable), device_hash, email (nullable, from the account or typed), locale;
  - body, where_phase, frequency, mode, room_code, player_count, build, platform, os, device, net jsonb, error_tail jsonb, screenshot_path, trigger (manual, crash_banner, disconnect, purchase, low_rating);
  - status (queued, claimed, answered, needs_human, fixed, closed), attempts, claimed_at;
  - decision, severity, area, confidence, issue_number, issue_url, reply_text, missing_info, fixed_in_build, parent_report (for "need info" replies), created_at, answered_at.
- **`known_issues`** (issue_number, text_ar, text_en, active) for the banner.
- **Functions:**
  - `submit_bug_report` checks the limits: 1 per 2 minutes and 8 a day per account-or-device, plus a daily cap of 500 over all players as a flood guard.
  - `my_bug_reports`, `reply_bug_report`, then `claim_bug_reports`, `post_triage_result`, `support_snapshot` and `mark_issue_fixed` (service only).
  - The admin functions.
- **Access:** RLS on. Anon and authenticated get no direct table access, matching the house pattern.
- **Flags in `economy_config`:**
  - `bug_report_v2` (the sheet);
  - `bug_triage` (the queue is processed);
  - `bug_prompts` (the moment banners);
  - `bug_reward` (the thank-you).
- **Retention:** screenshots are deleted after 30 days; a report's text and diagnostics after 12 months; the report is deleted along with its account (cascade); data deletion requests cover it.

### 5.3 Client
- **`lib/ui/report/`:** the report sheet, the «بلاغاتي» sheet, the known-issue banner, `report_api.dart` and `diagnostics.dart`.
- **`lib/platform/error_log.dart`:** a ring buffer of the last 50 Dart errors plus breadcrumbs (screen opened, reconnect, purchase result, voice state change). It is kept on disk across a crash, so the crash banner can attach the error that killed the last session.
  - It is fed by the same handlers as `crash_reporting.dart`.
  - **On web it is the only error capture there is.**
  - On Android, each report sets the Crashlytics custom key `report_code`, so the owner can jump from a report to its crash.
  - Fix while here: only real crashes are sent as `fatal: true`.
- **Diagnostics** read the match controller only through a narrow, read-only `ReportContext` that exposes mode, phase name, player count and room code.
  - A unit test asserts that no role, target or whisper text can appear in it.
  - Device and OS come from `device_info_plus` (the only new dependency) on native, and from the user agent on web.
- **Unclean-exit detection:** a flag is set on start and cleared on a clean pause or exit. If the flag is still set at launch, the crash banner is shown.
- **Strings** go in both `.arb` files. Tokens come only from `design_tokens.dart`. Arabic line-height is 1.6 with text scale locked.

### 5.4 Privacy and Doc 05
- **Who receives what:**
  - Gemini (Google) receives the report text, the diagnostics and the snapshot fields only. It never receives the e-mail, user id or screenshot.
  - GitHub receives an English summary, the diagnostics and the report code.
- **Policy updates:** the privacy text gains one line on AI sorting of problem reports. The Play Data safety form gets "app info and performance: crash logs, diagnostics", the owner's step in the console.
- **Prompt-injection guards:** the report text is wrapped as data, and the agent cannot exceed one GitHub write per run (§6.4).

## 6. The agent

### 6.1 Decisions
- `answered`: the FAQ, a known issue, or the player's own data answers it. Examples: «تحويلك لسه بيتراجع، أقصى مدة 72 ساعة», or «الأوضة اتقفلت لأن الهوست خرج، ودي قاعدة اللعبة». **No GitHub write.**
- `duplicate`: one comment on the matching open issue, and its counter goes up.
- `new_bug`: one new issue.
- `critical`: one new issue with the critical label, plus an owner alert.
- `need_info`: no GitHub write; the player is asked one or two precise questions.
- `conduct`: the report is about another player's behaviour. **No GitHub write.** The reply points to the existing block and report tools (`player_safety`) and the report is passed to the owner's safety queue.

### 6.2 Tools (7)
- `lookup_faq` (Sheet, later a table).
- `known_issues`.
- `search_open_issues` (GitHub).
- `create_issue` (GitHub).
- `comment_on_issue` (GitHub).
- `lookup_team` (Sheet).
- **`support_snapshot` (new, read-only).** It is what turns the agent from a ticket sorter into real support. From Supabase, for this report only, it returns:
  - the player's purchases and transfers in the last 14 days with their status;
  - coin ledger changes in the last 48 h;
  - for a room code, the room's lifecycle events: who left or disconnected, host leaving, phase timings and server refusals by code.
  - It returns **no roles and no other player's identity**.
  - Because of this, most "I paid and got nothing" and "the room closed on us" reports are answered correctly and at once.

### 6.3 Model and cost
- Gemini 2.5 Flash, with Gemini 3 Flash as the fallback, at temperature 0 and at most 6 iterations.
- Lookups run in parallel in the first step, so a run takes about 3 model calls.
- **Free tier only** (owner, 28/11). The budget strategy is in §9.2: the rule layer, context packing, model rotation and a daily meter.
- When the quota is out, reports stay queued until the reset. Players see «بنراجعه» and never an error.

### 6.4 Guards: code checks after the agent, because the agent is not trusted blindly
Already seen live on 28/11: when a tool failed, the agent invented an owner e-mail. The guards below make that structurally impossible, not just discouraged by the prompt.
- `owner_email` must exist in the team table. Otherwise it becomes the on-call address.
- `issue_url` must match the repo and the issue number. Otherwise it is cleared and the report goes to `needs_human`.
- A decision that requires a GitHub write (new_bug, critical, duplicate) must have its write visible in the tool log. A decision that forbids writes must have none.
- The reply must be in the report's language and at most 400 characters. It must not promise a date, coins or a refund. A keyword check catches those, and a failure sends a neutral reply plus `needs_human`.
- With confidence < 0.6, or any failed guard: neutral reply, `needs_human`, owner notified in the digest. A critical report is always alerted, whatever the confidence.

### 6.5 Evaluation, before players see it
- **An eval set of 30 labelled reports:**
  - 15 come from real `player_feedback` problem rows, anonymised;
  - 15 are written to cover each decision, Arabic and English, injection attempts, and payment and room cases.
- **Gate:**
  - decision accuracy ≥ 85%;
  - critical recall 100%;
  - 0 invented fields;
  - 0 GitHub writes on answered, need_info or conduct.
- **Re-run** on any prompt, model or tool change. The results are stored with the workflow version, in the course docs and later in `docs/reviews/`.

## 7. Failure modes

| What fails | What the player sees | What happens |
|---|---|---|
| n8n off or PC asleep | «وصلنا، بنراجعه»; the report sits in «بلاغاتي» as received | Queued; processed when n8n is back |
| Gemini quota or outage | Same | Fallback model, then an hourly retry; `needs_human` after 3 attempts |
| GitHub down or token expired | Same | The Error Handler e-mails the owner; the report is retried |
| Agent output malformed or guard failed | A neutral reply | `needs_human`; the owner sees it in admin |
| Google OAuth expired (Testing-mode apps expire tokens weekly) | Nothing | The Error Handler alerts. **Re-sign the Sheets and Gmail credentials the day before the 7/12 discussion** |
| Flood or spam | Rate-limit message | Per-account/device and global caps; the agent is never called past the cap |

## 8. Build phases for the game (each ends at a gate; next phase only on the owner's word)

| Phase | What | Gate (evidence) |
|---|---|---|
| G0 | This plan v2 on the branch | Owner OK |
| G1 | HTML mockups: the report sheet (empty, filled, sending, error, rate-limited), «بلاغاتي» with every status and the need-info reply, the 4 moment banners, the known-issue banner, the admin tab | Owner OK on the mockups |
| G2 | Migration: tables, functions, flags, limits, import of old problem rows | `node tool/test_sql_without_docker.mjs` passes, plus `supabase/tests/bug_reports.sql` (limits, anon vs account, own rows only, service-only functions, claim with skip-locked, mark-fixed reaching linked reports, retention) |
| G3 | Edge `bug_report` and `triage_api` | Their `*.test.mjs` pass: good path, bad secret, bad payload, double claim, retry after expiry |
| G4 | Error log, `ReportContext`, diagnostics, unclean-exit flag, Crashlytics `report_code` and the fatal fix | Unit tests (including no role in diagnostics) plus `flutter analyze` clean |
| G5 | The report sheet, «بلاغاتي», banners, entry points, strings | Widget tests per state, `flutter test` green, emulator screenshots of each state in Arabic and English, and the leakage suite still green |
| G6 | Admin tab | Widget test plus a screenshot |
| G7 | n8n production workflows: Queue Poller, Triage Core with guards, GitHub Fixed, Weekly Digest, Error Handler, and the 7 tools | Eval gate (§6.5) plus an end-to-end run on the local Supabase: report → issue → answer in «بلاغاتي» → mark fixed → «اتصلحت» |
| G8 | Owner-only rollout: flags on for the owner's accounts on the live project for a week of real use | **Owner's word** for migrations live and edge deploys; the digest is read together |
| G9 | Everyone, with the next update | **Owner's word** for build, upload and the flag flip, then a 4-week metric review (§1) |

## 9. Decisions (owner, 28/11)

1. **n8n runs on a free, always-on server.**
   - **Oracle Cloud Always Free**: an Ampere A1 VM, Docker n8n, with SQLite data on the boot volume plus a nightly backup to Drive.
   - **Sizing:** 1 OCPU and 4 GB RAM. Oracle reclaims Always Free VMs that stay idle, so keep the VM small enough that n8n's own use does not look idle, and check the metric in week 1.
   - **Backup host:** Google Cloud e2-micro (always free in us-central1, 1 GB RAM plus a 2 GB swap).
   - **The owner's steps:** both need the owner to create the account and pass card verification. No charge is made inside the free limits.
   - **Nothing needs an open port.** Thanks to the pull model and the GitHub-closed poll (below), nothing reaches the server from outside. The editor is reached through an SSH tunnel (`ssh -L 5678:localhost:5678`), which also makes the Google OAuth redirect `localhost` work.
2. **Gemini stays on the free tier.** Design for a small quota (about 20 requests a day per model, seen in this project):
   - **A rule layer runs before the AI, at no cost:**
     - the same text from the same device within 24 h joins the earlier report;
     - a payment report whose snapshot shows a pending transfer within its 72 h is answered from a fixed template.
   - **Context packing.** Triage Core fetches the FAQ, the team, known issues and open-issue titles with plain nodes, cached for 10 minutes, and puts them in the prompt. The agent's tools are left for writes, the snapshot and opening one issue in full. An average report then needs about 2 model calls instead of 3.
   - **Model rotation:** Gemini 2.5 Flash, then 2.5 Flash-Lite, then 3 Flash. Each has its own free quota, for about 25–30 reports a day in all.
   - **A daily budget meter.** When it runs out, reports wait in the queue until the quota resets at 10:00 Cairo (midnight Pacific). Critical keywords (paid, crash, account lost) still alert the owner by plain rule, with no AI.
   - **Privacy.** The free tier may be used by Google to improve its products, so only the report text, the diagnostics and the snapshot fields are sent. Never names, e-mails or ids. The privacy line says so.
3. **No reward.** The reporting itself is what matters.
4. **Moment banners: all four, capped.**
   - Crash, disconnect and purchase are banners, at most 1 a day and never in a match.
   - The low-rating case is a line in the rating sheet's thanks state, not a banner.
5. **Screenshots in v1, opt-in.**
   - Only from non-match screens.
   - Compressed to ≤ 300 KB on the device.
   - Stored in a private bucket with a 30-day TTL (≈ 270 MB at 30 a day, inside the free 1 GB).
   - Shown to the owner only, never sent to GitHub or Gemini.
6. **`device_info_plus`: yes.** It is the one new dependency.

The **GitHub Fixed** loop polls closed issues every 15 minutes instead of a webhook, so no inbound URL is needed.

## 10. How the course project uses this (deadline Mon 7/12)

The course shows the n8n half working on its own demo screen and its own Sheet and repo. The game half comes later with no rush. The course phases are updated to build the same production design:

| Course phase | Now |
|---|---|
| 2 (done 28/11) | Agent + 5 tools + structured output; live new_bug and duplicate verified |
| 3 | Split into a **Triage Core** sub-workflow plus the code **guards** (§6.4), the Switch on decision, e-mails, the Reports Log, and the **Error Handler** |
| 4 | **Eval set** of 20+ cases with the accuracy table (the course's "test cases", stronger), plus screenshots |
| 5 | **GitHub Fixed** loop and **Weekly Digest** (schedule trigger), docs and JSON without credentials |
| 6 | Slides and a demo script: the business case uses this plan's §1–§2 and the architecture uses §5 |
| 7 | Discussion. Re-sign the Google credentials on 6/12 |

The game's tools (`support_snapshot`, the queue) are shown in the course docs as the "production path", designed but not live. That is honest for the discussion and keeps game secrets out of the course.

## 11. Risks

- **Agent wrong on a payment case.** Mitigated: payment answers come only from `support_snapshot` data, and the guards forbid promises. A critical payment report always alerts the owner.
- **Players see AI answers as cold.** Mitigated: short Egyptian Arabic, no robotic phrasing, and the owner can reply personally from admin.
- **Leakage.** Mitigated: `ReportContext` is narrow and tested, there are no screenshots in a match, and the leakage suite runs at G5.
- **Scope creep before the course deadline.** Mitigated: G1+ starts only on the owner's word, and the course phases do not depend on game code.

## 12. Changes from v1

- Corrected v1's claim of "no crash reporting": Crashlytics exists on Android, but it marks all errors as fatal and does not exist on web.
- Push to n8n became **pull from a queue**, so the PC needs no public URL and loses nothing when off.
- Added the **moment banners**, **known-issue banner**, **need-info reply thread**, **fix loop with an optional thank-you**, and **weekly digest**.
- Added the **`support_snapshot` tool** (payments and room events) and the **`conduct`** decision.
- Added **code guards** (from the invented-e-mail incident), a **confidence → human** path, and an **eval gate**.
- Added **success metrics** with a kill switch, a failure-mode table and retention rules.
