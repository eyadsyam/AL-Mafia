import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mafia_master/ui/social/directory.dart';
import 'package:mafia_master/ui/social/friends.dart';

import 'package:mafia_master/ui/theme/design_tokens.dart';

import '../support/localized.dart';

final _sample = FriendsState.fromJson({
  'friends': [
    {
      'id': 'a',
      'name': 'ليلى',
      'gender': 'female',
      'presence': {'state': 'lobby', 'code': 'K7M2QP', 'players': 4},
    },
    {
      'id': 'b',
      'name': 'كريم',
      'presence': {'state': 'playing'},
    },
  ],
  'incoming': [
    {'id': 'c', 'name': 'سارة'},
  ],
  'outgoing': [
    {'id': 'd', 'name': 'عمر'},
  ],
  'recent': [
    {'id': 'd', 'name': 'عمر', 'matches': 3},
    {'id': 'e', 'name': 'نور', 'matches': 1},
  ],
  'invites': [
    {'roomId': 'r', 'code': 'ABCDEF', 'name': 'ليلى'},
  ],
});

class _Fixed extends FriendsController {
  @override
  Future<FriendsState?> build() async => _sample;
  @override
  Future<void> refresh() async {}
}

/// The same people, with two pings waiting.
class _Pinged extends _Fixed {
  @override
  Future<FriendsState?> build() async => FriendsState.fromJson({
    'friends': [
      {'id': 'a', 'name': 'ليلى'},
      {'id': 'b', 'name': 'كريم'},
    ],
    'pings': [
      {'from': 'a', 'name': 'ليلى', 'kind': 'lets_play'},
      {'from': 'b', 'name': 'كريم', 'kind': 'five_min'},
      {'from': 'x', 'name': '?', 'kind': 'free text'},
    ],
  });
}

/// Records removals.
class _Removing extends _Fixed {
  static final removed = <String>[];
  @override
  Future<void> remove(String id) async => removed.add(id);
}

/// Counts refreshes; the first read has no invite, later reads have one.
class _Counting extends FriendsController {
  static int refreshes = 0;
  @override
  Future<FriendsState?> build() async => FriendsState.fromJson(const {});
  @override
  Future<void> refresh() async {
    refreshes++;
    state = AsyncData(_sample);
  }
}

/// People search: what the server finds, and what was asked of it.
class _Directory extends DirectoryApi {
  _Directory(super.ref);
  static final queries = <String>[];

  @override
  Future<DirectoryPage> search(String query, {int page = 0}) async {
    queries.add(query);
    return DirectoryPage.fromJson({
      'rows': [
        {'handle': 'omar_k', 'name': 'عمر خالد', 'rel': 'none', 'canAdd': true,
         'state': 'online', 'level': 5},
        {'handle': 'ali_omar', 'name': 'علي عمر', 'rel': 'received'},
        {'handle': 'omar_x', 'name': 'عمرو', 'rel': 'none', 'canAdd': false},
      ],
      'more': false,
    });
  }
}

/// Records requests by handle.
class _Asking extends _Fixed {
  static final asked = <String>[];
  @override
  Future<HandleRequest> requestByHandle(String handle) async {
    asked.add(handle);
    return HandleRequest.sent;
  }
}

