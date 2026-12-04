import 'models/enums.dart';
import 'models/match.dart';
import 'models/player.dart';

/// Tally of votes cast for each target.
class VoteTally {
  final Map<int, int> votes; // targetSeat -> vote count

  const VoteTally({required this.votes});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VoteTally &&
          runtimeType == other.runtimeType &&
          votes == other.votes;

  @override
  int get hashCode => votes.hashCode;

  @override
  String toString() => 'VoteTally($votes)';
}

/// Report of the morning after a night phase.
class MorningReport {
  final int? victimSeat; // null if nobody died
  final List<int> victimSeats;
  final Map<int, Role> victimRoles;
  final int? silencedSeat;
  final bool someoneSavedUnnamed; // true if mafia target was protected
  final bool allSurvived; // true if no one died

  /// The seat of the Elder who chose «اكشف نفسي الصبح» last night and is still
  /// alive this morning; null otherwise. Public: the table is told his name.
  final int? elderRevealedSeat;

  const MorningReport({
    this.victimSeat,
    this.victimSeats = const [],
    this.victimRoles = const {},
    this.silencedSeat,
    this.someoneSavedUnnamed = false,
    this.allSurvived = false,
    this.elderRevealedSeat,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MorningReport &&
          runtimeType == other.runtimeType &&
          victimSeat == other.victimSeat &&
          _sameSeats(victimSeats, other.victimSeats) &&
          victimRoles.length == other.victimRoles.length &&
          victimRoles.entries.every(
            (entry) => other.victimRoles[entry.key] == entry.value,
          ) &&
          silencedSeat == other.silencedSeat &&
          someoneSavedUnnamed == other.someoneSavedUnnamed &&
          allSurvived == other.allSurvived &&
          elderRevealedSeat == other.elderRevealedSeat;

  @override
  int get hashCode =>
      victimSeat.hashCode ^
      Object.hashAll(victimSeats) ^
      Object.hashAllUnordered(
        victimRoles.entries.map((entry) => Object.hash(entry.key, entry.value)),
      ) ^
      silencedSeat.hashCode ^
      someoneSavedUnnamed.hashCode ^
      allSurvived.hashCode ^
      elderRevealedSeat.hashCode;

  static bool _sameSeats(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  String toString() =>
      'MorningReport(victimSeats=$victimSeats, silencedSeat=$silencedSeat, '
      'someoneSavedUnnamed=$someoneSavedUnnamed, allSurvived=$allSurvived)';
}

/// Result of a day vote resolution.
class DayVoteResult {
  final int? eliminatedSeat; // null if no elimination
  final Map<int, int>?
  tally; // targetSeat -> vote count (only if tie or elimination)
  final bool tie; // true if vote was tied
  final List<int>? tiedSeats; // seats that were tied (only if tie)

  /// Role of the eliminated player. A day elimination is public by design — the
  /// reveal screen names the role of whoever the table voted out (FR-019). Null
  /// whenever nobody was eliminated.
  final Role? eliminatedRole;

  const DayVoteResult({
    this.eliminatedSeat,
    this.tally,
    this.tie = false,
    this.tiedSeats,
    this.eliminatedRole,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DayVoteResult &&
          runtimeType == other.runtimeType &&
          eliminatedSeat == other.eliminatedSeat &&
          tally == other.tally &&
          tie == other.tie &&
          tiedSeats == other.tiedSeats &&
          eliminatedRole == other.eliminatedRole;

  @override
  int get hashCode =>
      eliminatedSeat.hashCode ^
      tally.hashCode ^
      tie.hashCode ^
      tiedSeats.hashCode ^
      eliminatedRole.hashCode;

  @override
  String toString() =>
      'DayVoteResult(eliminatedSeat=$eliminatedSeat, tie=$tie, tiedSeats=$tiedSeats, '
      'eliminatedRole=$eliminatedRole)';
}

/// Private view given to an actor during their turn.
class ActorTurnView {
  final int actorSeat;
  final Role actorRole;
  final String questionText;
  final List<int> targets; // seats to draw, including disabled tiles
  final List<int> teammateVotes; // mafia votes this night (empty for non-mafia)
  final List<({String name, Role role})> teammates;

  /// Seats in [targets] that are drawn but may not be chosen: a Mafioso's
  /// fellow Mafia. Kept in [targets] so the grid has the same number of tiles
  /// for every role (doc 05 rule 6); empty for every other role.
  final List<int> blockedTargets;

  const ActorTurnView({
    required this.actorSeat,
    required this.actorRole,
    required this.questionText,
    required this.targets,
    required this.teammateVotes,
    this.blockedTargets = const [],
    this.teammates = const [],
  });

  static String questionFor(Role role) => switch (role) {
    Role.mafia || Role.godfather => "Who is tonight's target?",
    Role.silencer => 'Who stays silent tomorrow?',
    Role.doctor => 'Who do you protect tonight?',
    Role.detective => 'Whose identity do you investigate?',
    Role.guard => 'Who do you guard tonight?',
    Role.undertaker => 'Whose role do you uncover tonight?',
    Role.elder ||
    Role.sniper ||
    Role.citizen ||
    Role.jester => 'Who do you suspect is Mafia?',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ActorTurnView &&
          runtimeType == other.runtimeType &&
          actorSeat == other.actorSeat &&
          actorRole == other.actorRole &&
          questionText == other.questionText &&
          targets == other.targets &&
          teammateVotes == other.teammateVotes &&
          blockedTargets == other.blockedTargets &&
          teammates == other.teammates;

  @override
  int get hashCode =>
      actorSeat.hashCode ^
      actorRole.hashCode ^
      questionText.hashCode ^
      targets.hashCode ^
      teammateVotes.hashCode;

  @override
  String toString() =>
      'ActorTurnView(actorSeat=$actorSeat, actorRole=$actorRole, targets=${targets.length})';
}

/// Public view of the match state.
class PublicMatchView {
  final GamePhase phase;
  final int dayNumber;
  final List<PublicPlayer> players;
  final int? currentActorSeat;
  final MorningReport? morningReport;
  final VoteTally? lastTally;
  final MatchOutcome? outcome;

  String? get outcomeReason => outcome?.outcomeReason;

  const PublicMatchView({
    required this.phase,
    required this.dayNumber,
    required this.players,
    this.currentActorSeat,
    this.morningReport,
    this.lastTally,
    this.outcome,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PublicMatchView &&
          runtimeType == other.runtimeType &&
          phase == other.phase &&
          dayNumber == other.dayNumber &&
          players == other.players &&
          currentActorSeat == other.currentActorSeat &&
          morningReport == other.morningReport &&
          lastTally == other.lastTally &&
          outcome == other.outcome;

  @override
  int get hashCode =>
      phase.hashCode ^
      dayNumber.hashCode ^
      players.hashCode ^
      currentActorSeat.hashCode ^
      morningReport.hashCode ^
      lastTally.hashCode ^
      outcome.hashCode;

  @override
  String toString() =>
      'PublicMatchView(phase=$phase, dayNumber=$dayNumber, players=${players.length}, outcome=$outcome)';
}
