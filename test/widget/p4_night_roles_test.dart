import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mafia_master/engine/clock.dart';
import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/engine/models/match.dart';
import 'package:mafia_master/engine/models/match_settings.dart';
import 'package:mafia_master/engine/models/player.dart';
import 'package:mafia_master/ui/screens/match_controller.dart';
import 'package:mafia_master/ui/screens/night/morning_screen.dart';
import 'package:mafia_master/ui/screens/night/night_action_screen.dart';
import 'package:mafia_master/ui/widgets/night_grid.dart';
import 'package:mafia_master/ui/widgets/turn_shell.dart';

import '../support/artwork.dart';
import '../support/localized.dart';
import '../support/sweep_1_5_cases.dart' show loadSweepFonts;
import '../support/turn_shell_harness.dart';

const _viewports = [
  Size(360, 640),
  Size(390, 844),
  Size(412, 915),
  Size(640, 360),
  Size(915, 412),
  Size(800, 1280),
  Size(1280, 800),
  Size(1440, 900),
  Size(1920, 1080),
];

bool _fontsReady = false;

Future<MatchController> _open(
  WidgetTester tester,
  Role actor,
  int dead,
  Size size, {
  Role examinedRole = Role.citizen,
}) async {
  if (!_fontsReady) {
    await tester.runAsync(loadSweepFonts);
    _fontsReady = true;
  }
  final scope = ProviderContainer();
  addTearDown(scope.dispose);
  final controller = scope.read(matchControllerProvider.notifier);
  controller.adoptMatch(
    Match(
      id: 1,
      createdAt: Clocks.epoch,
      seed: 42,
      dayNumber: 2,
      phase: GamePhase.night,
      currentActorSeat: 0,
      eventLog: const [],
      settings: const MatchSettings(undertakerEnabled: true),
      players: [
        for (var seat = 0; seat < 30; seat++)
          Player(
            seat: seat,
            name: 'عبدالرحمنعبدالعزيز$seat',
            role: seat == 0
                ? actor
                : seat == 1
                ? examinedRole
                : seat == 29 && actor != Role.undertaker
                ? Role.undertaker
                : seat == 28
                ? Role.mafia
                : Role.citizen,
            status: seat > 0 && seat <= dead
                ? PlayerStatus.dead
                : PlayerStatus.alive,
            eliminatedOn: seat > 0 && seat <= dead
                ? const PhaseRef(phase: GamePhase.voting, number: 1)
                : null,
          ),
      ],
    ),
  );
  await controller.openActorTurn();
  await tester.binding.setSurfaceSize(size);
  await tester.pumpWidget(
    RepaintBoundary(
      key: TurnShellHarness.boundaryKey,
      child: UncontrolledProviderScope(
        container: scope,
        child: localizedApp(
          Scaffold(
            body: NightActionScreen(key: ValueKey(actor), onNightComplete: () {}),
          ),
        ),
      ),
    ),
  );
  await loadArtwork(tester);
  await TurnShellHarness.completeHold(tester);
  return controller;
}

double _luminance(List<int> rgba) {
  var total = 0.0;
  for (var i = 0; i < rgba.length; i += 4) {
    total += .2126 * rgba[i] + .7152 * rgba[i + 1] + .0722 * rgba[i + 2];
  }
  return total / (rgba.length ~/ 4);
}

Future<void> _saveReviewFrame(WidgetTester tester, Size size) async {
  if (Platform.environment['P4_CAPTURE_VIEWPORTS'] != 'true') return;
  final boundary = tester.renderObject<RenderRepaintBoundary>(
    find.byKey(TurnShellHarness.boundaryKey),
  );
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 420 / size.longestSide);
    try {
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      final directory = Directory('build/review/p4_night');
      await directory.create(recursive: true);
      await File(
        '${directory.path}/${size.width.round()}x${size.height.round()}.png',
      ).writeAsBytes(bytes!.buffer.asUint8List());
    } finally {
      image.dispose();
    }
  });
}

