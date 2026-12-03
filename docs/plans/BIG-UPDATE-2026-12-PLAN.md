# The big update: online for friends, «السهرة», one rules system, new roles (plan, 2026-12-03)

Source of every decision: the owner's grilling session on 2026-12-03 (10 rounds,
confirmed «صح، اكتب الخطة»). Background and production numbers are in
`docs/plans/ONLINE-REWORK-PLAN.md` §1. This plan replaces that file's §3
(phases A–G); its §2 (what is already live and in code) still stands.

Executors: **Codex** writes code and tests, one phase per brief. **Claude**
writes the mockups and the role rules, reviews every diff (Doc 05 first),
runs the live checks and does every hosted change (migrations, function
deploys, cron). The owner approves the mockups and the role art.

How to run a phase: give Codex `docs/plans/briefs/bigupdate_common_2026_12_03.md`
and this file's section for the phase. Each section is written to be the brief.

---

## 0. Decisions (the owner's, do not reopen)

| # | Decision |
|---|---|
| D1 | Online is **friends first**. «اعمل أوضة» is one tap; strangers come second |
| D2 | Invite link → straight into the lobby: no ad, no mic question before the seat. Mic asked at the first talk; the ad moves to the end of the match |
| D3 | Without the app: Android → Play Store with the room carried through install; iPhone / computer → the web app opens on the room. Account = a name only; Google later |
| D4 | Nobody's friends online → nearest room with people; none → they open a public room themselves and share it |
| D5 | The queue makes a room as soon as **4** are there, and takes up to 8 who are there in that moment |
| D6 | **4-player online** table: Mafia + Doctor + 2 Citizens. Offline stays at a minimum of 5 |
| D7 | The **server** turns the phase when time runs out; no phone needs to be awake |
| D8 | **One rules system** offline and online: «سريعة» / «كلاسيكية» / «قاسية» + «براحتك», same names, same steps. Stored on the server (never lost on a host change). Last used way reopens |
| D9 | «براحتك» always in friends rooms; public rooms and the queue use the three ready ways only |
| D10 | Offline up to **30** players; online stays **15** |
| D11 | **«السهرة»**: every day 20:00–24:00 Cairo, online only. Replaces «ليلة اللعب»; Thursday is «سهرة الخميس» with XP ×3 |
| D12 | In the Sahra: every store role free to use online; a **mode of the night** (queue and push follow it; friends rooms may pick any mode); playing it gives XP ×2 and the mode's stamp; all stamps → a frame |
| D13 | Sahra modes from what exists: «الظلال», «القاسية», «كل الأدوار», «الهمس المكشوف» |
| D14 | Room creation simple for any age; the host feels it is his room: «أوضة إياد», host crown, a «طريقة اللعب» card everybody sees and only he changes, his owned room look dresses the room |
| D15 | New roles: **المهرج** (store), **العرّاب** (store), **الحارس** (free), **التُّربي** (free) |
| D16 | المهرج: Mafia team, the Mafia knows him (the Mafia always know each other; no setting), takes a Mafia seat, never kills; if the day vote puts him out, by any votes, **the Mafia wins** |
| D17 | العرّاب: leads the Mafia; the first time the Detective checks him he reads as «مواطن» |
| D18 | الحارس: guards one player a night; if the Mafia's kill lands on that player, the Guard dies in his place |
| D19 | التُّربي: each night learns the true role of one dead player |
| D20 | Per-role minimum table size from balance, fixed by simulation (start: الحارس 6, التُّربي 6, المهرج 7, العرّاب 8) |
| D21 | Every store role costs **3,000** coins (old and new); past buyers get the difference back as a coin gift |
| D22 | Offline extras: **دوري الشلة** (per saved group, monthly, resets), **كارت الختام** (share image), **«ماتش تاني»** one tap (same people and rules, roles random) |
| D24 | **Every screen fits every device** (owner, 2026-12-03): portrait and landscape phones, tablets, desktop and web. Player seats and pictures scale with the player count and the screen. Built into every UI phase (common brief «Responsive»); P9 unlocks the portrait lock and checks the whole app |
| D25 | **Seats show the player's avatar** (owner, 2026-12-03) in the lobby and the match: the existing boy/girl art (initial when unspecified) in the round ring that lights while the player talks. No portrait choice. The card back only shows during the deal; a card face shows on a seat only when that role is public |
| D23 | Server-only work that does not break 1.7.0 goes live as soon as it passes; everything else ships in one big update after every phase passes its gate and a device test |

