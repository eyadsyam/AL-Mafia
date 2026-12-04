import 'models/enums.dart';
import 'models/match.dart';
import 'models/player.dart';
import 'models/timeline_event.dart';

/// Determines whether the match is over, and who won.
///
/// Doc 19 checks a Jester verdict first. Without that verdict, the Town wins
/// when all killers are gone. The Mafia wins at parity with a living killer.
///
/// **Parity, not majority.** At equal numbers the mafia can force or block any
/// vote, so the match is already decided and playing on only spends the table's
/// evening. This is the standard competitive ruling.
///
/// **The doctor and the detective are irrelevant here.** They change who is
/// alive; they never change the condition. Nothing in this file may special-case
/// them, and [outcomeIsRoleBlind] is the test that says so.
///
/// # One source of truth
///
/// No caller may re-implement the parity check inline. `win_condition_test.dart`
/// greps for that.
class WinChecker {
  const WinChecker._();

  /// The winner, or null while the match is still live.
  static Alignment? checkWin(Match match) =>
      jesterVotedOut(match) ? Alignment.mafia : outcomeFor(match.players);

  static bool jesterVotedOut(Match match) {
    final settings = match.settings;
    if (settings.jesterWinFromDayTwo && match.dayNumber < 2) return false;
    if (!match.players.any(
      (p) => p.role == Role.jester && p.status == PlayerStatus.dead,
    )) {
      return false;
    }
    return match.eventLog.whereType<DayResolved>().any((vote) {
      if (vote.phaseRef.number != match.dayNumber ||
          match.players[vote.eliminatedSeat].role != Role.jester) {
        return false;
      }
      if (!settings.jesterRequiresMajority) return true;
      final living = vote.livingSeatsAtVote;
      return living != null &&
          2 * (vote.tally[vote.eliminatedSeat] ?? 0) > living;
    });
  }

  /// The winner for a roster without a Jester verdict.
  static Alignment? outcomeFor(List<Player> players) {
    final alive = players.where((p) => p.status == PlayerStatus.alive);
    final aliveCount = alive.length;
    final mafiaCount = alive
        .where((p) => p.role.alignment == Alignment.mafia)
        .length;
    final nonMafiaCount = aliveCount - mafiaCount;

    // Nobody left at all. Rare rather than impossible since the Sniper: one
    // night can take the Mafia's victim, the Sniper's target and, on a miss,
    // the Sniper. The balance guard keeps the Mafia below half, so this is a
    // guard rather than a rule.
    //
    // It returns the town rather than throwing, and rather than modelling a
    // draw. A crash on the result screen at the end of somebody's game night is
    // far worse than an odd outcome, and a genuine draw would mean widening
    // `Alignment` — which is a *player's* alignment, not a result — through the
    // codec, the result screen and analytics for a state that cannot happen.
    // If a future role can kill several players at once, model the draw
    // properly at that point; do not let it arrive by accident here.
    if (aliveCount == 0) return Alignment.town;

    if (!alive.any((p) => p.role.isPrimaryKiller || p.role == Role.silencer)) {
      return Alignment.town;
    }
    if (mafiaCount >= nonMafiaCount) return Alignment.mafia;
    return null;
  }

  /// Marker used by the test that asserts non-mafia roles cannot affect the
  /// result. Kept here so the claim sits next to the code that has to honour it.
  static const String outcomeIsRoleBlind =
      'every mafia-aligned role is counted; every town role is just a body';
}
