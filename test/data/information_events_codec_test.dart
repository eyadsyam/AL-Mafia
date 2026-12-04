import 'package:flutter_test/flutter_test.dart';
import 'package:mafia_master/data/match_codec.dart';
import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/engine/models/information_enums.dart';
import 'package:mafia_master/engine/models/player.dart';
import 'package:mafia_master/engine/models/timeline_event.dart';

import '../support/scripted_match.dart';

/// The round-trip test in `repository_roundtrip_test.dart` only sees the
/// events a scripted match happens to produce. These are the Information
/// Engine's events, built directly with every optional field set and every
/// enum value used, so a field the codec forgets cannot hide behind a default.
void main() {
  final at = DateTime.utc(2026, 12, 2, 21, 30);
  const night = PhaseRef(phase: GamePhase.night, number: 2);
  const day = PhaseRef(phase: GamePhase.discussion, number: 2);

  List<TimelineEvent> informationEvents() => [
    for (final kind in NightActionKind.values) ...[
      NightActionSkipped(at: at, phaseRef: night, actorSeat: 3, kind: kind),
      NightActionSkipped(
        at: at,
        phaseRef: night,
        actorSeat: 4,
        kind: kind,
        revealElder: true,
      ),
    ],
    for (final type in TraceType.values) ...[
      TracePublished(at: at, phaseRef: day, type: type),
      TracePublished(
        at: at,
        phaseRef: day,
        type: type,
        subjectSeat: 1,
        targetSeat: 5,
        count: 2,
      ),
    ],
    OpeningAccusationCast(at: at, phaseRef: day, actorSeat: 2, targetSeat: 6),
    for (final type in ConfrontationType.values) ...[
      ConfrontationIssued(at: at, phaseRef: day, targetSeat: 7, type: type),
      ConfrontationIssued(
        at: at,
        phaseRef: day,
        targetSeat: 7,
        type: type,
        evidenceSeat: 1,
        evidenceSeat2: 8,
        evidenceDay: 1,
        count: 3,
      ),
    ],
    ConfrontationAnswered(at: at, phaseRef: day, targetSeat: 7, silent: true),
    ConfrontationAnswered(at: at, phaseRef: day, targetSeat: 7, silent: false),
    SpeakingRecorded(at: at, phaseRef: day, seat: 2, seconds: 41),
    WhisperSent(at: at, phaseRef: day, id: 'w-1', fromSeat: 2, toSeat: 6),
    WhisperDelivered(at: at, phaseRef: day, id: 'w-1'),
    WhisperVoided(at: at, phaseRef: day, id: 'w-2'),
    for (final kind in BulletKind.values)
      BulletSpent(at: at, phaseRef: night, actorSeat: 5, kind: kind),
  ];

  test('every Information Engine event round-trips field for field', () {
    final base = scriptedMatch(stopAfterNightActions: 1).match;
    final events = informationEvents();
    final match = base.copyWith(eventLog: [...base.eventLog, ...events]);

    final restored = MatchCodec.decode(MatchCodec.encode(match));
    final tail = restored.eventLog.sublist(base.eventLog.length);

    expect(tail, hasLength(events.length));
    for (var i = 0; i < events.length; i++) {
      expect(tail[i], equals(events[i]), reason: 'event $i: ${events[i]}');
    }
  });

  test('an omitted optional field decodes to its default, not a value', () {
    final base = scriptedMatch(stopAfterNightActions: 1).match;
    final match = base.copyWith(
      eventLog: [
        ...base.eventLog,
        NightActionSkipped(
          at: at,
          phaseRef: night,
          actorSeat: 3,
          kind: NightActionKind.values.first,
        ),
        TracePublished(at: at, phaseRef: day, type: TraceType.values.first),
      ],
    );

    final restored = MatchCodec.decode(MatchCodec.encode(match)).eventLog;
    final skip = restored[restored.length - 2] as NightActionSkipped;
    final trace = restored.last as TracePublished;

    expect(skip.revealElder, isFalse);
    expect(trace.subjectSeat, isNull);
    expect(trace.targetSeat, isNull);
    expect(trace.count, isNull);
  });
}
