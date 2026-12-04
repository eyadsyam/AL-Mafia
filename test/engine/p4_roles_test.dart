import 'dart:convert';
import 'dart:io';

import 'package:mafia_master/data/match_codec.dart';
import 'package:mafia_master/engine/balance_guard.dart';
import 'package:mafia_master/engine/bullets.dart';
import 'package:mafia_master/engine/clock.dart';
import 'package:mafia_master/engine/legal_moves.dart';
import 'package:mafia_master/engine/match_engine.dart';
import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/engine/models/information_enums.dart';
import 'package:mafia_master/engine/models/match.dart';
import 'package:mafia_master/engine/models/match_settings.dart';
import 'package:mafia_master/engine/models/player.dart';
import 'package:mafia_master/engine/models/timeline_event.dart';
import 'package:mafia_master/engine/resolver.dart';
import 'package:mafia_master/engine/optional_roles.dart';
import 'package:mafia_master/engine/presets.dart';
import 'package:mafia_master/engine/win_check.dart';
import 'package:test/test.dart';

import '../support/fuzz_driver.dart';

final now = Clocks.epoch;
const night = PhaseRef(phase: GamePhase.night, number: 1);

MatchEngine table(List<Role> roles, {Set<int> dead = const {}, int actor = 0}) {
  return MatchEngine(clock: Clocks.monotonic())
    ..match = Match(
      id: 1,
      createdAt: now,
      seed: 42,
      dayNumber: 1,
      phase: GamePhase.night,
      currentActorSeat: actor,
      eventLog: const [],
      settings: const MatchSettings(bulletsEnabled: false),
      players: [
        for (var seat = 0; seat < roles.length; seat++)
          Player(
            seat: seat,
            name: 'P$seat',
            role: roles[seat],
            status: dead.contains(seat)
                ? PlayerStatus.dead
                : PlayerStatus.alive,
            eliminatedOn: dead.contains(seat)
                ? const PhaseRef(phase: GamePhase.voting, number: 0)
                : null,
          ),
      ],
    );
}

