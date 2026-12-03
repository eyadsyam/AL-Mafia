import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/transport/game_snapshot.dart';
import 'package:mafia_master/transport/online_backend.dart';
import 'package:mafia_master/transport/room_codec.dart';
import 'package:test/test.dart';

void main() {
  test('server rows with new rules keys still produce a regular snapshot', () {
    GameSnapshot parse(Map<String, dynamic> newSettings) => snapshotFrom(
      state: RoomState.fromJson({
        'phase': 'morning',
        'phase_number': 2,
        'status': 'playing',
        'visibility': 'private',
        'server_now': '2026-12-03T11:00:00Z',
        'phase_ends_at': '2026-12-03T11:00:45Z',
        'settings': {'maxPlayers': 8, 'voice': false, ...newSettings},
        'public_data': {
          'futureKey': [1, 2, 3],
          'morning': {
            'victimSeat': 4,
            'victimSeats': [4],
            'victimRoles': {'4': 'detective', '1': 'mafia'},
            'futureMorningKey': {},
          },
        },
      }),
      players: const [],
      viewerSeat: 1,
      isHost: false,
      connection: ConnectionQuality.connected,
      skew: Duration.zero,
    );

    final legacy = parse({});
    final updated = parse({
      'preset': 'custom',
      'roleCounts': {'mafia': 1, 'citizen': 4},
      'futureSettingsKey': {'future': true},
    });
    expect(updated.settings, legacy.settings);
    expect(updated.room.maxPlayers, legacy.room.maxPlayers);
    expect(updated.room.voice, legacy.room.voice);
    expect(updated.room.visibility, legacy.room.visibility);
    expect(updated.phase, GamePhase.morning);
    expect(updated.phaseDeadline, legacy.phaseDeadline);
    expect(updated.morning?.victimSeat, 4);
    expect(updated.morning?.victimRoles, {4: Role.detective});
  });
}
