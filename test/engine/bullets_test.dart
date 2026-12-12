import 'package:mafia_master/engine/bullets.dart';
import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/engine/models/timeline_event.dart';
import 'package:mafia_master/engine/models/match.dart';
import 'package:mafia_master/engine/models/match_settings.dart';
import 'package:mafia_master/engine/models/player.dart';
import 'package:test/test.dart';

import '../support/information_match.dart';

/// Unit rules for «الطلقة الواحدة» (doc 13 §2), read straight off the log.
///
/// The acceptance suite plays whole nights; these build the log by hand so
/// each rule in `Bullets` is pinned on its own, including the ones a played
/// night rarely reaches: the second Mafioso, a dead holder, and a bullet
/// armed on a night other than tonight.
void main() {
  final at = DateTime.utc(2026, 1, 1);

  Match base({MatchSettings settings = const MatchSettings()}) =>
      informationMatch(settings: settings).match;

  List<int> seatsOf(Match m, Role role) => [
    for (final p in m.players)
      if (p.role == role) p.seat,
  ];

  BulletSpent spend(int seat, BulletKind kind, {int night = 1}) => BulletSpent(
    at: at,
    phaseRef: PhaseRef(phase: GamePhase.night, number: night),
    actorSeat: seat,
    kind: kind,
  );

  Match withLog(Match m, List<BulletSpent> events) =>
      m.copyWith(eventLog: [...m.eventLog, ...events]);

  group('enabled', () {
    test('the master switch removes the quiet night but not the others', () {
      const off = MatchSettings(bulletsEnabled: false, sniperEnabled: true);
      expect(Bullets.enabled(off, BulletKind.quietNight), isFalse);
      expect(Bullets.enabled(off, BulletKind.selfProtect), isTrue);
      expect(Bullets.enabled(off, BulletKind.sniperShot), isTrue);
    });

    test('the quiet night has its own switch under the master one', () {
      expect(
        Bullets.enabled(
          const MatchSettings(quietNightEnabled: false),
          BulletKind.quietNight,
        ),
        isFalse,
      );
    });

    test('the sniper shot follows the sniper role alone', () {
      expect(
        Bullets.enabled(const MatchSettings(), BulletKind.sniperShot),
        isFalse,
      );
    });
  });

  group('the quiet night is the team\'s', () {
    test('one Mafioso spending it spends it for every Mafioso', () {
      final m0 = base();
      final mafia = seatsOf(m0, Role.mafia);
      expect(mafia, hasLength(2));
      for (final seat in mafia) {
        expect(Bullets.canArm(m0, seat), isTrue);
      }

      final m1 = withLog(m0, [spend(mafia.first, BulletKind.quietNight)]);
      for (final seat in mafia) {
        expect(Bullets.isSpentFor(m1, seat), isTrue, reason: 'seat $seat');
        expect(Bullets.canArm(m1, seat), isFalse, reason: 'seat $seat');
      }
    });

    test('it leaves the Doctor\'s own bullet untouched', () {
      final m0 = base();
      final mafia = seatsOf(m0, Role.mafia).first;
      final doctor = seatsOf(m0, Role.doctor).single;
      final m1 = withLog(m0, [spend(mafia, BulletKind.quietNight)]);
      expect(Bullets.canArm(m1, doctor), isTrue);
    });
  });

  test('a dead holder cannot arm a bullet they never spent', () {
    final m0 = base();
    final doctor = seatsOf(m0, Role.doctor).single;
    final players = [
      for (final p in m0.players)
        p.seat == doctor ? p.copyWith(status: PlayerStatus.dead) : p,
    ];
    final m1 = m0.copyWith(players: players);
    expect(Bullets.isSpentFor(m1, doctor), isFalse);
    expect(Bullets.canArm(m1, doctor), isFalse);
  });

  test('a role with no bullet can never arm one', () {
    final m0 = base();
    for (final seat in [
      ...seatsOf(m0, Role.detective),
      ...seatsOf(m0, Role.citizen),
    ]) {
      expect(Bullets.canArm(m0, seat), isFalse, reason: 'seat $seat');
    }
  });

  group('which night', () {
    test('quietNightOn answers only for the night it was spent', () {
      final m0 = base();
      final mafia = seatsOf(m0, Role.mafia).first;
      final m1 = withLog(m0, [spend(mafia, BulletKind.quietNight, night: 2)]);
      expect(Bullets.quietNightOn(m1, 1), isFalse);
      expect(Bullets.quietNightOn(m1, 2), isTrue);
      expect(Bullets.quietNightOn(m1, 3), isFalse);
    });

    test('armedOn matches seat, kind and night together', () {
      final m0 = base();
      final doctor = seatsOf(m0, Role.doctor).single;
      final m1 = withLog(m0, [spend(doctor, BulletKind.selfProtect, night: 3)]);
      expect(Bullets.armedOn(m1, doctor, BulletKind.selfProtect, 3), isTrue);
      expect(Bullets.armedOn(m1, doctor, BulletKind.selfProtect, 2), isFalse);
      expect(Bullets.armedOn(m1, doctor, BulletKind.quietNight, 3), isFalse);
      expect(
        Bullets.armedOn(m1, doctor + 1, BulletKind.selfProtect, 3),
        isFalse,
      );
    });

    test('a self-protect is not a quiet night', () {
      final m0 = base();
      final doctor = seatsOf(m0, Role.doctor).single;
      final m1 = withLog(m0, [spend(doctor, BulletKind.selfProtect)]);
      expect(Bullets.quietNightOn(m1, 1), isFalse);
      expect(Bullets.isSpentByTeam(m1, BulletKind.quietNight), isFalse);
      expect(Bullets.isSpentByTeam(m1, BulletKind.selfProtect), isTrue);
    });
  });
}
