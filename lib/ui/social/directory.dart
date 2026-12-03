import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/app_build.dart' show kAppBuildNumber;
import '../../engine/models/player.dart' show PlayerGender;
import '../../transport/online_backend.dart';
import '../screens/online/online_session.dart';
import '../theme/design_tokens.dart' show ProfileTokens;

/// Find and invite anyone (`friends` edge function, 20260930000100_invites_push.sql).
///
/// Rows carry public identity only: handle, name, gender, level, a coarse
/// state, and the frame and plate the person equipped. No user id: an invite
/// to someone who is not a friend names their handle.

enum DirectoryPresence { away, online, lobby, playing }

/// Where I stand with a row's player (20261119002500_people_search.sql).
enum DirectoryRel { none, sent, received, friend }

DirectoryRel directoryRelOf(Object? wire, {bool friend = false}) =>
    switch (wire) {
      'friend' => DirectoryRel.friend,
      'sent' => DirectoryRel.sent,
      'received' => DirectoryRel.received,
      'none' => DirectoryRel.none,
      // An older server sends only `friend`.
      _ => friend ? DirectoryRel.friend : DirectoryRel.none,
    };

DirectoryPresence directoryPresenceOf(Object? wire) => switch (wire) {
  'online' => DirectoryPresence.online,
  'lobby' => DirectoryPresence.lobby,
  'playing' => DirectoryPresence.playing,
  _ => DirectoryPresence.away,
};

class DirectoryRow {
  final String handle;
  final String name;
  final String gender;
  final int level;
  final DirectoryPresence presence;
  final bool friend;

  /// Where I stand with him, and whether his privacy lets me ask now (an
  /// older server says neither: anybody may be asked, the server decides).
  final DirectoryRel rel;
  final bool canAdd;
  final String? frame;
  final String? plate;
  const DirectoryRow({
    required this.handle,
    required this.name,
    this.gender = 'unspecified',
    this.level = 1,
    this.presence = DirectoryPresence.away,
    this.friend = false,
    this.rel = DirectoryRel.none,
    this.canAdd = true,
    this.frame,
    this.plate,
  });

  static DirectoryRow? fromJson(Object? json) {
    if (json is! Map || json['handle'] is! String) return null;
    return DirectoryRow(
      handle: json['handle'] as String,
      name: (json['name'] as String?) ?? '?',
      gender: (json['gender'] as String?) ?? 'unspecified',
      level: (json['level'] as num?)?.toInt() ?? 1,
      presence: directoryPresenceOf(json['state']),
      friend: json['friend'] == true,
      rel: directoryRelOf(json['rel'], friend: json['friend'] == true),
      canAdd: json['canAdd'] != false,
      frame: json['frame'] is String ? json['frame'] as String : null,
      plate: json['plate'] is String ? json['plate'] as String : null,
    );
  }
}

class DirectoryPage {
  final List<DirectoryRow> rows;
  final bool more;
  const DirectoryPage(this.rows, {this.more = false});
  static const empty = DirectoryPage([]);

  static DirectoryPage fromJson(Map<String, dynamic> json) => DirectoryPage([
    for (final row in (json['rows'] is List ? json['rows'] as List : const []))
      ?DirectoryRow.fromJson(row),
  ], more: json['more'] == true);
}

/// Anybody's public profile, opened from search (by @handle). Every number
/// comes from finished online matches only.
class PublicProfile {
  final String handle;
  final String name;
  final String gender;
  final int level;
  final DirectoryPresence presence;
  final DirectoryRel rel;
  final bool canAdd;
  final int matches;
  final int wins;
  final int matchesTogether;
  final int wonTogether;

  /// `YYYY-MM` of his first day here, when the server says.
  final String? since;

  /// Only when a link already exists between us.
  final String? userId;
  final String? frame;
  final String? plate;
  const PublicProfile({
    required this.handle,
    required this.name,
    this.gender = 'unspecified',
    this.level = 1,
    this.presence = DirectoryPresence.away,
    this.rel = DirectoryRel.none,
    this.canAdd = true,
    this.matches = 0,
    this.wins = 0,
    this.matchesTogether = 0,
    this.wonTogether = 0,
    this.since,
    this.userId,
    this.frame,
    this.plate,
  });

  static PublicProfile? fromJson(Object? json) {
    if (json is! Map || json['handle'] is! String) return null;
    int n(String key) => (json[key] as num?)?.toInt() ?? 0;
    String? text(String key) => json[key] is String ? json[key] as String : null;
    return PublicProfile(
      handle: json['handle'] as String,
      name: text('name') ?? '?',
      gender: text('gender') ?? 'unspecified',
      level: (json['level'] as num?)?.toInt() ?? 1,
      presence: directoryPresenceOf(json['state']),
      rel: directoryRelOf(json['rel']),
      canAdd: json['canAdd'] != false,
      matches: n('matches'),
      wins: n('wins'),
      matchesTogether: n('matchesTogether'),
      wonTogether: n('wonTogether'),
      since: text('since'),
      userId: text('userId'),
      frame: text('frame'),
      plate: text('plate'),
    );
  }
}