void main() {
  testWidgets('people search: anybody whose name holds what was typed, '
      'with the one button his relation allows', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    _Directory.queries.clear();
    _Asking.asked.clear();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          friendsProvider.overrideWith(_Asking.new),
          directoryApiProvider.overrideWith(_Directory.new),
        ],
        child: localizedApp(Scaffold(body: FriendsSheet(onJoin: (_) {}))),
      ),
    );
    await tester.pumpAndSettle();

    // One letter asks nothing; typing fast asks once, after the pause.
    await tester.enterText(find.byKey(FriendsSheetKeys.search), 'ع');
    await tester.pump(PeopleTokens.searchDebounce * 2);
    expect(_Directory.queries, isEmpty);
    await tester.enterText(find.byKey(FriendsSheetKeys.search), 'عم');
    await tester.pump(PeopleTokens.searchDebounce ~/ 2);
    await tester.enterText(find.byKey(FriendsSheetKeys.search), 'عمر');
    await tester.pump(PeopleTokens.searchDebounce);
    await tester.pumpAndSettle();
    expect(_Directory.queries, ['عمر']);

    expect(find.byKey(FriendsSheetKeys.people), findsOneWidget);
    expect(find.text('عمر خالد'), findsOneWidget);
    expect(find.text('@omar_k'), findsOneWidget);
    // A stranger who allows it: «أضف». One who asked me: «قبول». One whose
    // privacy refuses: no button at all.
    expect(find.byKey(FriendsSheetKeys.peopleAdd('omar_k')), findsOneWidget);
    expect(find.byKey(FriendsSheetKeys.peopleAdd('ali_omar')), findsOneWidget);
    expect(find.byKey(FriendsSheetKeys.peopleAdd('omar_x')), findsNothing);

    await tester.ensureVisible(find.byKey(FriendsSheetKeys.peopleAdd('omar_k')));
    await tester.tap(find.byKey(FriendsSheetKeys.peopleAdd('omar_k')));
    await tester.pumpAndSettle();
    expect(_Asking.asked, ['omar_k']);
    expect(find.byKey(FriendsSheetKeys.peopleAdd('omar_k')), findsNothing);
    expect(find.text('مستني رده'), findsWidgets);

    // Clearing the field clears the results.
    await tester.tap(find.byKey(FriendsSheetKeys.clear));
    await tester.pumpAndSettle();
    expect(find.byKey(FriendsSheetKeys.people), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'D5: invites arrive while the door is in front, not in the background',
    (tester) async {
      _Counting.refreshes = 0;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [friendsProvider.overrideWith(_Counting.new)],
          child: localizedApp(Scaffold(body: FriendsStrip(onJoin: (_) {}))),
        ),
      );
      await tester.pump();
      expect(find.byKey(FriendsStrip.inviteKey('ABCDEF')), findsNothing);
      await tester.pump(FriendsTokens.inviteRefresh);
      expect(_Counting.refreshes, 1);
      await tester.pump();
      expect(find.byKey(FriendsStrip.inviteKey('ABCDEF')), findsOneWidget);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump(FriendsTokens.inviteRefresh * 3);
      expect(
        _Counting.refreshes,
        1,
        reason: 'nothing is asked in the background',
      );

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      expect(_Counting.refreshes, 2, reason: 'asked at once on resume');
      await tester.pump(FriendsTokens.inviteRefresh);
      expect(_Counting.refreshes, 3);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(FriendsTokens.inviteRefresh * 2);
      expect(_Counting.refreshes, 3, reason: 'the timer leaves with the strip');
    },
  );

  test('the status answer parses presence, requests and invites', () {
    expect(_sample.friends, hasLength(2));
    expect(_sample.friends.first.presence.place, FriendPlace.lobby);
    expect(_sample.friends.first.presence.code, 'K7M2QP');
    expect(_sample.friends.last.presence.place, FriendPlace.playing);
    expect(_sample.inLobby, 1);
    expect(_sample.incoming.single.name, 'سارة');
    expect(_sample.invites.single.code, 'ABCDEF');
    expect(FriendsState.fromJson({'friends': 'junk'}).friends, isEmpty);
  });

  testWidgets('the sheet offers join, accept and add, and an invite joins', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    String? joined;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [friendsProvider.overrideWith(_Fixed.new)],
        child: localizedApp(
          Scaffold(body: FriendsSheet(onJoin: (code) => joined = code)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('ليلى عزمك على روم · ادخل'), findsOneWidget);
    expect(find.text('قبول'), findsOneWidget);
    expect(find.text('مستني رده'), findsOneWidget); // عمر: already asked
    expect(find.text('في ماتش دلوقتي'), findsOneWidget);
    expect(tester.takeException(), isNull);
    // The recent tablemates sit below «الشلة» now.
    final list = find
        .ancestor(
          of: find.text('في ماتش دلوقتي'),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(find.text('أضف'), 200, scrollable: list);
    expect(find.text('أضف'), findsOneWidget); // نور
    await tester.drag(list, const Offset(0, 2000));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ادخل').first);
    await tester.pumpAndSettle();
    expect(joined, 'ABCDEF');
  });

  testWidgets('a friend can be removed, after one more question', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    _Removing.removed.clear();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [friendsProvider.overrideWith(_Removing.new)],
        child: localizedApp(Scaffold(body: FriendsSheet(onJoin: (_) {}))),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(FriendsSheetKeys.remove('b')));
    await tester.tap(find.byKey(FriendsSheetKeys.remove('b')));
    await tester.pumpAndSettle();
    expect(find.text(arStrings.friendRemoveConfirm('كريم')), findsOneWidget);

    await tester.tap(find.byKey(FriendsSheetKeys.removeCancel));
    await tester.pumpAndSettle();
    expect(_Removing.removed, isEmpty);

    await tester.tap(find.byKey(FriendsSheetKeys.remove('b')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(FriendsSheetKeys.removeYes));
    await tester.pumpAndSettle();
    expect(_Removing.removed, ['b']);
  });

  testWidgets('from the lobby, friends are invited rather than joined', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [friendsProvider.overrideWith(_Fixed.new)],
        child: localizedApp(
          Scaffold(
            body: FriendsSheet(onJoin: (_) {}, inviteRoomId: 'room'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('اعزم'), findsNWidgets(2));
    expect(find.text('ليلى عزمك على روم · ادخل'), findsNothing);
  });

  testWidgets(
    'S3/S2: a «يلا نلعب؟» shows its three answers; @handle can be asked',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 780));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        ProviderScope(
          overrides: [friendsProvider.overrideWith(_Pinged.new)],
          child: localizedApp(Scaffold(body: FriendsSheet(onJoin: (_) {}))),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(arStrings.friendPingAsks('ليلى')), findsOneWidget);
      for (final kind in ['coming', 'five_min', 'not_now']) {
        expect(find.byKey(FriendsSheetKeys.answer('a', kind)), findsOneWidget);
      }
      expect(
        find.text(
          arStrings.friendPingReply('كريم', arStrings.friendPingFiveMin),
        ),
        findsOneWidget,
      );
      expect(find.byKey(FriendsSheetKeys.answer('b', 'coming')), findsNothing);

      await tester.enterText(find.byKey(FriendsSheetKeys.search), '@sara_m');
      await tester.pumpAndSettle();
      expect(find.byKey(FriendsSheetKeys.addHandle), findsOneWidget);
      expect(find.text('@sara_m'), findsWidgets);
      await tester.enterText(find.byKey(FriendsSheetKeys.search), 'sara');
      await tester.pumpAndSettle();
      expect(find.byKey(FriendsSheetKeys.addHandle), findsNothing);
      // The same rule as the username field (handlePattern): Arabic letters
      // and digits count, fewer than three characters do not.
      await tester.enterText(find.byKey(FriendsSheetKeys.search), '@ليلى_٢');
      await tester.pumpAndSettle();
      expect(find.byKey(FriendsSheetKeys.addHandle), findsOneWidget);
      await tester.enterText(find.byKey(FriendsSheetKeys.search), '@sa');
      await tester.pumpAndSettle();
      expect(find.byKey(FriendsSheetKeys.addHandle), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