Process rules that also bind: mockups in HTML before any new screen (owner
approves), secondary flows in bottom sheets, no tips/advice lines, the app
name never changes, no builds or deploys of the app until the owner says so in
the moment, no extra version bumps.

---

## 1. Waves and ownership

Phases run one at a time per set of files. Two Codex runs in parallel only
when their file sets do not overlap (listed per phase), started 100 s apart.

| Wave | Phase | Who | Ships |
|---|---|---|---|
| 1 | P1 server room clock | Codex | live (server only) |
| 1 | M1 mockups: entry/create, rules picker, Sahra, new roles, league, end card | Claude → owner | — |
| 2 | P2 one rules system (+30 offline) | Codex | app update |
| 2 | P4a role rules spec (`docs/specs/19-new-roles.md`, done 12-03) | Claude | — |
| 3 | P4 step 1: engine only, then the balance run (Doc 19 §9); Claude fixes the minimums | Codex → Claude | — |
| 3 | P4 steps 2–5: server + UI with the final minimums | Codex | app update (server parts flagged off) |
| 3 | P4b role art | Codex images → owner | app update |
| 4 | P3 4-player online + queue at 4 | Codex | app update (server flag) |
| 4 | P5 prices, refund, Sahra entitlement | Codex | live where 1.7.0-safe |
| 5 | P6 «السهرة» event | Codex | server live, UI in update |
| 5 | P7 friends-first entry, room creation, links | Codex | app update |
| 6 | P8 offline extras (league, end card, rematch) | Codex | app update |
| 6 | P9 tablets and landscape | Codex | app update |
| 7 | P10 release check | Claude | owner's go |

---

## P1. The server turns the phase (D7)

**Why.** Today a phone opens each phase when its deadline passes (the host, or
a guest after a staggered grace). If no phone is awake the match stands still.

**Build.**
1. New edge function `supabase/functions/room_clock/index.ts`, authorised like
   `proof_sweep` (header `x-sync-secret` = vault `play_sync_secret`; refuse
   anything else with 401).
2. It selects rooms with `status = 'playing'` whose current phase deadline
   (`room_state.phase_ends_at`) is older than
   `now() - grace` (grace = the client's largest drive grace, read it from
   `lib/transport/online_transport.dart` `_mayDrive`; default 6 s), at most 50
   per run, oldest first.
3. For each room it runs **the same code path `advance_phase` runs** when a
   phase expires (import the shared module; do not copy logic). It acts as the
   server (no claimant). It must be idempotent with phones that ask at the
   same time: the existing expected-phase/superseded guard decides; a
   superseded answer is success.
4. Cron: `room-clock` every 5 seconds via `net.http_post` (same shape as
   `proof-sweep` in `20261118000100_server_guards.sql`), in a new migration
   `supabase/migrations/2026120300xx_room_clock.sql`. Guard with `pg_extension`
   like the other jobs.
5. Metric: `product_metric_daily(event='online_match', prop='clock_advance')`
   +1 for each phase the clock turned.

**Not in scope.** No client change. Phones keep asking as today (1.7.0 too).

**Tests.**
- Edge harness test `supabase/tests/room_clock.test.mjs`: a match where every
  client goes silent after start finishes through the clock alone; a phase
  whose deadline has not passed is never touched; two clock runs and a phone
  asking in the same second produce exactly one advance.
- `online_fuzz.test.mjs`: add a chaos "all phones silent" path that relies on
  the clock; required reach `chaos:clock only`.