void main() {
  final vectors =
      jsonDecode(
            File('supabase/tests/p4_roles_vectors.json').readAsStringSync(),
          )
          as Map;
  for (final vector in vectors['night'] as List) {
    test(vector['name'] as String, () {
      final roles = (vector['roles'] as List)
          .map((r) => Role.values.byName(r as String))
          .toList();
      final engine = table(roles);
      for (final move in vector['moves'] as List) {
        final [String action, int actor, int target] = move as List;
        engine.match = engine.match.copyWith(currentActorSeat: actor);
        engine.submitNightAction(
          seat: actor,
          kind: action == 'kill'
              ? NightActionKind.mafiaVote
              : NightActionKind.values.byName(action),
          targetSeat: target,
        );
      }
      final result = NightResolver.resolveNight(match: engine.match, now: now);
      expect(result.report.victimSeats, vector['deaths']);
      expect(result.savedSeat, vector['saved']);
    });
  }

  test(
    'private read vectors spend the mask once and leave the corpse truthful',
    () {
      for (final vector in vectors['reads'] as List) {
        final undertakes = vector['action'] == 'undertake';
        final engine = table([
          undertakes ? Role.undertaker : Role.detective,
          Role.godfather,
          Role.mafia,
          Role.citizen,
          Role.citizen,
          Role.citizen,
        ], dead: undertakes ? {1} : {});
        if (vector['spent'] == true) {
          engine.submitNightAction(
            seat: 0,
            kind: NightActionKind.investigate,
            targetSeat: 1,
          );
          engine.match = engine.match.copyWith(
            dayNumber: 2,
            currentActorSeat: 0,
          );
        }
        final toolsAnswer = vector['toolsAnswer'];
        final answer = engine.submitNightAction(
          seat: 0,
          kind: undertakes
              ? NightActionKind.undertake
              : NightActionKind.investigate,
          targetSeat: 1,
          replacementAnswer: toolsAnswer == 'unclear'
              ? const InvestigateResult(
                  targetSeat: 1,
                  revealedRole: Role.citizen,
                  obscured: 'unclear',
                )
              : null,
        );
        expect(answer?.obscured ?? answer?.revealedRole.name, vector['answer']);
      }
    },
  );

  test(
    'legacy seeded matches replay with identical moves and stored bytes',
    () {
      final fixture = File('test/engine/fixtures/p4_legacy_replays.json');
      final replays = {
        for (final seed in [6, 37, 120, 447, 455])
          '$seed': (() {
            final run = runFuzzedMatch(
              seed,
              boughtRoles: seed >= 120,
              recordTrail: true,
            );
            expect(run.ok, isTrue, reason: run.failure);
            return {
              'match': MatchCodec.encode(run.finished!),
              'moves': run.trail,
            };
          })(),
      };
      expect(jsonEncode(replays), fixture.readAsStringSync());
    },
  );

  test(
    'deck counts all Mafia and requires a killer and two Mafia for Jester',
    () {
      final issues = BalanceGuard.evaluate(
        playerCount: 7,
        roleCounts: {Role.jester: 1, Role.citizen: 6},
      ).issues.map((issue) => issue.code);
      expect(issues, containsAll(['no_killer', 'jester_needs_two_mafia']));
    },
  );

  test(
    'Undertaker grids keep the same seats, with opposite blocked targets',
    () {
      final engine = table(
        [
          Role.undertaker,
          Role.mafia,
          Role.citizen,
          Role.doctor,
          Role.detective,
          Role.citizen,
        ],
        dead: {2},
      );
      final view = engine.actorView(0);
      expect(view.targets, [1, 2, 3, 4, 5]);
      expect(view.blockedTargets, [1, 3, 4, 5]);
      final choices = legalMoves(engine.match).whereType<NightActionMove>();
      expect(choices.map((move) => move.targetSeat), [2]);
      expect(
        () => engine.submitNightAction(
          seat: 0,
          kind: NightActionKind.undertake,
          targetSeat: 1,
        ),
        throwsStateError,
      );
      expect(
        engine
            .submitNightAction(
              seat: 0,
              kind: NightActionKind.undertake,
              targetSeat: 2,
            )
            ?.revealedRole,
        Role.citizen,
      );
      expect(engine.actorView(1).targets, [0, 2, 3, 4, 5]);
      expect(engine.actorView(1).blockedTargets, contains(2));
      expect(() => engine.actorView(0), throwsStateError);
    },
  );

  test('Godfather wins a tied Mafia tally', () {
    final engine = table([
      Role.godfather,
      Role.mafia,
      Role.citizen,
      Role.citizen,
      Role.citizen,
      Role.citizen,
      Role.citizen,
      Role.citizen,
    ]);
    engine.submitNightAction(
      seat: 0,
      kind: NightActionKind.mafiaVote,
      targetSeat: 3,
    );
    engine.submitNightAction(
      seat: 1,
      kind: NightActionKind.mafiaVote,
      targetSeat: 2,
    );
    expect(
      NightResolver.resolveNight(
        match: engine.match,
        now: now,
      ).report.victimSeat,
      3,
    );
  });

  test('a Godfather vote outside the tie leaves the seeded draw unchanged', () {
    final engine = table([
      Role.godfather,
      for (var i = 0; i < 4; i++) Role.mafia,
      for (var i = 0; i < 6; i++) Role.citizen,
    ]);
    for (final (seat, target) in [9, 5, 6, 5, 6].indexed) {
      engine.submitNightAction(
        seat: seat,
        kind: NightActionKind.mafiaVote,
        targetSeat: target,
      );
    }
    final result = NightResolver.resolveNight(match: engine.match, now: now);
    final withoutGodfatherVote = engine.match.copyWith(
      eventLog: [
        for (final event in engine.match.eventLog)
          if (event is! MafiaVoteCast || event.actorSeat != 0) event,
      ],
    );
    expect(result.report.victimSeat, isIn([5, 6]));
    expect(
      result.report.victimSeat,
      NightResolver.resolveNight(
        match: withoutGodfatherVote,
        now: now,
      ).report.victimSeat,
    );
  });

  test('all roles get the same 29 grid seats on a 30-seat Undertaker deck', () {
    for (final dead in [1, 25]) {
      for (final role in Role.values) {
        final engine = table(
          [
            role,
            if (role != Role.undertaker) Role.undertaker,
            Role.mafia,
            for (var i = role == Role.undertaker ? 2 : 3; i < 30; i++)
              Role.citizen,
          ],
          dead: {for (var seat = 30 - dead; seat < 30; seat++) seat},
        );
        final view = engine.actorView(0);
        expect(view.targets, List.generate(29, (index) => index + 1));
        for (var seat = 30 - dead; seat < 30; seat++) {
          expect(view.blockedTargets.contains(seat), role != Role.undertaker);
        }
      }
    }
  });

  test('a Guard intercepts and the Doctor protects the final seat', () {
    final engine = table([
      Role.mafia,
      Role.guard,
      Role.doctor,
      Role.citizen,
      Role.citizen,
      Role.citizen,
    ]);
    engine.submitNightAction(
      seat: 0,
      kind: NightActionKind.mafiaVote,
      targetSeat: 3,
    );
    expect(
      () => engine.submitNightAction(
        seat: 1,
        kind: NightActionKind.guard,
        targetSeat: 1,
      ),
      throwsStateError,
    );
    engine.submitNightAction(
      seat: 1,
      kind: NightActionKind.guard,
      targetSeat: 3,
    );
    final beforeDoctor = engine.match;
    for (final (protected, victim, saved) in [
      (3, 1, null),
      (4, 1, null),
      (1, null, 1),
    ]) {
      engine.match = beforeDoctor;
      engine.submitNightAction(
        seat: 2,
        kind: NightActionKind.protect,
        targetSeat: protected,
      );
      final result = NightResolver.resolveNight(match: engine.match, now: now);
      expect(result.report.victimSeat, victim);
      expect(result.savedSeat, saved);
      expect(result.report.someoneSavedUnnamed, saved != null);
    }
  });

  test('the four switches replace seats and survive settings storage', () {
    final settings = const MatchSettings().copyWith(
      jesterEnabled: true,
      godfatherEnabled: true,
      guardEnabled: true,
      undertakerEnabled: true,
    );
    final base = MatchPreset.classic.roleCounts(14);
    final counts = replaceOptionalRoles(base, settings)!;
    expect(counts[Role.mafia], isNull);
    expect(mafiaTeamCount(counts), mafiaTeamCount(base));
    expect(counts[Role.citizen], base[Role.citizen]! - 2);
    expect(MatchSettings.fromJson(settings.toJson()), settings);
    expect(
      replaceOptionalRoles(MatchPreset.classic.roleCounts(6), settings),
      isNull,
    );

    final names = List.generate(14, (seat) => 'P$seat');
    final engine = MatchEngine(clock: Clocks.monotonic());
    expect(
      () => engine.start(
        names: names,
        roleCounts: counts,
        settings: const MatchSettings(),
        seed: 1,
      ),
      throwsArgumentError,
    );
    final dealt = engine.start(
      names: names,
      roleCounts: counts,
      settings: settings,
      seed: 1,
    );
    for (final rule in OptionalRoleRule.values) {
      expect(
        dealt.players.where((player) => player.role == rule.role),
        hasLength(1),
      );
    }
  });

  test('deck reports each role minimum, uniqueness and team parity', () {
    for (final rule in OptionalRoleRule.values) {
      final players = rule.minimumPlayers - 1;
      final issues = BalanceGuard.evaluate(
        playerCount: players,
        roleCounts: {rule.role: 2, Role.mafia: 1, Role.citizen: players - 3},
      ).issues.map((issue) => issue.code);
      expect(
        issues,
        containsAll(['${rule.name}_min_players', 'one_${rule.name}_only']),
      );
    }
    expect(
      newRoleDeckIssues(8, {Role.godfather: 1, Role.citizen: 7}),
      contains('godfather_needs_two_mafia'),
    );
    expect(
      BalanceGuard.evaluate(
        playerCount: 8,
        roleCounts: {
          Role.mafia: 1,
          Role.godfather: 1,
          Role.silencer: 1,
          Role.jester: 1,
          Role.citizen: 4,
        },
      ).issues.map((issue) => issue.code),
      contains('mafia_too_many'),
    );
  });

  test(
    'Godfather mask skips replacement answers, persists and is spent once',
    () {
      final engine = table([
        Role.detective,
        Role.godfather,
        Role.mafia,
        Role.elder,
        Role.citizen,
        Role.citizen,
        Role.citizen,
        Role.citizen,
      ]);
      void advance() {
        final restored = MatchCodec.decode(MatchCodec.encode(engine.match));
        expect(restored, engine.match);
        engine.match = restored.copyWith(
          dayNumber: restored.dayNumber + 1,
          currentActorSeat: 0,
        );
      }

      for (final tool in [
        const InvestigateResult(
          targetSeat: 1,
          revealedRole: Role.citizen,
          obscured: 'unreachable',
        ),
        const InvestigateResult(
          targetSeat: 1,
          revealedRole: Role.citizen,
          obscured: 'unclear',
        ),
        const InvestigateResult(targetSeat: 1, revealedRole: Role.doctor),
      ]) {
        expect(
          engine.submitNightAction(
            seat: 0,
            kind: NightActionKind.investigate,
            targetSeat: 1,
            replacementAnswer: tool,
          ),
          same(tool),
        );
        advance();
      }
      engine.match = engine.match.copyWith(currentActorSeat: 3);
      expect(
        engine.submitNightAction(
          seat: 3,
          kind: NightActionKind.suspect,
          targetSeat: 1,
        ),
        isNull,
      );
      engine.match = engine.match.copyWith(currentActorSeat: 0);
      expect(
        engine
            .submitNightAction(
              seat: 0,
              kind: NightActionKind.investigate,
              targetSeat: 1,
            )
            ?.revealedRole,
        Role.citizen,
      );
      advance();
      expect(
        engine
            .submitNightAction(
              seat: 0,
              kind: NightActionKind.investigate,
              targetSeat: 1,
            )
            ?.revealedRole,
        Role.godfather,
      );
    },
  );

  test('a Godfather can spend the shared quiet-night bullet', () {
    final engine = table([
      Role.godfather,
      Role.mafia,
      Role.citizen,
      Role.citizen,
      Role.citizen,
      Role.citizen,
      Role.citizen,
      Role.citizen,
    ]);
    engine.match = engine.match.copyWith(settings: const MatchSettings());
    engine.submitNightAction(
      seat: 0,
      kind: NightActionKind.mafiaVote,
      targetSeat: 2,
      useBullet: true,
    );
    expect(Bullets.canArm(engine.match, 1), isFalse);
    expect(
      NightResolver.resolveNight(
        match: engine.match,
        now: now,
      ).report.allSurvived,
      isTrue,
    );
  });

  test('Silencer inherits only after both primary killers are gone', () {
    for (final dead in [
      {2},
      {1},
      {1, 2},
    ]) {
      final engine = table([
        Role.silencer,
        Role.godfather,
        Role.mafia,
        Role.citizen,
        Role.citizen,
        Role.citizen,
        Role.citizen,
        Role.citizen,
      ], dead: dead);
      engine.submitNightAction(
        seat: 0,
        kind: NightActionKind.silence,
        targetSeat: 3,
      );
      if (dead.length == 2) {
        expect(engine.match.eventLog.whereType<MafiaVoteCast>(), hasLength(1));
      } else {
        expect(engine.match.eventLog.whereType<SilenceCast>(), hasLength(1));
      }
    }
  });

  test('locks apply before and after a Guard intercepts', () {
    final engine = table([
      Role.mafia,
      Role.guard,
      Role.citizen,
      Role.citizen,
      Role.citizen,
      Role.citizen,
    ]);
    engine.submitNightAction(
      seat: 0,
      kind: NightActionKind.mafiaVote,
      targetSeat: 2,
    );
    engine.submitNightAction(
      seat: 1,
      kind: NightActionKind.guard,
      targetSeat: 2,
    );
    for (final locked in [1, 2]) {
      final result = NightResolver.resolveNight(
        match: engine.match,
        now: now,
        lockedSeats: {locked},
      );
      expect(result.guardIntercepted, locked == 1);
      expect(result.savedSeat, isNull);
      expect(result.report.allSurvived, isTrue);
    }
  });

  test(
    'Guard choices repeat and the redirect stays out of the morning trace',
    () {
      final engine = table([
        Role.mafia,
        Role.guard,
        Role.citizen,
        Role.citizen,
        Role.citizen,
        Role.citizen,
      ]);
      engine.submitNightAction(
        seat: 0,
        kind: NightActionKind.mafiaVote,
        targetSeat: 2,
      );
      engine.submitNightAction(
        seat: 1,
        kind: NightActionKind.guard,
        targetSeat: 2,
      );
      engine.match = MatchCodec.decode(
        MatchCodec.encode(engine.match),
      ).copyWith(dayNumber: 2, currentActorSeat: 0);
      engine.submitNightAction(
        seat: 0,
        kind: NightActionKind.mafiaVote,
        targetSeat: 2,
      );
      expect(
        legalMoves(
          engine.match,
        ).whereType<NightActionMove>().map((move) => move.targetSeat),
        contains(2),
      );
      engine.submitNightAction(
        seat: 1,
        kind: NightActionKind.guard,
        targetSeat: 2,
      );
      while (engine.match.phase == GamePhase.night) {
        engine.skipNightAction(seat: engine.match.currentActorSeat!);
      }
      final morning = engine.resolveNight();
      expect(morning.victimSeats, [1]);
      expect(morning.someoneSavedUnnamed, isFalse);
      expect(engine.currentTrace?.type, isNot(TraceType.t2));
    },
  );

  test('Guard cannot intercept a direct target, silence or a Sniper shot', () {
    final engine = table([
      Role.mafia,
      Role.guard,
      Role.silencer,
      Role.sniper,
      Role.citizen,
      Role.citizen,
      Role.citizen,
    ]);
    engine.match = engine.match.copyWith(
      settings: const MatchSettings(sniperEnabled: true),
    );
    engine.submitNightAction(
      seat: 0,
      kind: NightActionKind.mafiaVote,
      targetSeat: 1,
    );
    engine.submitNightAction(
      seat: 1,
      kind: NightActionKind.guard,
      targetSeat: 4,
    );
    engine.submitNightAction(
      seat: 2,
      kind: NightActionKind.silence,
      targetSeat: 4,
    );
    final unshot = NightResolver.resolveNight(match: engine.match, now: now);
    expect(unshot.report.victimSeats, [1]);
    expect(unshot.report.silencedSeat, 4);
    expect(unshot.guardIntercepted, isFalse);
    engine.submitNightAction(
      seat: 3,
      kind: NightActionKind.suspect,
      targetSeat: 4,
      useBullet: true,
    );
    final shot = NightResolver.resolveNight(match: engine.match, now: now);
    expect(shot.report.victimSeats, [1, 3, 4]);
    expect(shot.guardIntercepted, isFalse);
  });

  test('Undertaker can only skip if nobody was dead before the night', () {
    final engine = table([
      Role.undertaker,
      Role.mafia,
      Role.citizen,
      Role.citizen,
      Role.citizen,
      Role.citizen,
    ]);
    expect(engine.actorView(0).blockedTargets, [1, 2, 3, 4, 5]);
    engine.removePlayer(2);
    expect(engine.actorView(0).blockedTargets, [1, 2, 3, 4, 5]);
    expect(legalMoves(engine.match), [isA<SkipNightActionMove>()]);
    expect(
      defaultMoveOnExpiry(engine.match, phaseIndex: 1),
      isA<SkipNightActionMove>(),
    );
  });

  test('a Sniper targeting the Guard still leaves the ward alive', () {
    final engine = table([
      Role.mafia,
      Role.guard,
      Role.sniper,
      Role.citizen,
      Role.citizen,
      Role.citizen,
      Role.citizen,
    ]);
    engine.match = engine.match.copyWith(
      settings: const MatchSettings(sniperEnabled: true),
    );
    engine.submitNightAction(
      seat: 0,
      kind: NightActionKind.mafiaVote,
      targetSeat: 3,
    );
    engine.submitNightAction(
      seat: 1,
      kind: NightActionKind.guard,
      targetSeat: 3,
    );
    engine.submitNightAction(
      seat: 2,
      kind: NightActionKind.suspect,
      targetSeat: 1,
      useBullet: true,
    );
    final resolution = NightResolver.resolveNight(
      match: engine.match,
      now: now,
    );
    expect(resolution.guardIntercepted, isTrue);
    expect(resolution.report.victimSeats, [1, 2]);
    expect(resolution.savedSeat, isNull);
  });

  test('Undertaker reads the unmasked role, regardless of tools', () {
    for (final role in [Role.jester, Role.godfather]) {
      final engine = table(
        [
          Role.undertaker,
          Role.mafia,
          role,
          Role.citizen,
          Role.citizen,
          Role.citizen,
        ],
        dead: {2},
      );
      final answer = engine.submitNightAction(
        seat: 0,
        kind: NightActionKind.undertake,
        targetSeat: 2,
        replacementAnswer: const InvestigateResult(
          targetSeat: 2,
          revealedRole: Role.citizen,
        ),
      );
      expect(answer?.revealedRole, role);
      final row = MatchCodec.encode(engine.match)['eventLog'] as List;
      expect(row.single, isNot(contains('revealedRole')));
      expect(row.single, isNot(contains('answerReplaced')));
    }
  });

  test('Jester sees labelled Mafia and kill votes, but only suspects', () {
    final engine = table([
      Role.mafia,
      Role.jester,
      Role.detective,
      Role.citizen,
      Role.citizen,
      Role.citizen,
      Role.citizen,
    ]);
    expect(engine.revealFor(0).teammates, [(name: 'P1', role: Role.jester)]);
    expect(
      () => engine.submitNightAction(
        seat: 0,
        kind: NightActionKind.mafiaVote,
        targetSeat: 1,
      ),
      throwsStateError,
    );
    engine.submitNightAction(
      seat: 0,
      kind: NightActionKind.mafiaVote,
      targetSeat: 3,
    );
    expect(engine.actorView(1).teammateVotes, [3]);
    expect(engine.actorView(1).teammates, [(name: 'P0', role: Role.mafia)]);
    expect(defaultMoveOnExpiry(engine.match, phaseIndex: 1), isNull);
    expect(
      legalMoves(
        engine.match,
      ).whereType<NightActionMove>().map((move) => move.kind).toSet(),
      {NightActionKind.suspect},
    );
    expect(
      () => engine.submitNightAction(
        seat: 1,
        kind: NightActionKind.mafiaVote,
        targetSeat: 3,
      ),
      throwsStateError,
    );
    engine.submitNightAction(
      seat: 1,
      kind: NightActionKind.suspect,
      targetSeat: 3,
    );
    expect(
      engine
          .submitNightAction(
            seat: 2,
            kind: NightActionKind.investigate,
            targetSeat: 1,
          )
          ?.revealedRole,
      Role.jester,
    );
  });

  test(
    'Sniper survives shooting a Jester, and removal earns no Jester win',
    () {
      final engine = table([
        Role.sniper,
        Role.jester,
        Role.mafia,
        Role.citizen,
        Role.citizen,
        Role.citizen,
        Role.citizen,
      ]);
      engine.match = engine.match.copyWith(
        settings: const MatchSettings(sniperEnabled: true),
      );
      final starting = engine.match;
      engine.submitNightAction(
        seat: 0,
        kind: NightActionKind.suspect,
        targetSeat: 1,
        useBullet: true,
      );
      while (engine.match.phase == GamePhase.night) {
        engine.skipNightAction(seat: engine.match.currentActorSeat!);
      }
      expect(engine.resolveNight().victimSeats, [1]);
      expect(engine.publicView().outcomeReason, isNull);
      expect(WinChecker.checkWin(engine.match), isNull);
      engine.match = starting;
      engine.removePlayer(1);
      expect(engine.publicView().outcomeReason, isNull);
      expect(WinChecker.checkWin(engine.match), isNull);
    },
  );

  test('Jester alone loses, but contributes to Mafia parity with a killer', () {
    final engine = table(
      [Role.jester, Role.godfather, Role.silencer, Role.citizen, Role.citizen],
      dead: {1, 2},
    );
    expect(WinChecker.outcomeFor(engine.match.players), Alignment.town);
    expect(WinChecker.outcomeFor([engine.match.players.first]), Alignment.town);
    final players = engine.match.players;
    for (final killer in [1, 2]) {
      expect(
        WinChecker.outcomeFor([
          ...players.take(killer),
          players[killer].copyWith(status: PlayerStatus.alive),
          ...players.skip(killer + 1),
        ]),
        Alignment.mafia,
      );
    }
  });

  test('the Jester verdict takes priority over a roster with zero killers', () {
    final engine = table(
      [Role.jester, Role.mafia, Role.citizen, Role.citizen, Role.citizen],
      dead: {0, 1},
    );
    const verdict = PhaseRef(phase: GamePhase.voting, number: 1);
    engine.match = engine.match.copyWith(
      phase: GamePhase.reveal,
      clearCurrentActorSeat: true,
      eventLog: [
        DayResolved(
          at: now,
          phaseRef: verdict,
          eliminatedSeat: 0,
          tally: const {0: 1},
        ),
      ],
    );
    expect(engine.winCheck(), Alignment.mafia);
    expect(engine.publicView().outcomeReason, 'jester');
  });

  test('Godfather expiry chooses a seeded living non-Mafia target', () {
    final engine = table(
      [
        Role.godfather,
        Role.jester,
        Role.silencer,
        Role.citizen,
        Role.citizen,
        Role.citizen,
        Role.citizen,
        Role.citizen,
      ],
      dead: {4},
    );
    final first = defaultMoveOnExpiry(engine.match, phaseIndex: 1);
    final second = defaultMoveOnExpiry(engine.match, phaseIndex: 1);
    expect(first.toString(), second.toString());
    expect(first, isA<NightActionMove>());
    final move = first! as NightActionMove;
    expect(move.kind, NightActionKind.mafiaVote);
    expect(move.useBullet, isFalse);
    expect(move.targetSeat, isIn([3, 5, 6, 7]));
  });

  test('a skipped or previously dead Guard leaves the kill untouched', () {
    for (final wasDead in [true, false]) {
      final engine = table(
        [
          Role.mafia,
          Role.guard,
          Role.citizen,
          Role.citizen,
          Role.citizen,
          Role.citizen,
        ],
        dead: {if (wasDead) 1},
      );
      engine.submitNightAction(
        seat: 0,
        kind: NightActionKind.mafiaVote,
        targetSeat: 2,
      );
      if (!wasDead) {
        expect(
          defaultMoveOnExpiry(engine.match, phaseIndex: 1),
          isA<SkipNightActionMove>(),
        );
        engine.skipNightAction(seat: 1);
      }
      final result = NightResolver.resolveNight(match: engine.match, now: now);
      expect(result.report.victimSeat, 2);
      expect(result.guardIntercepted, isFalse);
    }
  });

  test(
    'Jester verdict wins on revote, while a standing tie leaves him alive',
    () {
      for (final rule in DayTieRule.values) {
        final engine = votingTable(rule);
        vote(engine, [1, 2, 1, 2, null, null, null]);
        expect(engine.resolveDayVote().tie, isTrue);
        expect(engine.publicView().outcomeReason, isNull);
        if (rule == DayTieRule.noElimination) {
          expect(engine.match.players[1].status, PlayerStatus.alive);
        } else {
          vote(engine, [1, null, null, null, null, null, null]);
          expect(engine.resolveDayVote().eliminatedSeat, 1);
          expect(engine.match.phase, GamePhase.result);
          expect(engine.publicView().outcome?.winner, Alignment.mafia);
          expect(engine.publicView().outcomeReason, 'jester');
          expect(
            MatchCodec.decode(MatchCodec.encode(engine.match)),
            engine.match,
          );
        }
      }
    },
  );

  test('an Elder weight or a double vote can send the Jester out', () {
    for (final useElder in [true, false]) {
      final engine = votingTable(DayTieRule.noElimination);
      if (useElder) engine.revealElder(0);
      vote(engine, [1, 2, null, null, null, null, null]);
      final result = engine.resolveDayVote(doubledVoters: {if (!useElder) 0});
      expect(result.tally?[1], useElder ? 3 : 2);
      expect(engine.match.outcome?.outcomeReason, 'jester');
    }
  });

  group('Jester win options', () {
    test('the majority uses weighted votes on the deciding ballot', () {
      final engine = votingTable(DayTieRule.noElimination, dead: {6});
      engine.match = engine.match.copyWith(
        settings: engine.match.settings.copyWith(jesterRequiresMajority: true),
      );
      engine.revealElder(0);
      vote(engine, [1, null, 1, null, null, null]);
      final result = engine.resolveDayVote();
      expect(result.tally?[1], 4);
      expect(engine.match.outcome?.outcomeReason, 'jester');
    });

    test('the majority excludes votes from the first ballot of a revote', () {
      final engine = votingTable(DayTieRule.revote, dead: {6});
      engine.match = engine.match.copyWith(
        settings: engine.match.settings.copyWith(jesterRequiresMajority: true),
      );
      vote(engine, [1, 2, 1, 2, null, null]);
      expect(engine.resolveDayVote().tie, isTrue);
      vote(engine, [1, 2, 1, 1, null, null]);
      final result = engine.resolveDayVote();
      expect(result.tally?[1], 3);
      expect(result.eliminatedSeat, 1);
      expect(engine.winCheck(), isNull);
    });

    const cases = [
      (
        name: 'majority off at exactly half',
        strict: false,
        dayTwo: false,
        day: 1,
        support: 3,
        wins: true,
      ),
      (
        name: 'majority on at exactly half',
        strict: true,
        dayTwo: false,
        day: 1,
        support: 3,
        wins: false,
      ),
      (
        name: 'majority on above half',
        strict: true,
        dayTwo: false,
        day: 1,
        support: 4,
        wins: true,
      ),
      (
        name: 'Day 2 rule blocks Day 1',
        strict: false,
        dayTwo: true,
        day: 1,
        support: 4,
        wins: false,
      ),
      (
        name: 'Day 2 rule allows Day 2',
        strict: false,
        dayTwo: true,
        day: 2,
        support: 1,
        wins: true,
      ),
      (
        name: 'both rules block Day 1 with a majority',
        strict: true,
        dayTwo: true,
        day: 1,
        support: 4,
        wins: false,
      ),
      (
        name: 'both rules block exactly half on Day 2',
        strict: true,
        dayTwo: true,
        day: 2,
        support: 3,
        wins: false,
      ),
      (
        name: 'both rules allow a majority on Day 2',
        strict: true,
        dayTwo: true,
        day: 2,
        support: 4,
        wins: true,
      ),
    ];

    for (final (:name, :strict, :dayTwo, :day, :support, :wins) in cases) {
      test(name, () {
        final engine = votingTable(DayTieRule.noElimination, dead: {6});
        engine.match = engine.match.copyWith(
          dayNumber: day,
          settings: engine.match.settings.copyWith(
            jesterRequiresMajority: strict,
            jesterWinFromDayTwo: dayTwo,
          ),
        );
        // Six living seats, with the rest abstaining.
        const supporters = [0, 2, 3, 4, 5];
        vote(engine, [
          for (var seat = 0; seat < 6; seat++)
            supporters.take(support).contains(seat) ? 1 : null,
        ]);
        expect(engine.resolveDayVote().eliminatedSeat, 1);
        expect(engine.match.players[1].status, PlayerStatus.dead);
        expect(engine.match.phase, wins ? GamePhase.result : GamePhase.reveal);
        expect(engine.match.outcome?.outcomeReason, wins ? 'jester' : null);

        final restored = MatchCodec.decode(MatchCodec.encode(engine.match));
        expect(restored, engine.match);
        if (!wins) {
          engine.match = restored;
          engine.removePlayer(5);
          expect(engine.winCheck(), isNull);
          expect(engine.match.phase, GamePhase.preNightLobby);
        }
      });
    }
  });
}

MatchEngine votingTable(DayTieRule rule, {Set<int> dead = const {}}) {
  final engine = table([
    Role.elder,
    Role.jester,
    Role.mafia,
    Role.citizen,
    Role.citizen,
    Role.citizen,
    Role.citizen,
  ], dead: dead);
  engine.match = engine.match.copyWith(
    phase: GamePhase.voting,
    settings: MatchSettings(
      dayTieRule: rule,
      abstainAllowed: true,
      openVoting: false,
    ),
  );
  return engine;
}

void vote(MatchEngine engine, List<int?> targets) {
  for (final target in targets) {
    final seat = engine.match.currentActorSeat!;
    engine.submitVote(seat: seat, voterSeat: seat, targetSeat: target);
  }
}