/// «ناس قريبة» filter chips.
enum DiscoverFilter { near, online, played, level }

/// The caller's own entry: handle, the account's name and the two switches.
/// S6. `whoCanAdd` is everyone | tablemates | nobody.
class FriendPrivacy {
  final String whoCanAdd;
  final bool showOnline;

  /// My wins and new ranks show in my friends' news tab.
  final bool shareActivity;
  const FriendPrivacy({
    this.whoCanAdd = 'everyone',
    this.showOnline = true,
    this.shareActivity = true,
  });

  static FriendPrivacy fromJson(Map<String, dynamic> json) => FriendPrivacy(
    whoCanAdd: switch (json['whoCanAdd']) {
      'tablemates' => 'tablemates',
      'nobody' => 'nobody',
      _ => 'everyone',
    },
    showOnline: json['showOnline'] != false,
    shareActivity: json['shareActivity'] != false,
  );
}

class DirectoryMe {
  final String? handle;

  /// The name every device of this account shows (null: no entry yet).
  final String? name;

  /// `male` / `female`, or null when the server does not say.
  final PlayerGender? gender;
  final bool searchable;
  final bool strangerInvites;
  final DateTime? handleChangeAt;

  /// The player chose this username; it never changes again.
  final bool handleLocked;

  /// S6, carried by the friends status answer (absent from older servers).
  final FriendPrivacy privacy;
  const DirectoryMe({
    this.handle,
    this.name,
    this.gender,
    this.searchable = true,
    this.strangerInvites = true,
    this.handleChangeAt,
    this.handleLocked = false,
    this.privacy = const FriendPrivacy(),
  });

  static DirectoryMe fromJson(Object? json) {
    if (json is! Map) return const DirectoryMe();
    final name = json['name'];
    return DirectoryMe(
      handle: json['handle'] is String ? json['handle'] as String : null,
      name: name is String && name.trim().isNotEmpty ? name.trim() : null,
      gender: switch (json['gender']) {
        'male' => PlayerGender.male,
        'female' => PlayerGender.female,
        _ => null,
      },
      searchable: json['searchable'] != false,
      strangerInvites: json['strangerInvites'] != false,
      handleChangeAt: json['handleChangeAt'] is String
          ? DateTime.tryParse(json['handleChangeAt'] as String)
          : null,
      handleLocked: json['handleLocked'] == true,
      privacy: FriendPrivacy.fromJson(Map<String, dynamic>.from(json)),
    );
  }
}

/// Why a handle change was refused.
enum HandleRefusal { taken, tooSoon, refused, invalid, locked, failed }

/// An invite waiting for this player.
class IncomingInvite {
  final String id;
  final String code;
  final String name;
  final String? handle;
  final String gender;
  final String? frame;
  final String? plate;
  const IncomingInvite({
    required this.id,
    required this.code,
    required this.name,
    this.handle,
    this.gender = 'unspecified',
    this.frame,
    this.plate,
  });

  static IncomingInvite? fromJson(Object? json) {
    if (json is! Map || json['id'] is! String || json['code'] is! String) {
      return null;
    }
    return IncomingInvite(
      id: json['id'] as String,
      code: json['code'] as String,
      name: (json['name'] as String?) ?? '?',
      handle: json['handle'] is String ? json['handle'] as String : null,
      gender: (json['gender'] as String?) ?? 'unspecified',
      frame: json['frame'] is String ? json['frame'] as String : null,
      plate: json['plate'] is String ? json['plate'] as String : null,
    );
  }
}

/// The calls. Overridden in tests; never called from a build method.
class DirectoryApi {
  final Ref _ref;
  DirectoryApi(this._ref);

  Future<Map<String, dynamic>> _call(Map<String, dynamic> body) async {
    final backend = await _ref.read(onlineBackendFactoryProvider)();
    await backend.ensureSession();
    return backend.call('friends', body);
  }

  Future<DirectoryPage> search(String query, {int page = 0}) async =>
      DirectoryPage.fromJson(
        await _call({'action': 'search', 'query': query, 'page': page}),
      );

  Future<DirectoryPage> discover(
    DiscoverFilter? filter, {
    int page = 0,
  }) async => DirectoryPage.fromJson(
    await _call({'action': 'discover', 'filter': ?filter?.name, 'page': page}),
  );