- Gate: `FUZZ_MATCHES=60 node --test supabase/tests/online_fuzz.test.mjs
  supabase/tests/room_clock.test.mjs supabase/tests/match_edges.test.mjs`.

**Files.** `supabase/functions/room_clock/**`, one migration, tests. Touches
nothing in `lib/`.

**Live (Claude).** Deploy the function, apply the migration, watch
`cron.job_run_details` and edge logs for 30 minutes, then read
`clock_advance` the next day.

---

## M1. Mockups (Claude, before P2/P6/P7/P8 UI)

One HTML file `design-system/screens/big-update-2-mockups.html`, sections:
`#m1` online entry (friends first, «اعمل أوضة», «العب» for strangers, friends
online now), `#m2` lobby as the host's room (crown, «أوضة إياد», the
«طريقة اللعب» card, big share, 20-second auto-start countdown in public
rooms), `#m3` the rules picker sheet (three ready ways as cards + «براحتك»
with its rows), `#m4` the Sahra (Home line, the mode of the night card, the
stamps), `#m5` new role cards in setup and their help sheets, `#m6` دوري الشلة,
`#m7` كارت الختام, `#m8` tablet landscape of lobby and table. Use the Mafia
identity (`design-system/mafia/`), Egyptian Arabic, no tips. The owner
approves before the matching phase starts.

---

## P2. One rules system (D8, D9, D10)

**Today (facts).** Offline: `MatchPreset` fast/classic/brutal in
`lib/engine/presets.dart`; the roles screen calls them «عادي/صعب» and only
changes counts; speech 30/45/60/90, discussion 120–420. Online: no preset
picker; server allow-list `supabase/functions/_shared/room_configuration.ts`
(speech 30/45/60, discussion 180/300/420); the host's base split lives only in
`lobby_screen.dart` widget state and is lost on a host change; tie rule,
abstain, confrontation seconds, opening round, survivor confrontation and
bullets have no online UI; reveal-victim, pressure curve, mid-discussion
confrontation do not exist online.

**Build.**
1. **One model.** `RulesChoice` (engine, pure): `preset` ∈ {fast, classic,
   brutal, custom} + `MatchSettings` + role counts. A ready way is fully
   described by the preset (settings and the deck rule `roleCounts`); custom
   carries explicit settings and counts. `MatchPreset.minimumPlayers` stays
   the gate (brutal 8).
2. **Names.** «سريعة» / «كلاسيكية» / «قاسية» / «براحتك» everywhere; remove
   «عادي/صعب» from the roles screen (the chip row becomes the same four).
3. **Same steps.** Speech 30/45/60/90 and discussion 120/180/300/420 on both
   sides. Extend the server allow-list to match. Online gains the missing rows
   for tie rule, abstain, bullets, opening round, confrontation seconds.
   Reveal-victim, pressure curve and mid-discussion confrontation get server
   support (needed by «القاسية» online in P6); where the server lacks the
   behaviour, implement it in the shared TS core and mirror the Dart engine,
   with a parity test.
4. **Stored on the server.** Room settings gain `preset` and `roleCounts`
   (validated: engine rules, ≥1 Mafia, Mafia below half, Detective ≤1, per-role
   minimums). `start_match` deals from them. A host change keeps them. Remove
   the widget-only `LobbyBase` source of truth.
5. **Who may choose.** Friends (private) rooms: the four ways. Public rooms and
   queue rooms: the three ready ways only; the server refuses `custom` there
   (`RULES_NOT_ALLOWED_HERE`, with an ar/en sentence).
6. **Last used.** The host's last way is saved (offline: existing stored
   defaults; online: profile setting) and a new room opens with it.
7. **Offline 30.** Engine and setup allow 5–30 (`match_engine.dart` bounds,
   `SeatTokens`). The deck rule for 21–30 comes from the balance sim (P4a run
   with presets at 21–30; target Mafia win rate 40–50% in classic). Every
   offline screen that lists seats must fit 30 with 20-char names at 360×640.
