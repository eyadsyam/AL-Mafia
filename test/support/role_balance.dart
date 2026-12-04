/// Single-process Doc 19 balance run. The checkpoint is outside the report so
/// an interrupted run can resume without rerunning completed cells.
/// Run from the repository root with `dart test/support/role_balance.dart`
/// or compile it with `dart compile exe` for the full run.
library;

import 'dart:io';
import 'dart:math';

import 'package:mafia_master/engine/balance_guard.dart';
import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/engine/models/match_settings.dart';
import 'package:mafia_master/engine/optional_roles.dart';
import 'package:mafia_master/engine/presets.dart';

import 'fuzz_driver.dart';

const scenarios = [
  (label: 'Jester', flags: MatchSettings(jesterEnabled: true)),
  (label: 'Godfather', flags: MatchSettings(godfatherEnabled: true)),
  (label: 'Guard', flags: MatchSettings(guardEnabled: true)),
  (label: 'Undertaker', flags: MatchSettings(undertakerEnabled: true)),
  (
    label: 'All four',
    flags: MatchSettings(
      jesterEnabled: true,
      godfatherEnabled: true,
      guardEnabled: true,
      undertakerEnabled: true,
    ),
  ),
];

typedef Cell = ({String scenario, int players, MatchPreset preset});
typedef Tally = ({int wins, int matches});
typedef Deck = ({Map<Role, int> roles, MatchSettings settings});

Map<Cell, Deck> eligibleDecks() {
  final eligible = <Cell, Deck>{};
  for (final (:label, :flags) in scenarios) {
    for (var players = 5; players <= 30; players++) {
      for (final preset in MatchPreset.values) {
        if (!preset.availableFor(players)) continue;
        final roles = replaceOptionalRoles(preset.roleCounts(players), flags);
        if (roles == null ||
            !BalanceGuard.evaluate(
              playerCount: players,
              roleCounts: roles,
            ).valid) {
          continue;
        }
        final settings = preset.settings.copyWith(
          jesterEnabled: flags.jesterEnabled,
          godfatherEnabled: flags.godfatherEnabled,
          guardEnabled: flags.guardEnabled,
          undertakerEnabled: flags.undertakerEnabled,
        );
        eligible[(scenario: label, players: players, preset: preset)] = (
          roles: roles,
          settings: settings,
        );
      }
    }
  }
  return eligible;
}

Map<Cell, Tally> readCheckpoint(File checkpoint, int runs) {
  final counts = <Cell, Tally>{};
  if (!checkpoint.existsSync()) return counts;
  for (final line in checkpoint.readAsLinesSync()) {
    final [scenario, players, preset, wins, ...tail] = line.split(',');
    final cell = (
      scenario: scenario,
      players: int.parse(players),
      preset: MatchPreset.values.byName(preset),
    );
    final matches = tail.isEmpty ? runs : int.parse(tail.single);
    final count = int.parse(wins);
    if (matches <= 0 ||
        matches > runs ||
        count < 0 ||
        count > matches ||
        matches < (counts[cell]?.matches ?? 0)) {
      throw FormatException('Invalid checkpoint row', line);
    }
    counts[cell] = (wins: count, matches: matches);
  }
  return counts;
}

void main(List<String> args) {
  final reportOnly = args.contains('--report-only');
  final requested = args.where((argument) => argument != '--report-only');
  final runs = requested.isEmpty ? 10000 : int.parse(requested.single);
  if (runs <= 0) throw ArgumentError.value(runs, 'matches per cell');
  final checkpoint = File('.dart_tool/p4_role_balance_$runs.csv');
  final eligible = eligibleDecks();
  final counts = readCheckpoint(checkpoint, runs);
  if (!eligible.keys.toSet().containsAll(counts.keys)) {
    throw StateError('Checkpoint does not match the eligible cells');
  }
  void publish() =>
      writeReport(eligible: eligible.keys.toSet(), counts: counts, runs: runs);
  publish();
  if (reportOnly) return;

  // Sample every eligible cell early and grow each sample with a disjoint
  // range of seeds. An interrupted session can still report broad coverage.
  final batches = [
    (limit: 250, largestTable: 30),
    // Finish the small tables first so potential minimums have the largest
    // sample while the rest of the full run is still in progress.
    (limit: runs, largestTable: 10),
    for (final limit in [1000, 2500, 5000, 7500, runs])
      (limit: limit, largestTable: 30),
  ];
  for (final (:limit, :largestTable) in batches) {
    if (limit > runs) continue;
    stdout.writeln(
      'Batch target: $limit matches per cell, tables through $largestTable',
    );
    var processed = 0;
    for (final MapEntry(key: cell, value: deck) in eligible.entries) {
      if (cell.players > largestTable) continue;
      final prior = counts[cell] ?? (wins: 0, matches: 0);
      if (prior.matches >= limit) continue;
      var wins = prior.wins;
      for (var seed = prior.matches; seed < limit; seed++) {
        final match = runFuzzedMatch(
          seed,
          fixedPlayers: cell.players,
          fixedCounts: deck.roles,
          fixedSettings: deck.settings,
          checkEveryMove: false,
          // Random votes can keep a legitimate match alive for many days.
          // Keep the 500-move ceiling in the invariant fuzz suite.
          moveLimit: kStallGuard * max(3, cell.players ~/ 5),
        );
        if (!match.ok) throw StateError('$cell, $match');
        if (match.finished!.outcome!.winner == Alignment.mafia) wins++;
      }
      counts[cell] = (wins: wins, matches: limit);
      checkpoint.writeAsStringSync(
        '${cell.scenario},${cell.players},${cell.preset.name},$wins,$limit\n',
        mode: FileMode.append,
        flush: true,
      );
      stdout.writeln(
        '${cell.scenario} ${cell.players} ${cell.preset.name} $wins/$limit',
      );
      if (++processed % 10 == 0) publish();
    }
    publish();
  }
}

