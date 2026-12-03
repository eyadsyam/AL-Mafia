import 'models/enums.dart';

/// The fixed online deck. The order is part of the seeded deal shared with
/// the server.
const fourPlayerDeck = {Role.mafia: 1, Role.doctor: 1, Role.citizen: 2};

bool isFourPlayerDeck(Map<Role, int> counts) => Role.values.every(
  (role) => (counts[role] ?? 0) == (fourPlayerDeck[role] ?? 0),
);

List<Role> dealFourPlayerDeck(int seed) {
  final cards = [
    for (final entry in fourPlayerDeck.entries)
      for (var i = 0; i < entry.value; i++) entry.key,
  ];
  var state = seed.toUnsigned(32);
  for (var i = cards.length - 1; i > 0; i--) {
    state = (state ^ (state << 13)).toUnsigned(32);
    state ^= state >>> 17;
    state = (state ^ (state << 5)).toUnsigned(32);
    final j = state % (i + 1);
    final card = cards[i];
    cards[i] = cards[j];
    cards[j] = card;
  }
  return cards;
}
