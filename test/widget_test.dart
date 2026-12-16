import 'dart:async';
import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart' show User;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/link.dart';

import 'package:planarity/l10n/app_localizations.dart';
import 'package:planarity/l10n/generated/app_localizations_en.dart';
import 'package:planarity/main.dart';
import 'package:planarity/purchases/membership.dart';
import 'package:planarity/theme/app_theme_controller.dart';
import 'package:planarity/theme/themes_screen.dart';

class _NewUser extends Fake implements User {}

String _todayKey() {
  final now = DateTime.now();
  final year = now.year.toString().padLeft(4, '0');
  final month = now.month.toString().padLeft(2, '0');
  final day = now.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}

String _graphSignature(PlanarityLevel level) {
  final nodeSignature = level.nodes
      .map(
        (node) => '${node.dx.toStringAsFixed(6)},${node.dy.toStringAsFixed(6)}',
      )
      .join('|');
  final edgeSignature = level.edges
      .map((edge) => '${edge.a}-${edge.b}')
      .join('|');
  return '$nodeSignature::$edgeSignature';
}

void _expectGameplayNodesInsideBoard(WidgetTester tester) {
  final board = find.byWidgetPredicate(
    (widget) => widget is CustomPaint && widget.painter is GraphPainter,
  );
  final boardRect = tester.getRect(board);

  final nodeFinders = find
      .byType(GestureDetector)
      .evaluate()
      .map((element) {
        return find.byWidget(element.widget);
      })
      .where((node) {
        final nodeSize = tester.getSize(node);
        return nodeSize == const Size(20, 20);
      });

  for (final node in nodeFinders) {
    final nodeRect = tester.getRect(node);
    expect(
      boardRect.contains(nodeRect.topLeft) &&
          boardRect.contains(nodeRect.bottomRight),
      isTrue,
      reason: 'expected $nodeRect to be inside $boardRect after rotation',
    );
    expect(tester.hitTestOnBinding(nodeRect.center).path, isNotEmpty);
  }
}

Future<void> _pumpPlanarityApp(WidgetTester tester) async {
  await tester.pumpWidget(const PlanarityApp());
  await tester.pump(); // Mount the app after the theme preference is resolved.
  await tester.pump(const Duration(milliseconds: 100));
}

