/// Renders the friends lists, people search and a player's profile for the
/// owner to look at. **Not a test** (no `_test` suffix, asserts only that
/// each screen renders without an exception).
///
///     flutter test test/screenshots/people_search_screenshots.dart
///
/// Writes to `build/people_search/`.
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mafia_master/ui/social/directory.dart';
import 'package:mafia_master/ui/social/friends.dart';
import 'package:mafia_master/ui/social/player_profile_sheet.dart';
import 'package:mafia_master/ui/theme/design_tokens.dart';

import '../support/artwork.dart';
import '../support/localized.dart';

final _state = FriendsState.fromJson({
  'friends': [
    {'id': 'a', 'name': 'نور', 'gender': 'female'},
    {
      'id': 'b',
      'name': 'سيف',
      'presence': {'state': 'lobby', 'code': 'K7M2QP', 'players': 4},
    },
    {
      'id': 'c',
      'name': 'هبة الله أحمد',
      'gender': 'female',
      'presence': {'state': 'playing'},
    },
  ],
  'incoming': [
    {'id': 'r1', 'name': 'عبد الرحمن محمد السيد الجمال'},
  ],
  'recent': [
    {'id': 'e', 'name': 'كريم', 'matches': 3},
    {'id': 'f', 'name': 'منى', 'gender': 'female', 'matches': 1},
    {'id': 'g', 'name': 'يوسف', 'matches': 2},
  ],
  'suggestions': [
    {'userId': 'h', 'name': 'سلمى', 'gender': 'female', 'mutualFriends': 2},
    {'userId': 'i', 'name': 'مازن', 'matchesTogether': 1},
  ],
  'groups': [
    {
      'id': '00000000-0000-0000-0000-000000000001',
      'name': 'شلة الخميس',
      'members': [
        {'id': 'a', 'name': 'نور'},
        {'id': 'b', 'name': 'سيف'},
      ],
    },
  ],
  'me': {'handle': 'karim', 'searchable': true, 'strangerInvites': true},
});

class _Friends extends FriendsController {
  @override
  Future<FriendsState?> build() async => _state;
  @override
  Future<void> refresh() async {}
}

class _Directory extends DirectoryApi {
  _Directory(super.ref);

  @override
  Future<DirectoryPage> search(String query, {int page = 0}) async =>
      DirectoryPage.fromJson({
        'rows': [
          {
            'handle': 'omar',
            'name': 'عمر',
            'level': 6,
            'state': 'online',
            'rel': 'none',
            'canAdd': true,
          },
          {
            'handle': 'omar_k',
            'name': 'عمر خالد',
            'level': 3,
            'state': 'lobby',
            'rel': 'received',
          },
          {
            'handle': 'ali_omar',
            'name': 'علي عمر',
            'gender': 'male',
            'level': 9,
            'rel': 'sent',
          },
          {
            'handle': 'mo_omari',
            'name': 'محمد العمري',
            'level': 2,
            'rel': 'none',
            'canAdd': false,
          },
        ],
        'more': true,
      });

  @override
  Future<PublicProfile?> profile(String handle) async =>
      PublicProfile.fromJson({
        'handle': handle,
        'name': 'عمر',
        'level': 6,
        'state': 'online',
        'rel': 'none',
        'canAdd': true,
        'matches': 18,
        'wins': 11,
        'matchesTogether': 2,
      });
}

Future<void> _fonts() async {
  const fonts = {
    'Roboto': 'assets/fonts/IBMPlexSansArabic-Regular.ttf',
    'IBM Plex Sans Arabic': 'assets/fonts/IBMPlexSansArabic-Regular.ttf',
    'Cairo': 'assets/fonts/Cairo-Variable.ttf',
    'Bebas Neue': 'assets/fonts/BebasNeue-Regular.ttf',
    'MaterialIcons': 'fonts/MaterialIcons-Regular.otf',
  };
  for (final entry in fonts.entries) {
    final loader = FontLoader(entry.key)..addFont(rootBundle.load(entry.value));
    await loader.load();
  }
}

void main() {
  final out = Directory('build/people_search')..createSync(recursive: true);

  Future<void> capture(WidgetTester tester, String name) async {
    for (var i = 0; i < 3; i++) {
      await tester.runAsync(() async {
        for (final element in find.byType(Image).evaluate()) {
          await precacheImage(
            (element.widget as Image).image,
            element,
          ).timeout(const Duration(seconds: 2), onTimeout: () {});
        }
        await Future<void>.delayed(const Duration(milliseconds: 200));
      });
      await tester.pump(const Duration(milliseconds: 400));
    }
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byKey(const ValueKey('shot')),
    );
    final image = boundary.toImageSync(pixelRatio: 1);
    await tester.runAsync(() async {
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File(
        '${out.path}/$name.png',
      ).writeAsBytesSync(bytes!.buffer.asUint8List());
    });
    image.dispose();
    expect(tester.takeException(), isNull, reason: '$name must render cleanly');
  }

  Future<void> open(WidgetTester tester, Size size) async {
    await tester.runAsync(_fonts);
    await loadArtwork(tester);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      RepaintBoundary(
        key: const ValueKey('shot'),
        child: ProviderScope(
          overrides: [
            friendsProvider.overrideWith(_Friends.new),
            directoryApiProvider.overrideWith(_Directory.new),
          ],
          child: localizedApp(Scaffold(body: FriendsSheet(onJoin: (_) {}))),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the whole list', (tester) async {
    await open(tester, const Size(390, 1500));
    await capture(tester, '1_lists');
  });

  testWidgets('people search', (tester) async {
    await open(tester, const Size(390, 844));
    await tester.enterText(find.byKey(FriendsSheetKeys.search), 'عمر');
    await tester.pump(PeopleTokens.searchDebounce);
    await tester.pumpAndSettle();
    await capture(tester, '2_search');
  });

  testWidgets('a player profile', (tester) async {
    await open(tester, const Size(390, 844));
    await tester.enterText(find.byKey(FriendsSheetKeys.search), 'عمر');
    await tester.pump(PeopleTokens.searchDebounce);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(FriendsSheetKeys.peopleRow('omar')));
    await tester.pumpAndSettle();
    expect(find.byType(PlayerProfileBody), findsOneWidget);
    await capture(tester, '3_profile');
  });
}
