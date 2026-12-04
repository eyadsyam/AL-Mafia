# 19 — New roles: المهرج، العرّاب، الحارس، التُّربي

Status: draft rules for P4 of `docs/plans/BIG-UPDATE-2026-12-PLAN.md` (decisions D15–D20). The minimum table sizes in §2 are starting values. They become final once the P4a balance run is done (§9).

Each rule here holds offline (Dart engine) and online (edge functions). Any rule that exists on both sides gets a shared parity fixture. Where this file is silent, the existing rule book (`docs/specs/17-roles-and-tools.md`) applies unchanged.

## 1. The four roles at a glance

| Role | Code name | Team | How you get it | Seat it takes | Night move | Unique |
|---|---|---|---|---|---|---|
| المهرج | `jester` | Mafia | store (`role_jester`) | a Mafia seat | suspicion only (like a Citizen) | yes |
| العرّاب | `godfather` | Mafia | store (`role_godfather`) | a Mafia seat | the Mafia kill vote | yes |
| الحارس | `guard` | Town | free | a Citizen seat | `guard` one living player | yes |
| التُّربي | `undertaker` | Town | free | a Citizen seat | `undertake` one dead player | yes |

Setting switches: `jesterEnabled`, `godfatherEnabled`, `guardEnabled` and `undertakerEnabled`. They work like `silencerEnabled`, `elderEnabled` and `sniperEnabled`, so the count of each role must equal its switch. Online, all four go on the room-settings allow-list as booleans.

## 2. Deck rules

| Rule | Value |
|---|---|
| Minimum players (fixed by the §9 run, 2026-12-04) | الحارس 6, التُّربي 6, العرّاب 11; all three together 14. المهرج: held out of this update, see §9 (switch off, no server, UI or catalog work) |
| Mafia-team seats | `mafia` + `silencer` + `godfather` + `jester` |
| Special Mafia seats | `silencer`, `godfather` and `jester` each replace one plain Mafia seat |
| Killer present | at least one seat must be `mafia` or `godfather` |
| المهرج | needs at least 2 Mafia-team seats |
| العرّاب | needs at least 2 Mafia-team seats |
| السكّيت (existing) | needs at least 2 Mafia-team seats (unchanged) |
| Mafia-team below half | counts every Mafia-team seat, المهرج included |
| Town specials | الحارس and التُّربي each replace one Citizen seat. They stack with the Elder and the Sniper as long as enough Citizen seats are left |
| 4-player online deck (D6) | none of the four roles; its minimums rule them out |

The balance guard gets one blocking code per new rule:
- `jester_needs_two_mafia`
- `godfather_needs_two_mafia`
- `no_killer`
- `guard_min_players`
- `undertaker_min_players`
- `jester_min_players`
- `godfather_min_players`

`start_match` enforces the same codes.

## 3. Night order

The order from `17-roles-and-tools.md` §4, with the new steps marked **new**:

| Step | What happens |
|---|---|
| 1 | Mafia kill tally. Votes come from `mafia` and `godfather` (and the Silencer when it inherits). **New:** on a tie, if the Godfather voted for one of the tied seats, that seat wins. Otherwise the tie is drawn on the night seed as today |
| 2 | Doctor protect tally (unchanged) |
| 3 | Online: a locked ward cancels the kill (unchanged position) |
| 4 | **New: guard redirect.** If the kill's target is the Guard's ward this night and the Guard is alive at the start of the night, the kill's target becomes the Guard |
| 5 | Online: if the target after step 4 is a locked seat, the kill is cancelled (the lock applies to whoever the kill finally lands on) |
| 6 | Doctor: if the protected seat equals the final target, nobody dies (`savedSeat` = that seat) |
| 7 | Quiet night (offline, unchanged) |
| 8 | Sniper shots (unchanged; never redirected or protected) |
| 9 | Silence (unchanged) |
| 10 | Morning report, trace, win check (§7) |

The Detective's and the Undertaker's answers are not part of the resolution. Each is given at once, when the player acts.

## 4. Rules per role

