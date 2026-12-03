import 'package:wakelock_plus/wakelock_plus.dart';

/// The screen stays on while the player sits in an online room.
///
/// A phone that locks itself during a long discussion puts the app in the
/// background: the beat stops, and 90 s later the server takes the seat
/// (and, before 20261203000100, the whole room with a host's seat). Nobody
/// should lose a match for listening without touching the screen.
///
/// Never throws: a platform without the plugin (tests, an old browser) just
/// keeps its own screen timeout.
Future<void> keepScreenOn(bool on) async {
  try {
    await WakelockPlus.toggle(enable: on);
  } catch (_) {}
}