void writeReport({
  required Set<Cell> eligible,
  required Map<Cell, Tally> counts,
  required int runs,
}) {
  final played = counts.values.fold(0, (sum, tally) => sum + tally.matches);
  final complete = counts.values.where((tally) => tally.matches == runs).length;
  int outside(double low, double high) => counts.values.where((tally) {
    final rate = tally.wins / tally.matches;
    return rate < low || rate > high;
  }).length;
  final out = StringBuffer('''
# Doc 19 role balance

$played matches across ${counts.length} of ${eligible.length} eligible cells. $complete cells reached the $runs-match target. Each measured cell uses consecutive seeds starting at 0 on the Dart engine with uniform random legal moves from the engine fuzz driver. The presets use their existing deck split and settings, with the selected roles replacing seats. The 5–15 rows are within the online seat cap. The run uses the Dart engine without online tool effects.

Cells show Mafia wins as a percentage, the 95% Wilson interval and the sample count. Minimums are provisional until the full run completes. † flags a rate outside 40–55%. ‡ flags a rate outside 35–60%. Eligibility is determined by the preset and Doc 19 deck rules.

Of the measured cells, ${outside(0.40, 0.55)} are outside 40–55% and ${outside(0.35, 0.60)} are outside 35–60%.

## Proposed minimums

Each preset column is the first eligible size inside 40–55%. The last column is the first size where all three presets are eligible and inside 35–60%.

| Scenario | Fast | Classic | Brutal | All presets 35–60% |
|---|---:|---:|---:|---:|
''');
  String firstWhere(bool Function(int) qualifies) {
    for (var size = 5; size <= 30; size++) {
      if (qualifies(size)) return '$size';
    }
    return 'None';
  }

  bool inside(Cell cell, double low, double high) {
    final tally = counts[cell];
    if (tally == null) return false;
    final rate = tally.wins / tally.matches;
    return rate >= low && rate <= high;
  }

  for (final (:label, flags: _) in scenarios) {
    final perPreset = [
      for (final preset in MatchPreset.values)
        firstWhere(
          (size) => inside(
            (scenario: label, players: size, preset: preset),
            0.40,
            0.55,
          ),
        ),
    ];
    final overall = firstWhere(
      (size) => MatchPreset.values.every(
        (preset) => inside(
          (scenario: label, players: size, preset: preset),
          0.35,
          0.60,
        ),
      ),
    );
    if (counts.length == eligible.length) {
      out.writeln('| $label | ${perPreset.join(' | ')} | $overall |');
    } else {
      out.writeln('| $label | Pending | Pending | Pending | Pending |');
    }
  }

  for (final (:label, flags: _) in scenarios) {
    out.writeln('''

## $label

| Players | Fast | Classic | Brutal |
|---:|---:|---:|---:|''');
    for (var size = 5; size <= 30; size++) {
      final row = [
        for (final preset in MatchPreset.values)
          cellText(
            (scenario: label, players: size, preset: preset),
            eligible,
            counts,
          ),
      ];
      out.writeln('| $size | ${row.join(' | ')} |');
    }
  }
  final file = File('build/review/role_balance.md');
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(out.toString());
}

String cellText(Cell cell, Set<Cell> eligible, Map<Cell, Tally> counts) {
  if (!eligible.contains(cell)) return 'n/a (deck)';
  final tally = counts[cell];
  if (tally == null) return 'pending';
  final (wins: wins, matches: runs) = tally;
  final rate = wins / runs;
  const z = 1.959963984540054;
  final scale = 1 + z * z / runs;
  final center = (rate + z * z / (2 * runs)) / scale;
  final half =
      z * sqrt(rate * (1 - rate) / runs + z * z / (4 * runs * runs)) / scale;
  String percent(double fraction) => '${(fraction * 100).toStringAsFixed(2)}%';
  final target = rate < 0.40 || rate > 0.55 ? ' †' : '';
  final outer = rate < 0.35 || rate > 0.60 ? ' ‡' : '';
  return '${percent(rate)} [${percent(center - half)}, ${percent(center + half)}], n=$runs$target$outer';
}