### 4.1 المهرج (Jester)
- **Team.** Mafia. Every Mafia-team player sees him, labelled with his role, wherever the team is shown: at the deal, on the card check, and in `my_team` online. He sees the whole team the same way. (The Mafia always know each other; there is no setting for it.)
- **Night.** He cannot vote or choose the kill. His night is the Citizen's: one private suspicion (`suspect`) offline, and the rest screen online. His grid shows his teammates' kill votes in the reserved indicator slot, exactly as a Mafia player's grid does, so he knows the target.
- **Day.** He votes and talks like anyone.
- **Win (D16).** If the day vote eliminates him, by any number of votes (first round, revote, Elder weight or `double_vote` included), the match ends at that moment with **Mafia wins** and the reason `jester`. Nothing else ends the match this way.
- **Other ways out.** Killed by the Sniper, kicked, or struck for being away: he is simply dead. The Sniper survives the shot because the Jester is Mafia-team. The Mafia cannot target him because he is Mafia-team.
- **Read by others.** The Detective reads «المهرج». The Undertaker reads «المهرج». The Elder sees nothing new.
- **Timeout online.** Nothing is written, the same as for a Citizen.

### 4.2 العرّاب (Godfather)
- **Team.** Mafia. He is a killer: he votes the kill exactly like `mafia`, with the same grid, prompt, special tile and quiet-night bullet.
- **Leads (D17).** His vote breaks a Mafia tie (§3, step 1).
- **Mask (D17).** The first time a Detective check on him would show his role, the answer is «مواطن» and the mask is spent. Every later check answers «العرّاب».
  - Online tools that replace the answer (`unreachable`, `unclear`, `impersonate`) keep their priority. When a tool replaces the answer, the mask is **not** spent.
  - The Undertaker always reads the truth, «العرّاب».
  - The mask state is private. Offline it is derived from the event log. Online it is derived from stored investigate rows, or kept as a private flag. It never appears in public state or in any payload another seat receives.
- **Silencer inheritance (R3).** The Silencer inherits the kill only when no `mafia` **and** no `godfather` is alive.
- **Timeout online.** The same as Mafia: a seeded random living seat that is not Mafia-team.

### 4.3 الحارس (Guard)
- **Night.** Picks one other living player, any team; he cannot pick himself. A special tile «مش هحرس الليلة» means no ward tonight. There is no limit on repeating a ward.
- **Effect.** Redirect, as in §3 step 4.
  - If the Mafia target the Guard himself, he dies like anyone, unless the Doctor protects him.
  - If the Doctor protects the ward and the kill is redirected, the Guard still dies, because the Doctor protected the ward, not him.
  - If the Doctor protects the Guard, nobody dies.
- **Not intercepted.** The Sniper's shot, a silence, and any day elimination.
- **Morning.** The ordinary death text with the Guard's name. There is no "guarded" wording anywhere: no `someoneSavedBody`, and no T2 trace from a redirect. A redirect is not a save, so `savedSeat` is left unset.
- **Timeout online.** `skip`.

### 4.4 التُّربي (Undertaker)
- **Night.** Picks one player who was dead before this night began. The answer is that player's exact role, shown on the second screen in the same place and style as the Detective's answer. Online tools never alter it. The special tile «مش هكشف الليلة» means no read.
- **Nobody dead yet.** Every tile is dimmed. He picks the special tile, and the second screen is the same "decision locked" screen every role gets, with no answer.
- **Zero memory.** Doc 05 rule 10 applies: the answer is shown once and never again.
- **Timeout online.** `skip`.

## 5. Win check (both sides)

Living players only:
1. **Jester voted out by the day vote:** Mafia wins (reason `jester`). This is checked first, at the verdict or reveal of that vote.
2. **Killers alive = 0:** Town wins. Killers are living `mafia`, `godfather` and `silencer`; the Jester alone does not keep the match going. This avoids a match in which only a Jester is left and nobody can win.
3. **Mafia-team alive ≥ the others:** Mafia wins. This count includes the Jester.
4. Otherwise play on.

Online, `outcome` stays `mafia` / `town`. A new public field `outcomeReason` is `jester` or null. 1.7.0 clients ignore unknown fields; check that `room_codec` does.

## 6. What each seat sees (copy)

New ARB keys, Egyptian Arabic. The night prompts must pass `night_prompt_balance_test` (one ink length).

| Key | Arabic |
|---|---|
| `roleJester` | المهرج |
| `roleGodfather` | العرّاب |
| `roleGuard` | الحارس |
| `roleUndertaker` | التُّربي |
| `roleJesterDescription` | إنت مع المافيا وهما عارفينك. مبتقتلش، ولو البلد طلّعتك بالتصويت المافيا تكسب على طول. |
| `roleGodfatherDescription` | إنت كبير المافيا. بتقتل معاهم، ولو اتعادلوا كلمتك هي اللي تمشي. أول مرة المحقق يفحصك هيشوفك مواطن. |
| `roleGuardDescription` | كل ليلة بتحرس لاعب. لو المافيا جت تقتله، بتموت إنت بداله. |
| `roleUndertakerDescription` | كل ليلة بتختار واحد من اللي ماتوا وتعرف دوره الحقيقي. |
| `nightPromptGuard` | مين عايز تحرسه الليلة؟ |
| `nightPromptUndertaker` | مين عايز تكشفه الليلة؟ |
| `nightSpecialGuard` | مش هحرس الليلة |
| `nightSpecialUndertaker` | مش هكشف الليلة |
| `resultJesterVotedOut` | المهرج خرج بالتصويت، والمافيا كسبت |

