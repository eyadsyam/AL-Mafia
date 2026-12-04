import 'package:flutter_test/flutter_test.dart';
import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/transport/game_snapshot.dart';
import 'package:mafia_master/transport/online_backend.dart';
import 'package:mafia_master/transport/room_codec.dart';

void main() {
  test(
    'the new role and action codes round-trip through the wire vocabulary',
    () {
      for (final role in [
        Role.jester,
        Role.godfather,
        Role.guard,
        Role.undertaker,
      ]) {
        expect(roleFromServer(role.name), role);
      }
      expect(nightActionToServer(NightActionKind.guard), 'guard');
      expect(nightActionToServer(NightActionKind.undertake), 'undertake');
      expect(nightActionToServer(NightActionKind.mafiaVote), 'kill');
      expect(settingsFromJson({}).undertakerEnabled, isFalse);
      expect(
        settingsFromJson({'undertakerEnabled': true}).undertakerEnabled,
        isTrue,
      );
    },
  );

  test('only the published result carries the Jester reason', () {
    GameSnapshot decode(String phase, Map<String, dynamic> data) =>
        snapshotFrom(
          state: RoomState(
            phase: phase,
            phaseNumber: 1,
            status: 'playing',
            hostId: 'host',
            code: 'ABCDEF',
            serverNow: DateTime.utc(2026),
            publicData: data,
          ),
          players: const [],
          viewerSeat: null,
          isHost: false,
          connection: ConnectionQuality.connected,
          skew: Duration.zero,
        );
    final legacy = decode('result', {'outcome': 'mafia'});
    final jester = {'outcome': 'mafia', 'outcomeReason': 'jester'};
    expect(legacy.public.outcome?.winner, Alignment.mafia);
    expect(legacy.public.outcomeReason, isNull);
    expect(decode('verdict', jester).public.outcomeReason, isNull);
    expect(decode('result', jester).public.outcomeReason, 'jester');
  });

  test('last word decodes only with both public seats', () {
    expect(
      lastWordFromJson({
        'lastWord': {'seat': 1, 'target': 2},
      }),
      (seat: 1, target: 2),
    );
    expect(
      lastWordFromJson({
        'lastWord': {'seat': 1},
      }),
      isNull,
    );
    expect(lastWordFromJson({}), isNull);
  });

  test('morning decodes the unnamed save flag', () {
    expect(
      morningFromJson({'someoneSavedUnnamed': true})?.someoneSavedUnnamed,
      isTrue,
    );
    expect(
      morningFromJson({'someoneSavedUnnamed': false})?.someoneSavedUnnamed,
      isFalse,
    );
  });
}
