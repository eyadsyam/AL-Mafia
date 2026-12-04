/// Doc 13 policy grid for Doc 19's replacement roles. Run from the repository
/// root with Dart, or compile to a native executable for the full sweep.
/// Pass `--jester-levers 2000` to reproduce the fixed-sample follow-up.
library;

import 'dart:io';
import 'dart:math';

import 'package:mafia_master/engine/balance_guard.dart';
import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/engine/models/match_settings.dart';
import 'package:mafia_master/engine/optional_roles.dart';
import 'package:mafia_master/engine/presets.dart';

import 'balance_driver.dart';
import 'fuzz_driver.dart' show kStallGuard;

const baseline = 'Baseline';
const scenarios = [
  (label: baseline, flags: MatchSettings()),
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

const jesterLeverScenarios = [
  (label: baseline, flags: MatchSettings()),
  (
    label: 'A. Strict majority',
    flags: MatchSettings(jesterEnabled: true, jesterRequiresMajority: true),
  ),
  (
    label: 'B. From Day 2',
    flags: MatchSettings(jesterEnabled: true, jesterWinFromDayTwo: true),
  ),
  (
    label: 'A+B. Strict majority from Day 2',
    flags: MatchSettings(
      jesterEnabled: true,
      jesterRequiresMajority: true,
      jesterWinFromDayTwo: true,
    ),
  ),
  (
    label: 'Guard + Undertaker + Godfather',
    flags: MatchSettings(
      guardEnabled: true,
      undertakerEnabled: true,
      godfatherEnabled: true,
    ),
  ),
];

typedef Cell = ({String scenario, int players, MatchPreset preset});
typedef Deck = ({Map<Role, int> roles, MatchSettings settings});
typedef Tally = ({int naiveWins, int traceWins, int perPolicy});

int matches(Tally tally) => 2 * tally.perPolicy;
int wins(Tally tally) => tally.naiveWins + tally.traceWins;
double winRate(Tally tally) => wins(tally) / matches(tally);
double delta(Tally treatment, Tally control) =>
    100 * (winRate(treatment) - winRate(control));

Cell baselineFor(Cell cell) =>
    (scenario: baseline, players: cell.players, preset: cell.preset);

bool exceedsDelta(Tally treatment, Tally control, int points) {
  final tn = matches(treatment);
  final cn = matches(control);
  return (wins(treatment) * cn - wins(control) * tn).abs() * 100 >
      points * tn * cn;
}

/// Preserve the position of the Mafia and Town groups in the seeded deal.
/// Replacing a seat therefore leaves the shuffled Mafia seat set unchanged.
Map<Role, int>? pairedDeck(Map<Role, int> base, MatchSettings flags) {
  final roles = replaceOptionalRoles(base, flags);
  if (roles == null) return null;
  return {
    for (final donor in base.keys) ...{
      if (roles[donor] case final count?) donor: count,
      for (final rule in OptionalRoleRule.values)
        if (rule.replaces == donor)
          if (roles[rule.role] case final count?) rule.role: count,
    },
  };
}

Map<Cell, Deck> eligibleDecks({
  List<({String label, MatchSettings flags})> grid = scenarios,
}) {
  final eligible = <Cell, Deck>{};
  for (final (:label, :flags) in grid) {
    for (var players = 5; players <= 30; players++) {
      for (final preset in MatchPreset.values) {
        if (!preset.availableFor(players)) continue;
        final roles = pairedDeck(preset.roleCounts(players), flags);
        if (roles == null ||
            !BalanceGuard.evaluate(
              playerCount: players,
              roleCounts: roles,
            ).valid) {
          continue;
        }
        final settings = preset.settings.copyWith(
          jesterEnabled: flags.jesterEnabled,
          jesterRequiresMajority: flags.jesterRequiresMajority,
          jesterWinFromDayTwo: flags.jesterWinFromDayTwo,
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

Map<Cell, Tally> readCheckpoint(File checkpoint, int perPolicy) {
  final counts = <Cell, Tally>{};
  if (!checkpoint.existsSync()) return counts;
  for (final line in checkpoint.readAsLinesSync()) {
    final [scenario, players, preset, naive, trace, samples] = line.split(',');
    final cell = (
      scenario: scenario,
      players: int.parse(players),
      preset: MatchPreset.values.byName(preset),
    );
    final tally = (
      naiveWins: int.parse(naive),
      traceWins: int.parse(trace),
      perPolicy: int.parse(samples),
    );
    final prior = counts[cell];
    if (tally.perPolicy < perPolicy ||
        [
          tally.naiveWins,
          tally.traceWins,
        ].any((n) => n < 0 || n > tally.perPolicy) ||
        (prior != null &&
            (tally.perPolicy <= prior.perPolicy ||
                tally.naiveWins < prior.naiveWins ||
                tally.traceWins < prior.traceWins))) {
      throw FormatException('Invalid checkpoint row', line);
    }
    counts[cell] = tally;
  }
  return counts;
}

void main(List<String> args) {
  final reportOnly = args.contains('--report-only');
  final refine = args.contains('--refine');
  final jesterLevers = args.contains('--jester-levers');
  if (jesterLevers && refine) {
    throw ArgumentError('The Jester lever grid uses fixed sample sizes.');
  }
  final requested = args.where(
    (argument) =>
        !['--report-only', '--refine', '--jester-levers'].contains(argument),
  );
  final runs = requested.isEmpty ? 2000 : int.parse(requested.single);
  if (runs < 2 || runs.isOdd) {
    throw ArgumentError.value(runs, 'even sample count');
  }
  final perPolicy = runs ~/ 2;
  final baselineCheckpoint = File('.dart_tool/p4_doc13_stratified_$runs.csv');
  final checkpoint = jesterLevers
      ? File('.dart_tool/p4_jester_levers_$runs.csv')
      : baselineCheckpoint;
  final grid = jesterLevers ? jesterLeverScenarios : scenarios;
  final eligible = eligibleDecks(grid: grid);
  final counts = readCheckpoint(checkpoint, perPolicy);
  if (jesterLevers) {
    for (final MapEntry(key: cell, value: tally) in readCheckpoint(
      baselineCheckpoint,
      perPolicy,
    ).entries) {
      if (cell.scenario == baseline && tally.perPolicy == perPolicy) {
        counts.putIfAbsent(cell, () => tally);
      }
    }
  }
  if (!eligible.keys.toSet().containsAll(counts.keys) ||
      counts.keys.any((cell) => !counts.containsKey(baselineFor(cell)))) {
    throw StateError('Checkpoint does not match the paired grid');
  }
  void publish() => writeReport(
    eligible.keys.toSet(),
    counts,
    runs,
    grid: grid,
    jesterLevers: jesterLevers,
  );
  publish();
  if (reportOnly) return;

  void measure(Cell cell, Deck deck, int sample, {Tally? prior}) {
    final policyWins = <int>[];
    for (final (index, town) in [TownPolicy.naive, TownPolicy.trace].indexed) {
      var mafiaWins = index == 0
          ? (prior?.naiveWins ?? 0)
          : (prior?.traceWins ?? 0);
      final firstSeed = (prior == null ? 0 : runs) + index * sample;
      for (var seed = firstSeed; seed < firstSeed + sample; seed++) {
        final match = simulateMatch(
          preset: cell.preset,
          players: cell.players,
          seed: seed,
          town: town,
          settings: deck.settings,
          roleCounts: deck.roles,
          // Large tables take proportionally more turns in every round.
          moveLimit: kStallGuard * max(1, (cell.players / 15).ceil()),
        );
        if (match.mafiaWon) mafiaWins++;
      }
      policyWins.add(mafiaWins);
    }
    final total = sample + (prior?.perPolicy ?? 0);
    counts[cell] = (
      naiveWins: policyWins[0],
      traceWins: policyWins[1],
      perPolicy: total,
    );
    final row =
        '${cell.scenario},${cell.players},${cell.preset.name},'
        '${policyWins.join(',')},$total';
    checkpoint.writeAsStringSync('$row\n', mode: FileMode.append, flush: true);
    stdout.writeln(row);
  }

  for (final MapEntry(key: cell, value: deck) in eligible.entries) {
    if (counts.containsKey(cell)) continue;
    measure(cell, deck, perPolicy);
    if (counts.length % 10 == 0) publish();
  }
  publish();
  if (!refine) return;

  var refined = 0;
  for (final MapEntry(key: cell, value: deck) in eligible.entries) {
    if (cell.scenario == baseline) continue;
    final tally = counts[cell]!;
    if (tally.perPolicy > perPolicy) continue;
    final control = counts[baselineFor(cell)]!;
    // The intervals [3,7] and [6,10] together cover the two-point windows.
    final difference = (wins(tally) - wins(control)).abs() * 100;
    if (difference < 3 * runs || difference > 10 * runs) continue;
    measure(cell, deck, 250, prior: tally);
    if (++refined % 10 == 0) publish();
  }
  publish();
}

/// Returns the start of the last uninterrupted run inside the allowed band.
/// The caller supplies a complete series in ascending table-size order.
int? proposedMinimum(Iterable<({int players, bool inBand})> series) {
  int? best;
  for (final (:players, :inBand) in series) {
    best = inBand ? best ?? players : null;
  }
  return best;
}

String percent(double fraction) => '${(fraction * 100).toStringAsFixed(2)}%';
String points(double value) =>
    '${value > 0 ? '+' : ''}${value.toStringAsFixed(2)}';

String cellText(Cell cell, Set<Cell> eligible, Map<Cell, Tally> counts) {
  if (!eligible.contains(cell)) return 'n/a (deck)';
  final tally = counts[cell];
  if (tally == null) return 'pending';
  final base = counts[baselineFor(cell)]!;
  final rate = winRate(tally);
  final n = matches(tally);
  const z = 1.959963984540054;
  final scale = 1 + z * z / n;
  final center = (rate + z * z / (2 * n)) / scale;
  final half = z * sqrt(rate * (1 - rate) / n + z * z / (4 * n * n)) / scale;
  final flag = cell.scenario == baseline
      ? (rate < 0.40 || rate > 0.55 ? ' ⚑' : '')
      : '${exceedsDelta(tally, base, 5) ? ' †' : ''}'
            '${exceedsDelta(tally, base, 8) ? ' ‡' : ''}';
  return '${percent(rate)} [${percent(center - half)}, '
      '${percent(center + half)}], n=$n, '
      'Δ ${points(delta(tally, base))} pp$flag';
}

void writeReport(
  Set<Cell> eligible,
  Map<Cell, Tally> counts,
  int runs, {
  List<({String label, MatchSettings flags})> grid = scenarios,
  bool jesterLevers = false,
}) {
  final played = counts.values.fold(0, (sum, tally) => sum + matches(tally));
  final bases = counts.entries.where((row) => row.key.scenario == baseline);
  final title = jesterLevers ? 'P4 Jester rule levers' : 'P4 role balance';
  final sampling = jesterLevers
      ? 'Each cell uses a fixed sample. Naive uses seeds 0 through ${runs ~/ 2 - 1} and Trace uses seeds ${runs ~/ 2} through ${runs - 1}. The controls use the same preset decks and seed policy as the preceding Doc 13 run (9a1b0883). A uses the weighted tally for the deciding ballot and the living-seat count before elimination. B uses the day number, including during a revote. A+B requires both.'
      : 'With refinement enabled, treatment cells within 2 pp of either Δ threshold in the initial grid receive 500 extra matches on disjoint seeds. The table gives the actual n, and every Δ uses the displayed baseline.';
  final out = StringBuffer('''
# $title with the Doc 13 harness

$played matches across ${counts.length} of ${eligible.length} eligible cells. The initial grid uses $runs matches per cell, split evenly between Naive and Trace. The two policies use disjoint seed ranges and share the harness's existing Mafia policy. Each policy reuses its seed range across initial cells so role decks pair with their own baseline. Deck order preserves the seeded Mafia seats in those pairs. The grid uses the Dart engine's preset rules for sizes 5–30, with the existing online seat cap at 15.

$sampling

Cells report Mafia win rate, 95% Wilson interval, sample size, and Δ from the matching baseline in percentage points. † means |Δ| > 5 pp, ‡ means |Δ| > 8 pp, and ⚑ means the baseline falls outside 40–55%. Estimates describe these simulated policies.

The Guard uses the Doctor's public ward heuristic. The Jester follows Mafia coordination through a legal suspicion at night and receives the existing Mafia suspicion bias. The Godfather uses the existing killer policy, and the Detective sees only the engine's answer. The Undertaker shares a read before voting. A known corpse's last public accusation then carries a weak signal for Town, positive for a Town corpse and negative for a Mafia corpse. That signal has the weight of one public accusation.

## Baseline band

| Preset | Cells | Lowest | Highest | Inside 40–55% | Naive range | Trace range |
|---|---:|---:|---:|---:|---:|---:|
''');
  for (final preset in MatchPreset.values) {
    final rows = [
      for (final row in bases)
        if (row.key.preset == preset) row.value,
    ];
    if (rows.isEmpty) continue;
    String range(double Function(Tally) rate) {
      final values = rows.map(rate);
      return '${percent(values.reduce(min))}–${percent(values.reduce(max))}';
    }

    final rates = rows.map(winRate);
    final inBand = rates.where((rate) => rate >= 0.40 && rate <= 0.55).length;
    out.writeln(
      '| ${preset.name} | ${rows.length} | '
      '${percent(rates.reduce(min))} | ${percent(rates.reduce(max))} | $inBand | '
      '${range((row) => row.naiveWins / row.perPolicy)} | '
      '${range((row) => row.traceWins / row.perPolicy)} |',
    );
  }

  out.writeln('''

## Proposed minimums and effect ranges

Each minimum starts a continuous run of eligible sizes through 30 with |Δ| ≤ 5 pp. Ranges and means are signed Mafia win-rate changes across eligible sizes. Positive means Mafia wins more often.

| Scenario | Preset | Minimum | Δ range | Mean Δ |
|---|---|---:|---:|---:|''');
  for (final (:label, flags: _) in grid.skip(1)) {
    for (final preset in MatchPreset.values) {
      final cells = eligible.where(
        (c) => c.scenario == label && c.preset == preset,
      );
      if (!cells.every(counts.containsKey)) {
        out.writeln('| $label | ${preset.name} | Pending | — | — |');
        continue;
      }
      final values = cells.map(
        (c) => delta(counts[c]!, counts[baselineFor(c)]!),
      );
      final minimum = proposedMinimum(
        cells.map(
          (c) => (
            players: c.players,
            inBand: !exceedsDelta(counts[c]!, counts[baselineFor(c)]!, 5),
          ),
        ),
      );
      final mean = values.reduce((a, b) => a + b) / cells.length;
      out.writeln(
        '| $label | ${preset.name} | ${minimum ?? 'None'} | '
        '${points(values.reduce(min))} to ${points(values.reduce(max))} pp | '
        '${points(mean)} pp |',
      );
    }
  }

  if (jesterLevers && counts.length == eligible.length) {
    out.writeln('''

## Across all eligible cells

| Scenario | Cells | Δ range | Mean Δ |
|---|---:|---:|---:|''');
    for (final (:label, flags: _) in grid.skip(1)) {
      final values = [
        for (final cell in eligible)
          if (cell.scenario == label)
            delta(counts[cell]!, counts[baselineFor(cell)]!),
      ];
      out.writeln(
        '| $label | ${values.length} | '
        '${points(values.reduce(min))} to ${points(values.reduce(max))} pp | '
        '${points(values.reduce((a, b) => a + b) / values.length)} pp |',
      );
    }
  }

  for (final (:label, flags: _) in grid) {
    out.writeln('''

## $label

| Players | Fast | Classic | Brutal |
|---:|---|---|---|''');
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
  final file = File(
    jesterLevers
        ? 'build/review/role_balance_jester_levers.md'
        : 'build/review/role_balance.md',
  );
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(out.toString());
}