The Jester uses the Citizen's prompt and tile. The Godfather uses the Mafia's.

## 7. Doc 05 proof

| Channel | Why it holds |
|---|---|
| Steps and taps (rules 1, 5) | All four roles follow long-press, tap, tap, long-press. The Guard's and the Undertaker's second screen is the existing result/locked screen |
| Timing (rule 2) | The same 8 s and 3 s minimums. The Undertaker's answer screen uses the Detective's timings |
| Layout (rule 6) | **When the Undertaker is in the deck** (a public setting), every role's night grid lists every other seat, living and dead, in seat order. Dead tiles are dimmed for everyone except the Undertaker; for him the living tiles are dimmed. Every phone shows the same tile count. Without the Undertaker the grid is unchanged. The Jester's grid is the Mafia grid's tree; the indicator slot exists for everyone |
| Light (rule 3) | The dimmed-tile share differs between the Undertaker and the others. The luminance test (T4) must cover a 30-player grid with 1 and 25 dead and stay within ±2%. If it fails, dim with a pattern that keeps the average brightness, not with opacity |
| Morning | A redirect reads as an ordinary death. A read by the Undertaker and the Godfather's mask leave no public trace. The Godfather's masked answer is the same string, style and timing as a Citizen's |
| Online | Answers come only in the actor's own response. Witness view (dead players) shows `guard` and `undertake` as seat-to-seat, like other actions, and never the answer |
| Result | The Jester reason is shown only on the result screen, after the match |

## 8. Tests the build must have

- **Engine unit tests:** one per bullet in §4 and §5. These include the Guard redirect with a Doctor on the ward, on the Guard and on neither; the Godfather tie-break; the mask spent once; a tool replacing the answer not spending the mask; the Silencer inheriting only when both killers are dead; the Jester voted out on a revote; and "only the Jester left → Town wins".
- **Parity fixtures** for §3 and §5, shared by Dart and TS.
- **Fuzz reaches:** `guard intercepted`, `undertaker read`, `jester voted out` and `godfather masked`.
- **Doc 05 widget and golden tests:** the night screen for each of the 11 roles, with and without the Undertaker in the deck, gives identical geometry, and T4 luminance stays within ±2%.

## 9. Balance run (P4a, Codex)

For each new role alone, then for all four together, at table sizes 5–30 (online up to 15) under the presets fast, classic and brutal, run 10,000 engine-fuzz matches per cell. Write the Mafia win rate per cell to `build/review/role_balance.md`.

The target is 40–55% with the role in, and never outside 35–60%. A role's minimum is the smallest table size where every preset stays inside 35–60%. Claude copies the final minimums into §2.

**Result (2026-12-04, Doc 13 harness, 876,500 matches, `build/review/role_balance.md`).** The run judged each role by its change Δ against the same deck without it, because the harness baseline itself spans 23–74%. A minimum is the smallest size from which every larger size stays within |Δ| ≤ 5 points.
- الحارس: 6 (brutal starts at 8). Mean Δ +0.5 to +1.5.
- التُّربي: 6 (brutal starts at 8). Mean Δ about −0.3.
- العرّاب: 11 fast, 10 classic, 9 brutal; one minimum of 11 for all presets. Mean Δ about +1.5.
- المهرج: no size qualifies. He raises the Mafia win rate by about 19 points on average and up to 37. He stays held until a rule lever brings him inside |Δ| ≤ 5; the levers under test are a strict majority of living seats to vote him out, and his win counting only from Day 2.
- All four together: +7 to +38 at every size, driven by the Jester.

**Jester levers (2026-12-04, `build/review/role_balance_jester_levers.md`).** Both are engine options, off by default. A (strict majority of living seats) changed nothing: mean Δ +19. B (win counts from Day 2) brought the mean to +8 but swings from −19 to +26, and A+B equals B. No lever passes, so the Jester is held out of this update. Guard + Undertaker + Godfather together stay within |Δ| ≤ 5 from 14 fast, 13 classic, 12 brutal; the deck rule uses 14.