Future<void> _pumpProfileRoutes(
  WidgetTester tester,
  Membership membership, {
  List<String>? savedNames,
}) async {
  final themes = AppThemeController();
  addTearDown(themes.dispose);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => ProfileScreen.show(
              context: context,
              displayName: 'Ada',
              lifetimeScore: 42,
              membership: membership,
              uid: 'ada',
              achievements: (_) =>
                  const AchievementsScreen(unlockedAchievementIds: {}),
              friends: (_) => FriendsScreen(
                initialFriendIds: const [],
                loadFriends: (_) async => [],
                removeFriend: (_) async {},
                reportUser:
                    ({
                      required reportedUid,
                      required reportedDisplayName,
                    }) async => false,
                hasReportedUser: (_) => false,
                hiddenDisplayNameUserIds: const {},
                toggleHiddenDisplayName: (_) {},
                buildInviteLink: () => 'https://example.com/invite',
                shareInvite: (_, _, _) async {},
              ),
              accountSettings: (_, name, onSaved) => AccountSettingsScreen(
                initialDisplayName: name,
                saveDisplayName: (value) async {
                  savedNames?.add(value.trim());
                  return value.trim();
                },
                onDisplayNameSaved: onSaved,
                signOut: () async {},
                deleteAccount: () async => null,
              ),
              themes: (_) => ThemesScreen(controller: themes),
            ),
            child: const Text('Open profile'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Open profile'));
  await tester.pumpAndSettle();
}

void main() {
  test('friend invites are shared on the production hostname', () {
    const uid = 'friend+id/123';
    final link = Uri.parse(friendInviteUrl(uid));

    expect(
      link.toString(),
      'https://planarity.wolfesoftware.org/?invite=friend%2Bid%2F123',
    );
    expect(friendInviteUidFromUri(link), uid);
  });

  test('friend invites shared before the hostname change still parse', () {
    final legacyLink = Uri.parse('https://planarity.xyz/?invite=friend-id');

    expect(friendInviteUidFromUri(legacyLink), 'friend-id');
  });

  test('score updates when a graph is solved', () {
    expect(scoreForSolvedLevel(level: 1, movesUsed: 1), 0);
    expect(scoreForSolvedLevel(level: 2, movesUsed: 1), 0);
    expect(scoreForSolvedLevel(level: 3, movesUsed: 1), 0);
    expect(scoreForSolvedLevel(level: 3, movesUsed: 3), 0);
    expect(scoreForSolvedLevel(level: 6, movesUsed: 2), 4);
    expect(scoreForSolvedLevel(level: 6, movesUsed: 6), 0);
    expect(scoreForSolvedLevel(level: 6, movesUsed: 8), 0);
  });

  test('daily score is recomputed from the latest per-level results', () {
    const results = [
      DailyLevelResult(level: 4, movesUsed: 2, score: 2),
      DailyLevelResult(level: 5, movesUsed: 5, score: 0),
      DailyLevelResult(level: 6, movesUsed: 1, score: 5),
    ];

    expect(dailyScoreFor(results), 7);
    expect(dailyScoreFor(results, carry: 9), 16);
  });

  test('guest projection shifts only lower published ranks', () {
    expect(
      projectedGlobalRank(
        remoteRank: 4,
        standingScore: 8,
        guestScore: 10,
        isGuest: false,
      ),
      5,
    );
    expect(
      projectedGlobalRank(
        remoteRank: 2,
        standingScore: 10,
        guestScore: 10,
        isGuest: false,
      ),
      2,
    );
    expect(
      projectedGlobalRank(
        remoteRank: 1,
        standingScore: 12,
        guestScore: 10,
        isGuest: false,
      ),
      1,
    );
    expect(
      projectedGlobalRank(
        remoteRank: 3,
        standingScore: 10,
        guestScore: 10,
        isGuest: true,
      ),
      3,
    );
  });

  test('blocked levels permit the gate and lower levels only', () {
    expect(canOpenLevel(level: 5, blockedLevel: 0), isTrue);
    expect(canOpenLevel(level: 5, blockedLevel: 5), isTrue);
    expect(canOpenLevel(level: 4, blockedLevel: 5), isTrue);
    expect(canOpenLevel(level: 6, blockedLevel: 5), isFalse);
  });

  test('replay completion restores an earlier progression gate', () {
    expect(
      blockedLevelAfterSolve(
        solvedLevel: 4,
        blockedLevel: 4,
        isReplay: true,
        replayRestoreBlockedLevel: 6,
      ),
      6,
    );
    expect(
      blockedLevelAfterSolve(
        solvedLevel: 6,
        blockedLevel: 6,
        isReplay: false,
        replayRestoreBlockedLevel: 0,
      ),
      0,
    );
  });

  test('lifetime score counts only newly earned replay points', () {
    expect(
      lifetimeScoreIncrementForSolve(
        levelScore: 3,
        isReplay: false,
        previousScore: 0,
      ),
      3,
    );
    expect(
      lifetimeScoreIncrementForSolve(
        levelScore: 3,
        isReplay: true,
        previousScore: 3,
      ),
      0,
    );
    expect(
      lifetimeScoreIncrementForSolve(
        levelScore: 4,
        isReplay: true,
        previousScore: 3,
      ),
      1,
    );
  });

  test('signup prompt requires a guest first solve on a consecutive day', () {
    expect(
      shouldPromptForSignUp(
        signedIn: false,
        previousLastPlayed: '2026-05-27',
        todayKey: '2026-05-28',
        solvedLevelsToday: 0,
        signUpPromptShownAt: null,
      ),
      isTrue,
    );
    expect(
      shouldPromptForSignUp(
        signedIn: false,
        previousLastPlayed: '2026-05-27',
        todayKey: '2026-05-28',
        solvedLevelsToday: 1,
        signUpPromptShownAt: null,
      ),
      isFalse,
    );
    expect(
      shouldPromptForSignUp(
        signedIn: true,
        previousLastPlayed: '2026-05-27',
        todayKey: '2026-05-28',
        solvedLevelsToday: 0,
        signUpPromptShownAt: null,
      ),
      isFalse,
    );
    expect(
      shouldPromptForSignUp(
        signedIn: false,
        previousLastPlayed: '2026-05-27',
        todayKey: '2026-05-28',
        solvedLevelsToday: 0,
        signUpPromptShownAt: '2026-05-28',
      ),
      isFalse,
    );
  });

  test('new accounts inherit guest progress without guest identity fields', () {
    final merged = mergeGuestProgressForNewAccount(
      defaultDocument: {
        'displayName': 'Ada',
        'friends': <String>[],
        'currentLevel': 1,
        'score': 0,
      },
      guestDocument: {
        'displayName': 'anonymous player',
        'friends': ['guest-only-friend'],
        'currentLevel': 7,
        'score': 9,
        'dailyResultsDay': '2026-05-28',
        'achievementSolveCount': 8,
        'unlockedAchievements': ['first_step', 'practice'],
      },
    );

    expect(merged['displayName'], 'Ada');
    expect(merged['friends'], isEmpty);
    expect(merged['currentLevel'], 7);
    expect(merged['score'], 9);
    expect(merged['achievementSolveCount'], 8);
    expect(merged['unlockedAchievements'], ['first_step', 'practice']);
  });

  test(
    'user document backfill adds missing defaults and preserves profile',
    () {
      final defaultDocument = {
        'displayName': 'anonymous player',
        'friends': <String>[],
        'hiddenDisplayNameUserIds': <String>[],
        'currentLevel': 1,
        'lastPlayed': '',
        'locked': false,
        'lifetimeScore': 0,
        'score': 0,
        'signUpPromptEligibleDay': '',
      };
      final profileData = {
        'displayName': 'Ada',
        'currentLevel': 7,
        'lastPlayed': '2026-05-28',
        'locked': true,
        'score': 9,
      };

      final backfilled = backfillUserDocumentDefaults(
        defaultDocument: defaultDocument,
        profileData: profileData,
      );

      expect(backfilled['displayName'], 'Ada');
      expect(backfilled['currentLevel'], 7);
      expect(backfilled['lastPlayed'], '2026-05-28');
      expect(backfilled['locked'], isTrue);
      expect(backfilled['score'], 9);
      expect(backfilled['friends'], isEmpty);
      expect(backfilled['hiddenDisplayNameUserIds'], isEmpty);
      expect(backfilled['lifetimeScore'], 0);
      expect(backfilled['signUpPromptEligibleDay'], '');
    },
  );

  test('user document backfill detection only checks missing fields', () {
    final defaultDocument = {
      'displayName': 'anonymous player',
      'friends': <String>[],
      'score': 0,
    };

    expect(
      userDocumentNeedsBackfill(
        defaultDocument: defaultDocument,
        profileData: {'displayName': 'Ada', 'score': 9},
      ),
      isTrue,
    );
    expect(
      userDocumentNeedsBackfill(
        defaultDocument: defaultDocument,
        profileData: {
          'displayName': 'Ada',
          'friends': ['friend-uid'],
          'score': 9,
        },
      ),
      isFalse,
    );
  });

  test('service errors are classified without exposing raw messages', () {
    expect(
      sanitizedServiceErrorMessage(
        StateError('secret backend detail'),
        genericMessage: 'try again',
        networkMessage: 'check connection',
      ),
      'try again',
    );
    expect(
      sanitizedServiceErrorMessage(
        FirebaseException(plugin: 'firestore', code: 'unavailable'),
        genericMessage: 'try again',
        networkMessage: 'check connection',
      ),
      'check connection',
    );
  });

  test('solve achievements cover counts efficiency and replay improvement', () {
    expect(
      achievementIdsForSolve(
        solveCount: 1,
        level: 4,
        movesUsed: 4,
        isReplay: false,
        previousScore: 0,
      ),
      containsAll(<String>['first_step', 'close_call']),
    );
    expect(
      achievementIdsForSolve(
        solveCount: 8,
        level: 8,
        movesUsed: 4,
        isReplay: false,
        previousScore: 0,
      ),
      containsAll(<String>['practice', 'efficient', 'precise']),
    );
    expect(
      achievementIdsForSolve(
        solveCount: 16,
        level: 8,
        movesUsed: 1,
        isReplay: true,
        previousScore: 2,
      ),
      containsAll(<String>[
        'persistence',
        'optimal',
        'second_attempt',
        'improvement',
        'perfected',
      ]),
    );
    expect(
      achievementIdsForSolve(
        solveCount: 2,
        level: 6,
        movesUsed: 4,
        isReplay: true,
        previousScore: 0,
      ),
      containsAll(<String>['second_attempt', 'improvement', 'redemption']),
    );
  });

  testWidgets('achievement list grays locked entries and expands details', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(
          body: AchievementList(unlockedIds: {'first_step'}),
        ),
      ),
    );

    expect(find.text('first step'), findsOneWidget);
    expect(find.text('practice'), findsOneWidget);
    expect(find.text('solve your first graph'), findsNothing);

    await tester.tap(find.text('first step'));
    await tester.pump();

    expect(find.text('solve your first graph'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('solve your first graph')).dy,
      greaterThan(tester.getBottomLeft(find.text('practice')).dy),
    );
    await tester.tap(find.text('first step'));
    await tester.pumpAndSettle();
    expect(find.text('solve your first graph'), findsNothing);
  });

  testWidgets('About opens as a page and Back returns home', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    await tester.tap(find.byTooltip('about'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final about = find.text('what is planarity');
    expect(about, findsOneWidget);
    expect(
      ModalRoute.of(tester.element(about)),
      isA<MaterialPageRoute<void>>(),
    );
    expect(find.byType(Dialog), findsNothing);
    expect(tester.getSize(find.byType(Scaffold)), const Size(800, 600));
    final barTitle = tester.getCenter(find.text('about'));
    expect(barTitle.dx, closeTo(400, 0.01));
    expect(
      barTitle.dy,
      closeTo(tester.getCenter(find.byType(BackButton)).dy, 0.01),
    );
    expect(
      find.text(
        'edge - an unordered pair of distinct vertices which we choose to '
        'represent as a line segment',
        findRichText: true,
      ),
      findsOneWidget,
    );
    final definition = tester.widget<Text>(
      find.textContaining('graph - a set of vertices'),
    );
    final spans = (definition.textSpan! as TextSpan).children!;
    expect((spans.first as TextSpan).text, 'graph');
    expect(spans.first.style?.fontWeight, FontWeight.bold);
    expect(spans.last.style?.fontWeight, isNull);
    expect(find.text('leave out an edge that crosses another'), findsOneWidget);
    final generation = find.text('how the game builds planar graphs');
    final solution = find.text('why every planar graph is solvable');
    final wikipedia = find.text(AppLocalizationsEn().planarGraphWikipedia);
    expect(find.textContaining('endpoints alternate'), findsOneWidget);
    expect(find.textContaining('the theorem of fáry'), findsOneWidget);
    expect(
      tester.getTopLeft(generation).dy,
      greaterThan(
        tester
            .getBottomLeft(
              find.textContaining('planarity - the ability to draw'),
            )
            .dy,
      ),
    );
    expect(
      tester.getTopLeft(solution).dy,
      greaterThan(tester.getTopLeft(generation).dy),
    );
    expect(
      tester.getTopLeft(wikipedia).dy,
      greaterThan(
        tester.getBottomLeft(find.byKey(const Key('about-practice-board'))).dy,
      ),
    );

    await tester.tap(find.byType(BackButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(about, findsNothing);
    expect(find.byTooltip('about'), findsOneWidget);
  });

  for (final (locale, expectedUrl) in [
    (const Locale('fr', 'CA'), 'https://fr.wikipedia.org/wiki/Graphe_planaire'),
    (const Locale('hi', 'IN'), 'https://en.wikipedia.org/wiki/Planar_graph'),
  ]) {
    testWidgets('About opens the expected Wikipedia article for $locale', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      tester.platformDispatcher.localesTestValue = [locale];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      const channel = MethodChannel('plugins.flutter.io/url_launcher');
      final messenger = tester.binding.defaultBinaryMessenger;
      final launches = <MethodCall>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        launches.add(call);
        return true;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      await _pumpPlanarityApp(tester);
      final appLocale = Locale(locale.languageCode);
      final l10n = await AppLocalizations.delegate.load(appLocale);
      await tester.tap(find.byTooltip(l10n.about));
      await tester.pumpAndSettle();

      final link = find.text(l10n.planarGraphWikipedia);
      await tester.ensureVisible(link);
      await tester.tap(link);
      await tester.pump();

      expect(launches.single.method, 'launch');
      expect(launches.single.arguments['url'], expectedUrl);
    });
  }

  testWidgets('About practice moves vertices without changing edges', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);
    await tester.tap(find.byTooltip('about'));
    await tester.pumpAndSettle();

    final board = find.byKey(const Key('about-practice-board'));
    await tester.ensureVisible(board);
    await tester.pumpAndSettle();
    final paint = find.descendant(
      of: board,
      matching: find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is GraphPainter,
      ),
    );

    GraphPainter graph() =>
        tester.widget<CustomPaint>(paint).painter! as GraphPainter;

    final tangled = graph();
    expect(tangled.edges, hasLength(5));
    expect(tangled.intersectingEdges, hasLength(2));
    final origin = tester.getTopLeft(paint);
    final move = await tester.startGesture(origin + tangled.nodes[2]);
    // A drag starting on a vertex should move it even in a scrollable page.
    await move.moveBy(const Offset(0, -30));
    await tester.pump();
    expect(graph().nodes[2], isNot(tangled.nodes[2]));
    await move.moveBy(const Offset(185, -10));
    await tester.pump();
    expect(graph().intersectingEdges, isEmpty);
    await move.up();
    await tester.pumpAndSettle();
    final untangled = graph();
    expect(untangled.edges, orderedEquals(tangled.edges));
    expect(find.text('no crossings'), findsOneWidget);

    final overlap = await tester.startGesture(origin + untangled.nodes[2]);
    await overlap.moveBy(untangled.nodes[3] - untangled.nodes[2]);
    await overlap.up();
    await tester.pumpAndSettle();
    expect(graph().intersectingEdges, isEmpty);
    expect(
      find.text('separate overlapping vertices and edges'),
      findsOneWidget,
    );
    expect(find.text('no crossings'), findsNothing);

    final restart = find.byTooltip('restart');
    await tester.ensureVisible(restart);
    await tester.tap(restart);
    await tester.pumpAndSettle();
    expect(graph().nodes, orderedEquals(tangled.nodes));
    expect(graph().intersectingEdges, hasLength(2));

    // Start traversal at the route, then pass Back and Restart.
    FocusManager.instance.primaryFocus?.unfocus();
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
    }
    final beforeKey = graph();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(graph().nodes.first.dx, greaterThan(beforeKey.nodes.first.dx));
    expect(graph().edges, orderedEquals(tangled.edges));
  });

  testWidgets('About is readable in Arabic at large text on a narrow screen', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 740);
    tester.platformDispatcher.localesTestValue = const [Locale('ar')];
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await _pumpPlanarityApp(tester);
    await tester.tap(find.byTooltip('حول'));
    await tester.pumpAndSettle();
    final title = find.text('ما معنى قابلية الرسم على المستوى');
    final context = tester.element(title);
    final l10n = context.l10n;
    expect(Directionality.of(context), TextDirection.rtl);
    final back = tester.getCenter(find.byType(BackButton));
    final barTitle = tester.getCenter(find.text(l10n.about));
    expect(barTitle.dx, closeTo(180, 0.01));
    expect(barTitle.dy, closeTo(back.dy, 0.01));
    expect(back.dx, greaterThan(barTitle.dx));

    expect(find.byType(ExpansionTile), findsNothing);
    expect(find.text(l10n.aboutGenerationRule), findsOneWidget);
    expect(find.text(l10n.aboutSolutionDescription), findsOneWidget);

    final wikipedia = find.widgetWithText(
      TextButton,
      l10n.planarGraphWikipedia,
    );
    await tester.ensureVisible(wikipedia);
    await tester.pumpAndSettle();
    expect(wikipedia.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('auth mode switch resets the form on the same page', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);
    await tester.tap(find.byTooltip('account'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final email = find.byType(TextField).first;
    final route = ModalRoute.of(tester.element(email));
    expect(route, isA<MaterialPageRoute<Object?>>());

    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.enterText(email, 'ada@example.com');
    await tester.enterText(find.byType(TextField).last, 'password');
    tester.view.viewInsets = FakeViewPadding(
      bottom: 320 * tester.view.devicePixelRatio,
    );
    addTearDown(tester.view.resetViewInsets);
    await tester.pump();

    final switchToSignIn = find.widgetWithText(OutlinedButton, 'sign in');
    await tester.ensureVisible(switchToSignIn);
    await tester.pump();
    expect(switchToSignIn.hitTestable(), findsOneWidget);
    await tester.tap(switchToSignIn);
    tester.view.resetViewInsets();
    await tester.pump();

    expect(ModalRoute.of(tester.element(email)), same(route));
    expect(find.widgetWithText(FilledButton, 'sign in'), findsOneWidget);
    expect(tester.widget<TextField>(email).controller!.text, isEmpty);
    expect(
      tester.widget<TextField>(find.byType(TextField).last).controller!.text,
      isEmpty,
    );

    await tester.binding.handlePopRoute();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(TextField), findsNothing);
    expect(find.byTooltip('account'), findsOneWidget);
  });

  for (final fromInvite in [false, true]) {
    testWidgets(
      fromInvite
          ? 'invite signup returns to the invite prompt without opening Profile'
          : 'normal signup opens Profile for the new user',
      (tester) async {
        final user = _NewUser();
        final submission = Completer<AuthSubmissionResult>();
        final navigator = GlobalKey<NavigatorState>();
        User? profileUser;
        await tester.pumpWidget(
          MaterialApp(
            navigatorKey: navigator,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => AuthScreen.show(
                    context: context,
                    isSignIn: false,
                    onSubmit:
                        ({
                          required isSignIn,
                          required email,
                          required password,
                        }) => submission.future,
                    onForgotPassword: (_) async => null,
                    onGoogleSubmit: () => submission.future,
                    onAppleSubmit: () => submission.future,
                    onNewAccount: fromInvite
                        ? null
                        : (newUser) async {
                            profileUser = newUser;
                            await navigator.currentState!.push<void>(
                              MaterialPageRoute(
                                builder: (_) => ProfileScreen(
                                  displayName: 'Ada',
                                  lifetimeScore: 0,
                                  onAchievements: () {},
                                  onFriends: () {},
                                  onAccountSettings: () {},
                                  onThemes: () {},
                                ),
                              ),
                            );
                          },
                  ),
                  child: const Text('Open authentication'),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('Open authentication'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(FilledButton, 'sign up'));
        await tester.pump();

        if (fromInvite) {
          unawaited(
            showDialog<void>(
              context: navigator.currentContext!,
              builder: (_) => const AlertDialog(title: Text('Invite prompt')),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 500));
        }
        submission.complete(AuthSubmissionResult(userToEdit: user));
        await tester.pumpAndSettle();

        expect(find.byType(TextField, skipOffstage: false), findsNothing);
        if (fromInvite) {
          expect(profileUser, isNull);
          expect(find.text('Invite prompt'), findsOneWidget);
          navigator.currentState!.pop();
          await tester.pumpAndSettle();
          expect(find.text('Open authentication'), findsOneWidget);
        } else {
          expect(profileUser, same(user));
          expect(find.text('Ada'), findsOneWidget);
        }
      },
    );
  }

  testWidgets('profile shows read-only identity and five square actions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ProfileScreen(
          displayName: 'Ada',
          lifetimeScore: 42,
          onAchievements: () {},
          onFriends: () {},
          onAccountSettings: () {},
          onThemes: () {},
        ),
      ),
    );

    expect(find.text('Ada'), findsOneWidget);
    expect(find.text('lifetime score 42'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(find.text('achievements'), findsOneWidget);
    expect(find.text('friends'), findsOneWidget);
    expect(find.text('account'), findsOneWidget);
    expect(find.text('themes'), findsOneWidget);
    expect(find.text('planarity+'), findsOneWidget);
    expect(find.byType(Dialog), findsNothing);

    final actionTiles = find.byWidgetPredicate(
      (widget) =>
          widget is SizedBox &&
          widget.key is ValueKey<String> &&
          (widget.key! as ValueKey<String>).value.startsWith('profile-action-'),
    );
    expect(actionTiles, findsNWidgets(5));
    for (final element in actionTiles.evaluate()) {
      final size = tester.getSize(find.byWidget(element.widget));
      expect(size.width, closeTo(size.height, 0.01));
    }
    expect(
      actionTiles.evaluate().map((element) => element.widget.key),
      [
        'account',
        'achievements',
        'friends',
        'plus',
        'themes',
      ].map((label) => ValueKey('profile-action-$label')),
    );
  });

  testWidgets('profile action tiles invoke their destinations', (
    WidgetTester tester,
  ) async {
    var destination = '';
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ProfileScreen(
          displayName: 'Ada',
          lifetimeScore: 42,
          onAchievements: () => destination = 'achievements',
          onFriends: () => destination = 'friends',
          onAccountSettings: () => destination = 'account',
          onThemes: () => destination = 'themes',
        ),
      ),
    );

    await tester.tap(find.text('achievements'));
    expect(destination, 'achievements');
    await tester.tap(find.text('friends'));
    expect(destination, 'friends');
    await tester.ensureVisible(find.text('account'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('account'));
    expect(destination, 'account');
    await tester.ensureVisible(find.text('themes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('themes'));
    expect(destination, 'themes');
  });

  testWidgets('Profile pages open on top of Profile and Back returns to it', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(800, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final membership = Membership();
    addTearDown(membership.dispose);
    await _pumpProfileRoutes(tester, membership);

    void expectCenteredTitle(String label) {
      final center = tester.getCenter(find.text(label));
      expect(center.dx, closeTo(400, 0.01));
      expect(
        center.dy,
        closeTo(tester.getCenter(find.byType(BackButton)).dy, 0.01),
      );
    }

    expectCenteredTitle('profile');
    for (final label in ['achievements', 'friends', 'account', 'themes']) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();

      final title = find.text(label);
      expect(title, findsOneWidget);
      expect(
        ModalRoute.of(tester.element(title)),
        isA<MaterialPageRoute<Object?>>(),
      );
      expectCenteredTitle(label);
      expect(find.byType(Dialog), findsNothing);
      expect(find.byType(ProfileScreen, skipOffstage: false), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Ada'), findsOneWidget);
    }
  });

  testWidgets('Account saves on Enter, blur and Back without a submit button', (
    tester,
  ) async {
    final membership = Membership();
    addTearDown(membership.dispose);
    final savedNames = <String>[];
    await _pumpProfileRoutes(tester, membership, savedNames: savedNames);

    await tester.ensureVisible(find.text('account'));
    await tester.tap(find.text('account'));
    await tester.pumpAndSettle();
    expect(find.text('submit'), findsNothing);
    expect(find.text('restore purchases'), findsNothing);
    final field = find.byType(TextField);
    await tester.enterText(field, 'Lin');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.byType(AccountSettingsScreen), findsOneWidget);

    await tester.enterText(field, 'Grace');
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(field).focusNode!.hasFocus, isTrue);
    await tester.tap(find.text('account'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(field).focusNode!.hasFocus, isFalse);
    expect(savedNames, ['Lin', 'Grace']);

    await tester.enterText(field, 'name@example.com');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(
      find.text(AppLocalizationsEn().invalidNameTrySomethingElse),
      findsOneWidget,
    );
    expect(savedNames, ['Lin', 'Grace']);

    await tester.enterText(field, 'Edsger');
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Edsger'), findsOneWidget);
    expect(savedNames, ['Lin', 'Grace', 'Edsger']);
    expect(find.byType(AccountSettingsScreen), findsNothing);
  });

  for (final action in ['sign out', 'delete account']) {
    testWidgets('Account Settings $action returns home', (tester) async {
      final membership = Membership();
      addTearDown(membership.dispose);
      await _pumpProfileRoutes(tester, membership);
      await tester.ensureVisible(find.text('account'));
      await tester.tap(find.text('account'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(action));
      await tester.tap(find.text(action));
      await tester.pumpAndSettle();
      if (action == 'delete account') {
        final confirm = find.text(AppLocalizationsEn().pressAgainToDelete);
        expect(find.byType(AccountSettingsScreen), findsOneWidget);
        expect(confirm, findsOneWidget);
        await tester.ensureVisible(find.text(action));
        await tester.tap(find.text(action));
        await tester.pumpAndSettle();
      }
      expect(find.text('Open profile'), findsOneWidget);
      expect(find.byType(ProfileScreen), findsNothing);
    });
  }

  test('daily score snapshot writes are best effort', () async {
    Object? capturedError;
    StackTrace? capturedStackTrace;

    final writeSucceeded = await runDailyScoreSnapshotWriteBestEffort(
      () async {
        throw StateError('permission denied');
      },
      onError: (error, stackTrace) {
        capturedError = error;
        capturedStackTrace = stackTrace;
      },
    );

    expect(writeSucceeded, isFalse);
    expect(capturedError, isA<StateError>());
    expect(capturedStackTrace, isNotNull);
  });

  test('completion modal titles identify the graph result', () {
    final l10n = AppLocalizationsEn();

    expect(l10n.solvedNodes(8), 'graph 8 solved');
    expect(l10n.failedNodes(8), 'graph 8 failed');
  });

  testWidgets('ranking summary localizes global rank and date', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Text(
            rankingSummaryMessage(
              l10n: context.l10n,
              dayKey: '2026-05-27',
              friendRank: null,
              globalRank: 12,
            ),
          ),
        ),
      ),
    );

    expect(
      find.text('quedaste #12 a nivel global el 27/5/2026'),
      findsOneWidget,
    );
  });

  testWidgets('ranking summary includes friend and global ranks', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Text(
            rankingSummaryMessage(
              l10n: context.l10n,
              dayKey: '2026-05-27',
              friendRank: 3,
              globalRank: 12,
            ),
          ),
        ),
      ),
    );

    expect(
      find.text('you ranked #3 among friends and #12 globally on 5/27/2026'),
      findsOneWidget,
    );
  });

  test('display name validation blocks unsafe personal info and profanity', () {
    const invalidMessage = 'invalid name - try something else';

    expect(displayNameValidationMessage('Ada Lovelace'), isNull);
    expect(displayNameValidationMessage('Ada ada@example.com'), invalidMessage);
    expect(displayNameValidationMessage('Ada 555-867-5309'), invalidMessage);
    expect(displayNameValidationMessage('Ada example.com'), invalidMessage);
    expect(displayNameValidationMessage('Ada 123 Main St'), invalidMessage);
    expect(displayNameValidationMessage('Ada PO Box 123'), invalidMessage);
    expect(displayNameValidationMessage('Ada f.u.c.k'), invalidMessage);
  });

  test(
    'daily graph generation is deterministic for the same day and node count',
    () {
      final first = PlanarityGenerator.generate(dayKey: '2026-03-18', level: 6);
      final second = PlanarityGenerator.generate(
        dayKey: '2026-03-18',
        level: 6,
      );

      expect(_graphSignature(first), _graphSignature(second));
    },
  );

  test('daily graph generation changes when the day or node count changes', () {
    final baseline = PlanarityGenerator.generate(
      dayKey: '2026-03-18',
      level: 6,
    );
    final differentDay = PlanarityGenerator.generate(
      dayKey: '2026-03-19',
      level: 6,
    );
    final differentNodeCount = PlanarityGenerator.generate(
      dayKey: '2026-03-18',
      level: 7,
    );

    expect(_graphSignature(baseline), isNot(_graphSignature(differentDay)));
    expect(
      _graphSignature(baseline),
      isNot(_graphSignature(differentNodeCount)),
    );
  });

  test('tutorial graph generation uses one two and three node lessons', () {
    final graphOne = PlanarityGenerator.generate(
      dayKey: '2026-03-18',
      level: 1,
    );
    final graphTwo = PlanarityGenerator.generate(
      dayKey: '2026-03-18',
      level: 2,
    );
    final graphThree = PlanarityGenerator.generate(
      dayKey: '2026-03-18',
      level: 3,
    );

    expect(graphOne.nodes, hasLength(1));
    expect(graphOne.edges, isEmpty);
    expect(graphTwo.nodes, hasLength(2));
    expect(graphTwo.edges, [const Edge(0, 1)]);
    expect(graphThree.nodes, hasLength(3));
    expect(graphThree.edges, hasLength(3));
  });

  testWidgets('First-time local guests start with the tutorial', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await _pumpPlanarityApp(tester);
    await tester.tap(find.byKey(const ValueKey('graph-tile-1')));
    await tester.pumpAndSettle();

    expect(find.text('this is a node drag it anywhere'), findsOneWidget);
    expect(find.text('untangle the graph in 1 move'), findsOneWidget);
  });

  testWidgets('Existing no-progress profiles still start with the tutorial', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'local_guest_user_document': jsonEncode({
        'currentLevel': 4,
        'lastPlayed': '',
        'locked': false,
        'lifetimeScore': 0,
        'score': 0,
      }),
    });

    await _pumpPlanarityApp(tester);
    await tester.tap(find.byKey(const ValueKey('graph-tile-1')));
    await tester.pumpAndSettle();

    expect(find.text('this is a node drag it anywhere'), findsOneWidget);
  });

  testWidgets('Game page shows a restart graph button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PlanarityGamePage(
          dayKey: '2026-03-18',
          startLevel: 4,
          startScore: 0,
          tutorialCompleted: true,
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byIcon(Icons.restart_alt), findsOneWidget);
  });

  testWidgets('Game page keeps nodes visible immediately after rotation', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PlanarityGamePage(
          dayKey: '2026-03-18',
          startLevel: 8,
          startScore: 0,
          tutorialCompleted: true,
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    tester.view.physicalSize = const Size(844, 390);
    await tester.pump();

    _expectGameplayNodesInsideBoard(tester);
  });

  testWidgets('Game page reports progress when each graph is solved', (
    WidgetTester tester,
  ) async {
    final reportedProgress = <SolvedLevelProgress>[];

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PlanarityGamePage(
          dayKey: '2026-03-18',
          startLevel: 1,
          startScore: 7,
          tutorialCompleted: false,
          onLevelProgressed: (progress) async {
            reportedProgress.add(progress);
          },
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    await tester.drag(find.byType(GestureDetector).last, const Offset(24, 0));
    await tester.pumpAndSettle();

    expect(reportedProgress, hasLength(1));
    expect(reportedProgress.single.dayKey, '2026-03-18');
    expect(reportedProgress.single.solvedLevel, 1);
    expect(reportedProgress.single.nextLevel, 2);
    expect(reportedProgress.single.score, 7);
    expect(reportedProgress.single.locked, isFalse);
    expect(reportedProgress.single.tutorialCompleted, isFalse);
    expect(reportedProgress.single.movesUsed, 1);
    expect(reportedProgress.single.levelScore, 0);
    expect(reportedProgress.single.isReplay, isFalse);
  });

  testWidgets('qualifying completion offers to save guest progress', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const PlanarityGamePage(
          dayKey: '2026-05-28',
          startLevel: 1,
          startScore: 0,
          tutorialCompleted: false,
          showSignUpPrompt: true,
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    await tester.drag(find.byType(GestureDetector).last, const Offset(24, 0));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('save your progress'), findsOneWidget);
    expect(find.text('sign up'), findsOneWidget);
  });

  testWidgets('Tutorial instructions appear inside the gameplay board', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PlanarityGamePage(
          dayKey: '2026-03-18',
          startLevel: 1,
          startScore: 0,
          tutorialCompleted: false,
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    final instruction = find.text('this is a node drag it anywhere');
    final divider = find.byType(Divider);

    expect(instruction, findsOneWidget);
    expect(divider, findsOneWidget);
    expect(
      tester.getTopLeft(instruction).dy,
      greaterThan(tester.getBottomLeft(divider).dy),
    );
  });

  test('App Store review prompt requires iOS consecutive signed-in play', () {
    expect(
      shouldPromptForAppStoreReview(
        platform: TargetPlatform.iOS,
        isWeb: false,
        signedIn: true,
        previousLastPlayed: '2026-05-27',
        todayKey: '2026-05-28',
        appStoreReviewPromptedAt: null,
      ),
      isTrue,
    );

    expect(
      shouldPromptForAppStoreReview(
        platform: TargetPlatform.android,
        isWeb: false,
        signedIn: true,
        previousLastPlayed: '2026-05-27',
        todayKey: '2026-05-28',
        appStoreReviewPromptedAt: null,
      ),
      isFalse,
    );
    expect(
      shouldPromptForAppStoreReview(
        platform: TargetPlatform.iOS,
        isWeb: false,
        signedIn: false,
        previousLastPlayed: '2026-05-27',
        todayKey: '2026-05-28',
        appStoreReviewPromptedAt: null,
      ),
      isFalse,
    );
    expect(
      shouldPromptForAppStoreReview(
        platform: TargetPlatform.iOS,
        isWeb: false,
        signedIn: true,
        previousLastPlayed: '2026-05-26',
        todayKey: '2026-05-28',
        appStoreReviewPromptedAt: null,
      ),
      isFalse,
    );
    expect(
      shouldPromptForAppStoreReview(
        platform: TargetPlatform.iOS,
        isWeb: false,
        signedIn: true,
        previousLastPlayed: '2026-05-27',
        todayKey: '2026-05-28',
        appStoreReviewPromptedAt: '2026-05-28',
      ),
      isFalse,
    );
  });

  test('daily score ranking uses competition rank and top winner ties', () {
    const entries = [
      DailyScoreSnapshotEntry(uid: 'ada', displayName: 'ada', score: 42),
      DailyScoreSnapshotEntry(uid: 'grace', displayName: 'grace', score: 57),
      DailyScoreSnapshotEntry(
        uid: 'katherine',
        displayName: 'katherine',
        score: 57,
      ),
      DailyScoreSnapshotEntry(
        uid: 'dorothy',
        displayName: 'dorothy',
        score: 12,
      ),
    ];

    expect(dailyScoreRankFor(entries, 'ada'), 3);
    expect(dailyScoreRankFor(entries, 'grace'), 1);
    expect(previousDayWinnerIds(entries), {'grace', 'katherine'});
  });

  test('ranking summary is shown once for a previous played day', () {
    expect(
      shouldShowRankingSummary(
        todayKey: '2026-05-28',
        previousLastPlayed: '2026-05-27',
        lastRankingSummaryShownFor: null,
      ),
      isTrue,
    );
    expect(
      shouldShowRankingSummary(
        todayKey: '2026-05-28',
        previousLastPlayed: '2026-05-27',
        lastRankingSummaryShownFor: '2026-05-27',
      ),
      isFalse,
    );
    expect(
      shouldShowRankingSummary(
        todayKey: '2026-05-28',
        previousLastPlayed: '2026-05-28',
        lastRankingSummaryShownFor: null,
      ),
      isFalse,
    );
  });

  testWidgets('Guest home replaces the leaderboard with sign up', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    expect(find.text('planarity'), findsAtLeastNWidgets(1));
    expect(find.byKey(const ValueKey('graph-tile-1')), findsOneWidget);
    expect(find.text('start'), findsNothing);
    expect(find.text('leaderboard'), findsNothing);
    expect(find.text('global'), findsNothing);
    expect(find.text('see where you rank'), findsOneWidget);
    expect(
      find.text(
        'create a free account to compete with players across the world',
      ),
      findsOneWidget,
    );
    expect(find.text('daily score'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('guest-global-leaderboard-row')),
      findsNothing,
    );
    final signUp = find.widgetWithText(FilledButton, 'sign up');
    await tester.ensureVisible(signUp);
    await tester.tap(signUp);
    await tester.pumpAndSettle();
    expect(find.byType(AuthScreen), findsOneWidget);
  });

  testWidgets('Guest home shows sign up alongside the hero on wide screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1600, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    expect(find.text('leaderboard'), findsNothing);
    expect(find.text('see where you rank'), findsOneWidget);
    expect(find.byKey(const ValueKey('graph-tile-1')), findsOneWidget);
    expect(find.text('start'), findsNothing);
    expect(find.text('daily score'), findsOneWidget);
  });

  testWidgets('Short wide windows use the scrollable Home layout', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    expect(find.byKey(const ValueKey('graph-tile-1')), findsOneWidget);
    expect(find.text('see where you rank'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Graph carousel squares grow with large system text', (
    WidgetTester tester,
  ) async {
    tester.binding.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(
      tester.binding.platformDispatcher.clearTextScaleFactorTestValue,
    );

    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    final tile = tester.getSize(find.byKey(const ValueKey('graph-tile-1')));
    expect(tile.width, tile.height);
    expect(tile.width, greaterThan(112));
  });

  testWidgets('Web home page shows App Store download button', (
    WidgetTester tester,
  ) async {
    debugShowAppStoreDownloadButton = true;
    addTearDown(() {
      debugShowAppStoreDownloadButton = false;
    });

    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    expect(find.bySemanticsLabel('download on the App Store'), findsOneWidget);
  }, variant: const TargetPlatformVariant({TargetPlatform.macOS}));

  testWidgets('Home page can show privacy options button', (
    WidgetTester tester,
  ) async {
    debugShowPrivacyOptionsButton = true;
    addTearDown(() {
      debugShowPrivacyOptionsButton = false;
    });

    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    expect(find.byTooltip('privacy options'), findsOneWidget);
  });

  testWidgets('Home page follows a Spanish system locale', (
    WidgetTester tester,
  ) async {
    tester.binding.platformDispatcher.localesTestValue = const [Locale('es')];
    addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);

    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    expect(find.text('planarity'), findsAtLeastNWidgets(1));
    expect(find.byKey(const ValueKey('graph-tile-1')), findsOneWidget);
    expect(find.text('mira tu puesto'), findsOneWidget);
    expect(find.text('puntuación diaria'), findsOneWidget);
  });

  testWidgets(
    'Home promotions are exclusive on Android, iOS, and desktop web',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await _pumpPlanarityApp(tester);

      final shouldShow =
          kIsWeb && defaultTargetPlatform == TargetPlatform.android;
      expect(
        find.text('planarity is coming to android'),
        shouldShow ? findsOneWidget : findsNothing,
      );
      expect(
        find.bySemanticsLabel('download on the App Store'),
        kIsWeb && !shouldShow ? findsOneWidget : findsNothing,
      );
      final signupUri = Uri.parse('https://forms.gle/W5rjqF8Q8JvMyw5W9');
      final link = find.byWidgetPredicate(
        (widget) => widget is Link && widget.uri == signupUri,
      );
      expect(link, shouldShow ? findsOneWidget : findsNothing);
      if (shouldShow) {
        expect(find.text('help by becoming an early tester'), findsOneWidget);
        expect(
          find.descendant(of: link, matching: find.text('join')),
          findsOneWidget,
        );
        expect(tester.widget<Link>(link).target, LinkTarget.blank);
      }
    },
    variant: const TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
      TargetPlatform.macOS,
      TargetPlatform.windows,
      TargetPlatform.linux,
    }),
  );

  for (final themeId in ['light', 'dark', 'blueprint']) {
    testWidgets(
      'Android tester banner uses the $themeId theme with square corners',
      (tester) async {
        SharedPreferences.setMockInitialValues({
          AppThemeController.preferenceKey: themeId,
        });
        final themes = AppThemeController()
          ..setPaidThemeAccess(const {'blueprint'});
        try {
          await tester.pumpWidget(PlanarityApp(themeController: themes));
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 100));

          expect(themes.selected.id, themeId);
          final heading = find.text('planarity is coming to android');
          final colors = Theme.of(tester.element(heading)).colorScheme;
          final panel = tester.widget<Material>(
            find.ancestor(of: heading, matching: find.byType(Material)).first,
          );
          final shape = panel.shape! as RoundedRectangleBorder;
          expect(shape.borderRadius, BorderRadius.zero);
          expect(shape.side.color, colors.outline);
          expect(shape.side.width, greaterThan(0));
          expect(panel.color, colors.surface);
          expect(tester.widget<Text>(heading).style?.color, colors.onSurface);

          final join = find.text('join');
          final button = tester.widget<Material>(
            find.ancestor(of: join, matching: find.byType(Material)).first,
          );
          expect(
            (button.shape! as RoundedRectangleBorder).borderRadius,
            BorderRadius.zero,
          );
          expect(button.color, colors.primary);
        } finally {
          await tester.pumpWidget(const SizedBox.shrink());
          themes.dispose();
        }
      },
      skip: !kIsWeb,
      variant: const TargetPlatformVariant({TargetPlatform.android}),
    );
  }

  testWidgets(
    'Android tester banner keeps the Spanish copy lowercase',
    (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('es')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      SharedPreferences.setMockInitialValues({});
      await _pumpPlanarityApp(tester);

      expect(find.text('planarity llega a android'), findsOneWidget);
      expect(
        find.text('ayúdanos a probar la app antes de su lanzamiento'),
        findsOneWidget,
      );
      expect(find.text('únete'), findsOneWidget);
    },
    skip: !kIsWeb,
    variant: const TargetPlatformVariant({TargetPlatform.android}),
  );

  testWidgets(
    'Android tester banner fits a narrow RTL layout with large text',
    (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('ar')];
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      await tester.binding.setSurfaceSize(const Size(320, 640));
      addTearDown(() async {
        tester.platformDispatcher.clearLocalesTestValue();
        tester.platformDispatcher.clearTextScaleFactorTestValue();
        await tester.binding.setSurfaceSize(null);
      });

      SharedPreferences.setMockInitialValues({});
      await _pumpPlanarityApp(tester);

      final heading = find.text('بلاناريتي قادمة إلى أندرويد');
      final join = find.text('انضم');
      expect(heading, findsOneWidget);
      expect(find.text('ساعدنا بأن تصبح من أوائل المختبرين'), findsOneWidget);
      expect(join, findsOneWidget);
      expect(Directionality.of(tester.element(heading)), TextDirection.rtl);
      await tester.ensureVisible(join);
      await tester.pump();
      expect(join.hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
    skip: !kIsWeb,
    variant: const TargetPlatformVariant({TargetPlatform.android}),
  );

  testWidgets('App Store badge shows its localized visible label', (
    WidgetTester tester,
  ) async {
    debugShowAppStoreDownloadButton = true;
    tester.binding.platformDispatcher.localesTestValue = const [Locale('es')];
    addTearDown(() {
      debugShowAppStoreDownloadButton = false;
      tester.binding.platformDispatcher.clearLocalesTestValue();
    });

    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    expect(find.text('descargar en App Store'), findsOneWidget);
    expect(find.text('Download on the'), findsNothing);
  }, variant: const TargetPlatformVariant({TargetPlatform.iOS}));

  testWidgets('App Store badge supports a right-to-left locale', (
    WidgetTester tester,
  ) async {
    debugShowAppStoreDownloadButton = true;
    tester.binding.platformDispatcher.localesTestValue = const [Locale('ar')];
    addTearDown(() {
      debugShowAppStoreDownloadButton = false;
      tester.binding.platformDispatcher.clearLocalesTestValue();
    });

    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    final label = find.text('تنزيل من App Store');
    expect(label, findsOneWidget);
    expect(Directionality.of(tester.element(label)), TextDirection.rtl);
  }, variant: const TargetPlatformVariant({TargetPlatform.iOS}));

  testWidgets('Home page follows a Chinese system locale', (
    WidgetTester tester,
  ) async {
    tester.binding.platformDispatcher.localesTestValue = const [Locale('zh')];
    addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);

    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    expect(find.text('planarity'), findsAtLeastNWidgets(1));
    expect(find.byKey(const ValueKey('graph-tile-1')), findsOneWidget);
    expect(find.text('看看你的排名'), findsOneWidget);
    expect(find.text('每日得分'), findsOneWidget);
  });

  testWidgets('Home page follows a Hindi system locale', (
    WidgetTester tester,
  ) async {
    tester.binding.platformDispatcher.localesTestValue = const [Locale('hi')];
    addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);

    SharedPreferences.setMockInitialValues({});
    await _pumpPlanarityApp(tester);

    expect(find.text('planarity'), findsAtLeastNWidgets(1));
    expect(find.byKey(const ValueKey('graph-tile-1')), findsOneWidget);
    expect(find.text('अपनी रैंक देखें'), findsOneWidget);
    expect(find.text('दैनिक स्कोर'), findsOneWidget);
  });

  testWidgets('Home page follows additional major system locales', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);
    const localizedExpectations = <String, List<String>>{
      'ar': ['اعرف ترتيبك', 'نتيجة اليوم'],
      'bn': ['র‍্যাঙ্কিংয়ে আপনার অবস্থান দেখুন', 'দৈনিক স্কোর'],
      'de': ['sieh deinen rang', 'tagesscore'],
      'fr': ['découvre ton classement', 'score du jour'],
      'id': ['lihat peringkatmu', 'skor harian'],
      'it': ['scopri la tua posizione', 'punteggio giornaliero'],
      'ja': ['ランキングを確認', 'デイリースコア'],
      'ko': ['내 순위 확인', '일일 점수'],
      'pt': ['veja sua posição', 'pontuação diária'],
      'ru': ['узнай своё место', 'дневной счет'],
      'tr': ['sıralamadaki yerini gör', 'günlük skor'],
      'ur': ['اپنی درجہ بندی دیکھیں', 'روزانہ اسکور'],
      'vi': ['xem thứ hạng của bạn', 'điểm hằng ngày'],
    };

    for (final entry in localizedExpectations.entries) {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      tester.binding.platformDispatcher.localesTestValue = [Locale(entry.key)];

      SharedPreferences.setMockInitialValues({});
      await _pumpPlanarityApp(tester);

      expect(
        find.text('planarity'),
        findsAtLeastNWidgets(1),
        reason: 'expected ${entry.key} to show the app name',
      );
      for (final expectedText in entry.value) {
        expect(
          find.text(expectedText),
          findsOneWidget,
          reason: 'expected ${entry.key} to show "$expectedText"',
        );
      }
    }
  });

  testWidgets('Home page shows the saved daily score for today', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'local_guest_user_document': jsonEncode({
        'currentLevel': 8,
        'lastPlayed': _todayKey(),
        'locked': false,
        'score': 7,
      }),
    });

    await _pumpPlanarityApp(tester);

    expect(find.text('daily score'), findsOneWidget);
    expect(find.text('7'), findsOneWidget);
    final dailyScoreLabel = tester.widget<Text>(find.text('daily score'));
    final dailyScoreValue = tester
        .widgetList<Text>(find.text('7'))
        .firstWhere((text) => (text.style?.fontSize ?? 0) >= 28);
    expect(dailyScoreLabel.style?.fontSize, greaterThanOrEqualTo(18));
    expect(dailyScoreValue.style?.fontSize, greaterThanOrEqualTo(28));
    expect(find.byKey(const ValueKey('graph-tile-8')), findsOneWidget);
    expect(find.text('continue'), findsNothing);
  });

  testWidgets('Guest keeps their daily score without a leaderboard row', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'local_guest_user_document': jsonEncode({
        'currentLevel': 8,
        'lastPlayed': _todayKey(),
        'locked': true,
        'score': 7,
      }),
    });

    await _pumpPlanarityApp(tester);

    final guestRow = find.byKey(const ValueKey('guest-global-leaderboard-row'));
    expect(guestRow, findsNothing);
    expect(find.text('7'), findsOneWidget);
    expect(find.text('see where you rank'), findsOneWidget);
  });

  testWidgets('Home page lists today solved graphs with replay details', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'local_guest_user_document': jsonEncode({
        'currentLevel': 6,
        'dailyResultsDay': _todayKey(),
        'dailyLevelResults': [
          {'level': 4, 'movesUsed': 1, 'score': 3},
          {'level': 5, 'movesUsed': 5, 'score': 0},
        ],
        'lastPlayed': _todayKey(),
        'locked': false,
        'score': 3,
        'tutorialCompleted': true,
      }),
    });

    await _pumpPlanarityApp(tester);
    await tester.pump();

    expect(find.text("today's graphs"), findsNothing);
    expect(find.text('4 nodes'), findsNothing);
    expect(find.text('4'), findsOneWidget);
    expect(find.textContaining('1 moves'), findsNothing);
    expect(find.text('score 3'), findsNothing);
    expect(find.text('+3'), findsOneWidget);
    expect(find.byIcon(Icons.done_all), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);
    expect(find.byKey(const ValueKey('graph-tile-6')), findsOneWidget);
    expect(find.text('continue'), findsNothing);
    expect(
      find.bySemanticsLabel('graph 4, solved in 1 moves, score 3, replay'),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('graph 6, unsolved, play'), findsOneWidget);
    final carousel = tester.widget<ListView>(
      find.byKey(const ValueKey('graph-carousel-scroll')),
    );
    expect(carousel.scrollDirection, Axis.horizontal);
    expect(
      tester.getTopLeft(find.byKey(const ValueKey('graph-carousel'))).dx,
      closeTo(0, 1),
    );
    expect(
      tester.getSize(find.byKey(const ValueKey('graph-carousel'))).width,
      closeTo(tester.view.physicalSize.width / tester.view.devicePixelRatio, 1),
    );

    final tile4 = tester.getSize(find.byKey(const ValueKey('graph-tile-4')));
    final tile4Label = tester.widget<Text>(
      find.descendant(
        of: find.byKey(const ValueKey('graph-tile-4')),
        matching: find.text('4'),
      ),
    );
    expect(tile4Label.style?.fontSize, greaterThanOrEqualTo(28));
    expect(tile4.width, tile4.height);
    expect(
      tester.getCenter(find.byKey(const ValueKey('graph-tile-4'))).dx,
      lessThan(tester.getCenter(find.byKey(const ValueKey('graph-tile-5'))).dx),
    );
    expect(
      tester.getCenter(find.byKey(const ValueKey('graph-tile-5'))).dx,
      lessThan(tester.getCenter(find.byKey(const ValueKey('graph-tile-6'))).dx),
    );
    expect(
      tester.getCenter(find.byKey(const ValueKey('graph-tile-6'))).dx,
      closeTo(
        tester.getCenter(find.byKey(const ValueKey('graph-carousel'))).dx,
        1,
      ),
    );
  });

  testWidgets('replay requires confirmation before resetting a score', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'local_guest_user_document': jsonEncode({
        'currentLevel': 5,
        'dailyResultsDay': _todayKey(),
        'dailyLevelResults': [
          {'level': 4, 'movesUsed': 2, 'score': 2},
        ],
        'lastPlayed': _todayKey(),
        'locked': false,
        'score': 2,
        'tutorialCompleted': true,
      }),
    });

    await _pumpPlanarityApp(tester);
    await tester.tap(find.byKey(const ValueKey('graph-tile-4')));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('replay graph 4'), findsOneWidget);
    expect(
      find.text(
        'until solved - score will reset to 0 and higher graphs will be locked',
      ),
      findsOneWidget,
    );
    final replayDialog = tester.widget<AlertDialog>(find.byType(AlertDialog));
    final dialogTheme = Theme.of(tester.element(find.byType(AlertDialog)));
    expect(replayDialog.backgroundColor, dialogTheme.colorScheme.surface);

    await tester.tap(find.text('reset and replay'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 300));

    final prefs = await SharedPreferences.getInstance();
    final saved =
        jsonDecode(prefs.getString('local_guest_user_document')!)
            as Map<String, dynamic>;
    expect(saved['score'], 0);
    expect(saved['blockedLevel'], 4);
    expect(saved['activeReplayLevel'], 4);
    expect(find.byIcon(Icons.restart_alt), findsOneWidget);
  });

  testWidgets('Graph carousel centers the actionable graph in RTL', (
    WidgetTester tester,
  ) async {
    tester.binding.platformDispatcher.localesTestValue = const [Locale('ar')];
    addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);
    SharedPreferences.setMockInitialValues({
      'local_guest_user_document': jsonEncode({
        'currentLevel': 6,
        'dailyResultsDay': _todayKey(),
        'dailyLevelResults': [
          {'level': 4, 'movesUsed': 2, 'score': 2},
          {'level': 5, 'movesUsed': 3, 'score': 2},
        ],
        'lastPlayed': _todayKey(),
        'locked': false,
        'score': 4,
        'tutorialCompleted': true,
      }),
    });

    await _pumpPlanarityApp(tester);
    await tester.pump();

    expect(
      tester.getCenter(find.byKey(const ValueKey('graph-tile-6'))).dx,
      closeTo(
        tester.getCenter(find.byKey(const ValueKey('graph-carousel'))).dx,
        1,
      ),
    );
  });

  testWidgets('an unresolved replay disables starting another replay', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'local_guest_user_document': jsonEncode({
        'currentLevel': 6,
        'dailyResultsDay': _todayKey(),
        'dailyLevelResults': [
          {'level': 4, 'movesUsed': 2, 'score': 0},
          {'level': 5, 'movesUsed': 2, 'score': 3},
        ],
        'lastPlayed': _todayKey(),
        'locked': false,
        'score': 3,
        'blockedLevel': 4,
        'activeReplayLevel': 4,
        'replayPreviousScore': 2,
        'tutorialCompleted': true,
      }),
    });

    await _pumpPlanarityApp(tester);

    await tester.tap(find.byKey(const ValueKey('graph-tile-5')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('replay graph 5'), findsNothing);
    expect(find.text('continue'), findsNothing);
    expect(find.byKey(const ValueKey('graph-tile-4')), findsOneWidget);
  });

  testWidgets('Level page subtitle changes with current score', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) =>
              Text(context.l10n.levelSubtitle(score: 0, moveCount: 6)),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('untangle the graph in 6 moves'), findsOneWidget);
    expect(find.text('daily graph puzzle'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) =>
              Text(context.l10n.levelSubtitle(score: 30, moveCount: 6)),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('chase a perfect solve'), findsOneWidget);
  });

  testWidgets('Home page resets expired daily score to zero', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'local_guest_user_document': jsonEncode({
        'currentLevel': 10,
        'lastPlayed': '1900-01-01',
        'locked': true,
        'score': 9,
      }),
    });

    await _pumpPlanarityApp(tester);

    expect(find.text('daily score'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(find.byIcon(FontAwesomeIcons.lock.data), findsNothing);
    expect(find.byKey(const ValueKey('graph-tile-1')), findsOneWidget);
    expect(find.text('start'), findsNothing);
  });
}