  /// Anybody's public profile; null when the server will not show him (an
  /// unknown, hidden or blocked handle answer alike).
  Future<PublicProfile?> profile(String handle) async {
    try {
      return PublicProfile.fromJson(
        await _call({'action': 'profileByHandle', 'handle': handle}),
      );
    } on BackendException {
      return null;
    }
  }

  /// True when the invite was accepted by the server.
  Future<bool> inviteHandle(String handle, String roomId) async {
    try {
      await _call({'action': 'invite', 'handle': handle, 'roomId': roomId});
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<DirectoryMe> hello({
    required String name,
    required String gender,
    required String tz,
    required String locale,
  }) async => DirectoryMe.fromJson(
    await _call({
      'action': 'hello',
      'name': name,
      'gender': gender,
      'tz': tz,
      'locale': locale,
    }),
  );

  Future<DirectoryMe> me() async =>
      DirectoryMe.fromJson(await _call({'action': 'me'}));

  /// The new entry, or why not.
  Future<(DirectoryMe?, HandleRefusal?)> setHandle(String handle) async {
    try {
      return (
        DirectoryMe.fromJson(
          await _call({'action': 'setHandle', 'handle': handle}),
        ),
        null,
      );
    } on BackendException catch (e) {
      return (
        null,
        switch (e.message) {
          'HANDLE_TAKEN' => HandleRefusal.taken,
          'HANDLE_LOCKED' => HandleRefusal.locked,
          'RATE_LIMITED' => HandleRefusal.tooSoon,
          'NAME_NOT_ALLOWED' => HandleRefusal.refused,
          'invalid request' || 'BAD_REQUEST' => HandleRefusal.invalid,
          _ => HandleRefusal.failed,
        },
      );
    } catch (_) {
      return (null, HandleRefusal.failed);
    }
  }

  Future<DirectoryMe> prefs({bool? searchable, bool? strangerInvites}) async =>
      DirectoryMe.fromJson(
        await _call({
          'action': 'prefs',
          'searchable': ?searchable,
          'strangerInvites': ?strangerInvites,
        }),
      );

  /// S6: who may send me a friend request, and whether friends see me
  /// online. No argument reads the row as it is.
  Future<FriendPrivacy> privacy({
    String? whoCanAdd,
    bool? showOnline,
    bool? shareActivity,
  }) async => FriendPrivacy.fromJson(
        await _call({
          'action': 'privacy',
          'whoCanAdd': ?whoCanAdd,
          'showOnline': ?showOnline,
          'shareActivity': ?shareActivity,
        }),
      );

  Future<List<IncomingInvite>> inbox() async {
    final json = await _call({'action': 'inbox'});
    final rows = json['invites'];
    return [
      for (final row in (rows is List ? rows : const []))
        ?IncomingInvite.fromJson(row),
    ];
  }

  /// The room code to open, or null when the room already started or closed.
  Future<String?> respond(String inviteId, {required bool accept}) async {
    final json = await _call({
      'action': 'respondInvite',
      'inviteId': inviteId,
      'accept': accept,
    });
    return json['open'] == true && json['code'] is String
        ? json['code'] as String
        : null;
  }

  Future<void> registerPush(String token, String platform) =>
      _call({
        'action': 'registerPush',
        'token': token,
        'platform': platform,
        'build': kAppBuildNumber,
      });

  /// The settings switch: this device stops receiving notifications.
  Future<void> unregisterPush(String token) =>
      _call({'action': 'unregisterPush', 'token': token});

  /// «فكّرني لما ناس تتجمع»: turns the watch on or off; answers the new state.
  Future<bool> watchRooms(bool on) async =>
      (await _call({'action': 'watchRooms', 'on': on}))['on'] == true;

  /// Whether this player's watch is on.
  Future<bool> watchRoomsStatus() async =>
      (await _call({'action': 'watchRoomsStatus'}))['on'] == true;
}

final directoryApiProvider = Provider<DirectoryApi>(DirectoryApi.new);

/// Whether the server refuses [name] as this player's name, asked before the
/// profile is saved, so a name the server would turn away at the first room
/// is not kept as if it were fine. Asked only when this device already has a
/// session (it never starts one) and with a short wait: offline, slow, an
/// older server without the question, or any other answer saves as before,
/// and the server still checks every room. A read-only question: nothing is
/// published by asking it.
final nameRefusedProvider =
    Provider<Future<bool> Function(String name, PlayerGender gender)>(
      (ref) => (name, gender) async {
        if (!SupabaseConfig.isConfigured) return false;
        try {
          final backend = await ref.read(onlineBackendFactoryProvider)();
          if (backend.userId == null) return false;
          final answer = await backend
              .call('friends', {'action': 'nameCheck', 'name': name})
              .timeout(ProfileTokens.nameCheckWait);
          return answer['allowed'] == false;
        } catch (_) {
          return false;
        }
      },
    );