8. **Compatibility.** A 1.7.0 client in a room with the new keys must still
   join, play and finish (it ignores unknown keys; check
   `GameSnapshot`/`RoomOptions` parsing). Add a test with an old-shape client.

**Tests.** Engine: presets produce the same settings and counts as today for
5–20; custom validation table; 21–30 decks. Server: allow-list accepts the new
steps, refuses custom in public/queue rooms, keeps preset and counts across a
host change, start deals from stored counts. Widget: the rules sheet (M1 #m3)
at 360×640 and 640×360, setup with 30 players. Parity: reveal-victim, pressure
curve, mid-discussion confrontation give the same outcome in Dart and TS on
shared fixtures.

**Files.** `lib/engine/{presets,match_engine,models/match_settings}.dart`, new
`lib/engine/rules_choice.dart`, `lib/ui/screens/setup/**`,
`lib/ui/screens/online/{room_settings_panel,lobby_screen,lobby_deal,online_session}.dart`,
`supabase/functions/{_shared/room_configuration.ts,room_settings,start_match,create_room}`,
one migration if the settings column needs a check, l10n, tests.

---

## P4a. Role rules and balance (Claude writes, Codex runs)

Claude writes `docs/specs/19-new-roles.md`: exact rules for the four roles,
night order, interactions, every message each seat sees, and the Doc 05 proof
(what each other seat sees is identical). Codex then runs the engine fuzz
(`test/integration/*fuzz*`) with each role at every table size 5–30 and the
three presets, 10,000 matches per cell, and writes the win-rate table to
`build/review/role_balance.md`. Claude fixes the per-role minimums (D20) from
it. Target: Mafia win rate 40–55% with the role in, never outside 35–60%.

**Order (fixed 12-03).** The engine has none of the four roles yet, so the
balance run cannot come first. P4 step 1 (engine only) lands, then Codex
runs the sims of Doc 19 §9, then Claude writes the final minimums into
Doc 19 §2, then P4 steps 2–5. Doc 19 supersedes the draft rules below where
they differ (the Undertaker grid, the Godfather tie-break, the win check).

Working rules (Claude's draft, to be finalised in Doc 19):
- **الحارس** (town, free, ≥6): night target = any other living player, not
  himself. If the Mafia's kill targets his ward, the kill lands on the Guard
  instead. The Doctor's protection applies to whoever the kill finally lands
  on. The Sniper's shot is outside protection and is not intercepted. Morning
  text is the ordinary death text (no "guarded" wording).
- **التُّربي** (town, free, ≥6): night target = one dead player; learns that
  player's exact role, privately, like the Detective's answer. With nobody dead
  his night screen is the citizen's suspect screen, same geometry and timing.
- **المهرج** (Mafia team, store, ≥7): takes a Mafia seat; wakes with the Mafia
  and sees the team; cannot choose or vote the kill. If the day vote eliminates
  him, the match ends at once: Mafia wins, the result says why. Killed at night
  or by the Sniper: he is just dead. Counts as Mafia for parity and for "Mafia
  below half". The Detective reads him as «المهرج».
- **العرّاب** (Mafia, store, ≥8, needs ≥2 Mafia-team seats): the first
  Detective check on him answers «مواطن»; later checks answer «العرّاب». The
  Elder's suspicion and every other read are unchanged.

---

## P4. New roles in the game (D15–D20)

**Build.**
1. Engine (`lib/engine/models/enums.dart`, `match_engine.dart`, `resolver.dart`,
   `legal_moves.dart`, win checks, deck rules in `optional_roles.dart`):
   the four roles exactly as Doc 19. New `*Enabled` flags like the existing
   three.
2. Server (`supabase/functions/_shared/*` night and ballot cores,
   `submit_night_action`, `resolve_night`, `resolve_vote`, `start_match`,
   `purchase_access.ts`): the same rules; refusal codes for illegal targets.
   Parity fixtures shared with the Dart engine.
3. UI: role cards, help sheets, night screens for each (same layout as the
   existing ones), the result reason for the Jester win, setup rows with their
   minimums, store rows (P5 prices), online room settings rows.
4. Catalog: `role_jester`, `role_godfather` as store items; `guard` and
   `undertaker` free (always owned). Migration adds the catalog rows **inactive**
   until release (flag `new_roles_enabled` in `economy_config`, off).
5. Doc 05: every role's night screen has the same duration, layout and sounds;
   the morning text never reveals a guard or an undertaker check; the
   Godfather's first answer looks exactly like a citizen answer.

**Tests.** Engine unit tests per rule in Doc 19; fuzz includes the four roles
(required reaches: `guard intercepted`, `undertaker read`, `jester voted out`,
`godfather masked`); server tests per role; parity; Doc 05 widget tests
(night screens identical in size/time across roles).

**Files.** Engine role files, `lib/ui/screens/{setup,night,day,postgame}/**`,
online role surfaces, `supabase/functions/_shared/**` and the role functions,
catalog migration, l10n, tests. Overlaps P2's engine files: run after P2.

## P4b. Role art (Codex images, owner approves)

Four role cards in **our** style, never copied from another game: look at the
existing role art (`assets/` role cards, `design-system/mafia/IDENTITY.md`) and
match frame, palette and lighting. Names on the cards in Arabic. Output to
`build/review/role_art/` for the owner; approved files move to `assets/`.

---

## P3. Four-player online and the queue at 4 (D5, D6)

**Build.**
1. Engine accepts 4 players **only** with the online four-deck (Mafia, Doctor,
   2 Citizens) and only when the transport says online (a rules flag passed in
   by the online session, not an `isOnline` widget check). Offline minimum
   stays 5.
2. Server: `min_players` 4 for rooms whose clients can play it. Find out
   whether 1.7.0 can render a 4-player match (it reads `min_players` from the
   server, but its engine may refuse 4). If it cannot, a room only drops to 4
   when every seated client reports a build ≥ the new build (`client_build`
   from heartbeat/join; add it if missing). Behind `four_player_enabled`
   (off until release).
3. Queue: `queue_tick` opens a round at 4 waiting and takes up to 8 present
   (today 5 and 10); the room is made at 4 confirmed.
4. Balance: P4a sim for the four-deck (target Mafia 40–55%; if outside, Claude
   adjusts timers or the Doctor rule, not the deck the owner chose).

**Tests.** Engine 4-deck; server queue at 4/8; mixed-build room stays at 5;
fuzz with 4-player matches.

---

## P5. Prices, refund, Sahra entitlement (D12, D21)

1. Migration: every role item price → 3,000 (`reward_catalog`).
2. Refund: for every past role purchase at a higher price, credit the
   difference once (ledger reason `price_drop_2026_12`, idempotent by
   purchase id), and queue one push «نزّلنا أسعار الأدوار ورجّعنالك الفرق».
   1.7.0-safe: goes live as soon as tested (Claude).
3. Sahra entitlement: in `ensureRoleAccess` (server) and the client `usable`
   check, every role counts as owned **online** while the Sahra window is
   open (20:00–24:00 Africa/Cairo, from `economy_config`, server clock).
   Offline is unchanged. A match that started inside the window keeps its
   roles to the end.

**Tests.** Price rows; refund once (run twice → one credit); entitlement
inside/outside the window and across midnight.

---

## P6. «السهرة» (D11–D13)

1. Server: `economy_config` window and modes; `sahra_status()` (open, ends at,
   mode of the night, Thursday). Mode of the night = deterministic rotation by
   Cairo date over the four modes; a mode whose needs the queue cannot meet
   (e.g. «كل الأدوار» needs 8) is skipped for the queue that day.
2. Replace «ليلة اللعب»: the 20:45 push becomes «السهرة بدأت» at 20:00 to
   reminder sign-ups and players active in 30 days, once a day; Thursday says
   «سهرة الخميس». 1.7.0 sees the push now (server-side text if the push text is
   server-side; check `send_push`).
3. Modes (each is a `RulesChoice` + flags from P2/P4):
   «الظلال» (the scenario, free in the Sahra), «القاسية» (brutal online),
   «كل الأدوار» (every store role dealt; ≥8), «الهمس المكشوف» (whispers on,
   whisper content revealed at the end).
4. Rewards: XP ×2 for a finished match in the mode of the night inside the
   window, ×3 on Thursday (replaces the Thursday XP event); a stamp per mode on
   the profile; all four stamps → a frame (cosmetic grant). Rewards only for a
   finished match (kick-decided matches void rewards, as today).
5. UI (M1 #m4): Home line with the time left and the mode, the queue sheet says
   the mode, friends rooms pick any mode in the rules sheet during the window.

**Tests.** Window and rotation across dates/time zones; XP multipliers; stamp
and frame grant once; push once a day.

---

## P7. Friends first, room creation, links (D1–D4, D14)

1. Entry (M1 #m1): «اعمل أوضة» (one tap, last way, opens the lobby with share
   up front) and «العب» (strangers). Friends online now with «اعزم».
2. «العب»: join the fullest public lobby with a free seat; none → create a
   public room with the player as host and route the next «العب» players into
   it; public rooms auto-start 20 s after 4 are present (countdown visible),
   still filling to the cap during it.
3. Lobby as the host's room (M1 #m2): title «أوضة <name>» by default, host
   crown, the «طريقة اللعب» card, room look from the host's owned packs.
4. Links: `/r/<code>`. Android with the app → straight into the lobby.
   Android without the app → Play listing with the install referrer carrying
   the code (`lib/ui/economy/room_referral.dart`; check what exists), first
   launch goes to the name step then the lobby. iPhone/desktop → the web app on
   the room. No interstitial and no mic dialog before the seat; mic asked at the
   first talk; the pre-match ad for link joiners moves to the result.
5. Account: a name is enough to sit (anonymous auth exists; respect the
   anonymous sign-in limit, see memory notes in HANDOFF); Google offered later.

**Tests.** Join paths (code, link with app, referrer first launch, web), the
public-room routing, the 20-second auto-start, no ad/mic before the seat.

---

## P8. Offline extras (D22)

1. **دوري الشلة**: per saved group, monthly table (resets on the 1st, Cairo):
   wins, best Mafia (wins as Mafia), best Detective (correct finds),
   «المظلوم» (town voted out most). Stored on the device with the group.
   Sheet from the group (M1 #m6).
2. **كارت الختام**: a share image of the result (winner side, the night strip
   summary, the table's best player), shared with the system sheet. Never
   shows anything a living player could not see at the end (the match is over,
   so all roles may show).
3. **«ماتش تاني»**: one tap on the result: same names, same `RulesChoice`,
   fresh random roles.

---

## P9. Tablets and landscape

The reviewer plays on a Xiaomi Pad (Android 16, which ignores orientation
locks on large screens). Lobby, table, night, vote, result, setup and sheets
must lay out at 1280×800 and 800×1280 and in landscape phones, using M1 #m8.
Tests at those sizes; no overflow.

From D24: every UI phase already builds to the common brief's «Responsive» rules, so P9 is the sweep: remove `screenOrientation="portrait"` from `AndroidManifest.xml` (and the iOS/web equivalents), then check every screen of the app, old ones included, at the brief's sizes on the emulator and the web, fixing what breaks.

---

## P10. Release (Claude, owner's go)

Full `flutter analyze`, full suite, the SQL contracts on PGlite, the edge
suites, the online fuzz with the clock, live rollback runs of every new SQL
test, a device run on the emulator of: create → link join → 4-player match →
Sahra mode → new roles offline at 8. Flip `four_player_enabled`,
`new_roles_enabled` and the Sahra window only after the owner's go and once
Play publishes the build (force update follows Play, as before).
