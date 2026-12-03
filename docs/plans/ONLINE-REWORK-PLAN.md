# Online rework: review, fixes, plan (2026-12-03)

Trigger: a 4★ Play review (Saudi Arabia, Xiaomi Pad 7, Android 16, 1.7.0 (23)):
«جيده بس تحلون مشكلة اللعب بالاونلاين واتمنى اضافة ادوار جديدة بالاوفلاين».
About 400 installs, no marketing yet. The owner lifted earlier constraints
(«فكك من القيود») and asked for a full review and rework.

## 1. What production says

| Signal | Number | Source |
|---|---|---|
| Online matches that reached a result since 2026-11-16 | 0 | rooms/room_state before archive, edge logs |
| Rooms opened in the week before 11-19 | ~100, 2 finished | AdMob + rooms |
| Quick-match queue, 14 days | 170 joins, 12 «جاهز» taps, 62 waited the full 2 h, 0 rooms made | match_queue metrics |
| 2026-11-28 17:21 | 6 players, vote at 17:25:30, every seat left within 3 s at 17:25:58 | edge logs (leave_room ×6) |
| 2026-11-28 17:35 | host phone quiet after the night opened, match stood still until archived | edge logs |

Root causes, in order of weight:

1. **The host was a single point of failure.** The host leaving closed the room
   for everybody (rule of 2026-10-30), and a quiet host stalled the match:
   `migrate_host` only answered who the host already was, and the host opens
   every phase.
2. **Not enough players at the same time for a 5-seat match with strangers.**
   The queue asked everybody to tap «جاهز» inside 60 s; most people were on the
   waiting sheet already and still missed it.
3. **The client gave up too easily**: no request timeout, a 5xx looked like a
   refusal, no resync when the app came back, the screen slept in the middle
   of a match (90 s later the seat was struck), voice kept minting tokens after
   leaving.
4. **Copy that promised what the app did not do** (quick match "opens a room",
   the queue sheet says "you can close the app" without notifications).

## 2. Done now

### Server (live 2026-12-03, helps 1.7.0 players without an update)

- `20261203000100_online_keeps_going.sql`
  - The host leaving hands the room to the next connected live seat, in the
    lobby and in a match. Nothing closes except «اقفل الأوضة» on purpose.
  - A match host silent 30 s is replaced by the 5-second presence clock, with
    no client needed.
  - A lobby seat waits 5 minutes (was 90 s): sharing the invite on WhatsApp no
    longer costs the seat.
  - `claim_host` works again (lowest connected seat).
  - Every online match is counted: `online_match` started / finished / closed /
    abandoned / host_handover in `product_metric_daily`.
- `20261203000200_queue_present.sql`
  - Whoever is looking at the waiting sheet is confirmed automatically when a
    round opens; a full round closes on the next tick (≤ 15 s), not after 60 s.
  - Only players who are not looking get the «جاهز» push; everyone seated gets
    «الأوضة كملت!» when the room is made.
- Tests: `online_keeps_going.sql` (new), `match_queue.sql` §11, updated
  `closed_room_actions`, `live_lobby_heir`, `no_seat_outlives_its_player`,
  `lobby_departures`, `unpublished_presence`, `host_continuity`; the online
  fuzz now makes "host left" a required case and checks the match goes on.

### Client (in code, rides with the next planned update)

- Every edge call times out after 15 s (`NetworkTokens.callTimeout`); 5xx and
  auth network errors become "unreachable" (retry and banner), not a refusal.
- Coming back to the app: presence `connected` + resync.
- The screen stays on during an online match (`wakelock_plus`).
- Deadline expiry errors no longer escape as uncaught exceptions.
- Voice: disposed with the transport; stops asking for tokens after a permanent
  refusal.
- Host exit sheet: «اخرج وسيبهم يكملوا» (default) or «اقفلها على الكل».
- `ROUND_CLOSED` has its own sentence; room-code field takes paste and
  lower case; quick-match hint and "the host closed the room" copy are true.
- Friends sorted by where they are; Arabic letters allowed in @handles.

## 3. Next phases

> Superseded 2026-12-03 by `docs/plans/BIG-UPDATE-2026-12-PLAN.md` (the owner's grilling decisions). Kept for history.

Each phase ends with its own tests and, where the server changes, a live
rollback run. App changes ride with the next planned update (no extra version).

### Phase A: the room keeps time on the server
Today a phone opens each phase (the host, or a guest after the deadline plus a
grace). Move phase expiry to the server: a cron-driven `advance_due_rooms()`
that applies the same resolution the edge functions do when a deadline passes
and nobody acted. Then no phone has to be awake for a match to move on.
Risk: the resolution logic lives in TypeScript edge functions; the job must
call the same code (edge function invoked by pg_net) rather than duplicate it.

### Phase B: smaller tables
A 4-player online option (2 rooms of 4 fill far more often than 1 of 5).
Engine: role deck for 4 (1 mafia, doctor, detective, citizen or similar),
balance checked with the engine fuzz (win rates near 45–55%). Queue forms at
4 when the wait passes N minutes. Doc 05 review before shipping.

### Phase C: friends first
- Entry screen leads with «العب مع صحابك» (create + share link) and shows
  friends online now; the stranger queue is second.
- Invite link opens straight into the lobby (no interstitial, no mic dialog
  before the seat; ask for the mic on the first voice use).
- «الشلة» one-tap invite already exists; push it on the entry screen.

### Phase D: honest waiting
- Queue sheet: live count, the honest expected wait from the last 7 days, and
  «تقدر تقفل التطبيق» only when notifications are granted.
- Lobby: "waiting for N more" with the share button as the main action.
- Removal reasons said once: kicked, struck for being away, room closed.

### Phase E: tablets and landscape
The reviewer plays on a Xiaomi Pad 7 (Android 16). Check the lobby, table,
sheets and night screens at tablet sizes and in landscape; Android 16 ignores
orientation locks on large screens, so the layouts must work both ways.

### Phase F: offline roles (from the same review)
New offline roles, designed with the same balance and Doc 05 checks as the
store roles. Candidates to brainstorm: a role that protects by silencing, a
second mafia power, a neutral with its own win. Owner picks before building.

### Phase G: watch it
`online_match` metrics daily: started vs finished. A finished/started ratio
under 60% after Phase A means another stall cause; the edge logs per room
show where.

## 4. Limits to state plainly

- With a few hundred installs, a 5-player match with strangers needs 5 people
  online in the same minute. No code makes that happen; friends rooms, a
  4-player option and marketing do.
- The client half and `wakelock_plus` need a device build, which waits for the
  owner's go.