void main() {
  for (final size in _viewports) {
    testWidgets('Undertaker target geometry at $size', (tester) async {
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await _open(tester, Role.guard, 1, size);
      final tiles = find.byType(NightGridTile);
      List<Rect> rects() => [
        for (final tile in tiles.evaluate())
          tester.getRect(find.byWidget(tile.widget)),
      ];
      final guardRects = rects();
      expect(guardRects, hasLength(30));
      expect(
        guardRects.every((r) => r.width >= 47.99 && r.height >= 47.99),
        isTrue,
        reason: 'tile size is ${guardRects.first.size}',
      );
      expect(
        tester.widget<NightGridTile>(find.byKey(NightGrid.tile(1))).onTap,
        isNull,
      );
      await _open(tester, Role.undertaker, 1, size);
      expect(rects(), guardRects);
      expect(
        tester.widget<NightGridTile>(find.byKey(NightGrid.tile(1))).onTap,
        isNotNull,
      );
      expect(
        tester.widget<NightGridTile>(find.byKey(NightGrid.tile(2))).onTap,
        isNull,
      );
      expect(tester.takeException(), isNull);
      await _saveReviewFrame(tester, size);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets(
    'Undertaker uses the standard action, answer and terminal gates',
    (tester) async {
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final controller = await _open(
        tester,
        Role.undertaker,
        1,
        const Size(390, 844),
      );
      final action = find.byKey(TurnShell.actionButton);
      bool enabled() => tester.widget<FilledButton>(action).onPressed != null;
      await tester.tap(find.byKey(NightGrid.tile(1)));
      await tester.pump(const Duration(milliseconds: 7999));
      expect(enabled(), isFalse);
      await tester.pump(const Duration(milliseconds: 1));
      expect(enabled(), isTrue);
      await tester.pump(const Duration(seconds: 5));
      await tester.tap(action);
      await tester.pump();
      expect(find.text(arStrings.roleCitizen), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 2999));
      expect(enabled(), isFalse);
      await tester.pump(const Duration(milliseconds: 1));
      expect(enabled(), isTrue);
      await tester.tap(action);
      await tester.pump(const Duration(milliseconds: 999));
      expect(find.text(arStrings.roleCitizen), findsNothing);
      expect(controller.state?.actorTurn?.actorSeat, 0);
      await tester.pump(const Duration(milliseconds: 1));
      expect(controller.state?.actorTurn?.actorSeat, isNot(0));
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  for (final dead in [1, 25]) {
    testWidgets('night luminance with $dead dead seats', (tester) async {
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final levels = <Role, double>{};
      for (final role in Role.values.where((r) => r != Role.jester)) {
        await _open(tester, role, dead, const Size(390, 844));
        levels[role] = _luminance(await TurnShellHarness.capture(tester));
      }
      final mean = levels.values.reduce((a, b) => a + b) / levels.length;
      for (final level in levels.entries) {
        expect(
          level.value,
          closeTo(mean, mean * .02),
          reason: levels.toString(),
        );
      }
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets(
    'a first Godfather check and a Citizen check render identically',
    (tester) async {
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final answers = <({Rect rect, TextStyle? style})>[];
      for (final role in [Role.citizen, Role.godfather]) {
        await tester.pumpWidget(const SizedBox.shrink());
        await _open(
          tester,
          Role.detective,
          0,
          const Size(390, 844),
          examinedRole: role,
        );
        await tester.tap(find.byKey(NightGrid.tile(1)));
        await tester.pump(const Duration(seconds: 8));
        await tester.tap(find.byKey(TurnShell.actionButton));
        await tester.pump();
        final answer = find.text(arStrings.roleCitizen);
        expect(answer, findsOneWidget);
        expect(find.text(arStrings.roleGodfather), findsNothing);
        answers.add((
          rect: tester.getRect(answer),
          style: tester.widget<Text>(answer).style,
        ));
      }
      expect(answers.first, answers.last);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets('morning uses ordinary death copy after a redirect and a read', (
    tester,
  ) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final controller = await _open(tester, Role.guard, 1, const Size(390, 844));
    await controller.submitNightAction(
      kind: NightActionKind.guard,
      targetSeat: 3,
    );
    final match = controller.engine.match;
    controller.adoptMatch(match.copyWith(currentActorSeat: 28));
    await controller.submitNightAction(
      kind: NightActionKind.mafiaVote,
      targetSeat: 3,
    );
    controller.adoptMatch(
      controller.engine.match.copyWith(currentActorSeat: 29),
    );
    await controller.submitNightAction(
      kind: NightActionKind.undertake,
      targetSeat: 1,
    );
    expect(controller.state?.investigateResult?.revealedRole, Role.citizen);
    controller.adoptMatch(
      controller.engine.match.copyWith(phase: GamePhase.nightResolving),
    );
    final report = controller.resolveNight();
    expect(report.victimSeat, 0);
    expect(report.someoneSavedUnnamed, isFalse);
    final name = match.players.first.name;
    await tester.pumpWidget(
      localizedApp(
        MorningScreen(
          dayNumber: 2,
          victimName: name,
          someoneSavedUnnamed: report.someoneSavedUnnamed,
          onContinue: () {},
        ),
      ),
    );
    await tester.pump();
    expect(find.text(arStrings.lostPlayerLastNight(name)), findsOneWidget);
    expect(find.text(arStrings.someoneSavedBody), findsNothing);
    expect(find.textContaining(arStrings.roleGuard), findsNothing);
    expect(find.textContaining(arStrings.roleUndertaker), findsNothing);
  });
}
