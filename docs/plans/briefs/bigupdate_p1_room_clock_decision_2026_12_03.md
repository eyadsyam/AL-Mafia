# P1: answers to the blocker (Claude, 2026-12-03)

Continue P1 from `docs/plans/briefs/bigupdate_p1_room_clock_2026_12_03.md`. The rules in `docs/plans/briefs/bigupdate_common_2026_12_03.md` still apply. Your blocker is answered below.

## 1. Finished rooms that still need `result`
Yes. The clock picks two kinds of room:
- `status = 'playing'`, with the deadline passed.
- `status = 'finished'`, where the phase is still `morning` or `verdict`, the outcome is already recorded, and the deadline has passed.

For the finished rooms, the clock opens `result` through the same code path a phone uses today (`open_phase` with `result`, or whatever the existing server path is). Keep every existing deadline and result guard as it is. Never open anything past `result`, and never touch a room that is already at `result`.

## 2. Grace
Use one fixed grace for every room: 6 s after `phase_ends_at`. That is `MafiaTiming.onlineDriveGrace` (4 s) plus 2 s.

Do not use the per-seat stagger; a silent 15-player room would wait 34 s each phase for nothing. Racing a phone is safe because the expected-phase/superseded guard decides, and a superseded answer is success.

Put the 6 s in one named constant in the function, and add a comment pointing to `onlineDriveGrace`.

## 3. Everything else
Unchanged. Update your PROGRESS entry from blocked to the real result. The done criteria in the P1 brief stand: the gate passes, and the report shows the `chaos:clock only` line.
