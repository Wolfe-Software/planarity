// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get themes => 'themes';

  @override
  String get shopThemes => 'shop themes';

  @override
  String get themeDynamic => 'dynamic';

  @override
  String get themeLight => 'light';

  @override
  String get themeDark => 'dark';

  @override
  String get themeBlueprint => 'blueprint';

  @override
  String get plusUpgrade => 'upgrade to planarity+';

  @override
  String get plusStatus => 'status';

  @override
  String get plusActive => 'active';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => 'inactive';

  @override
  String get plusCancel => 'cancel planarity+';

  @override
  String plusRenewsOn(String date) {
    return 'renews on $date';
  }

  @override
  String plusAccessEndsOn(String date) {
    return 'access ends on $date';
  }

  @override
  String get plusBillingIssue => 'check your billing details in the app store';

  @override
  String get plusBillingDetails => 'see the app store for billing details';

  @override
  String get plusManage => 'manage subscription';

  @override
  String get plusAppStore => 'app store';

  @override
  String get plusIncluded => 'included with planarity+';

  @override
  String get plusAdFree => 'ad-free play';

  @override
  String get plusBrowseThemes => 'browse all included themes';

  @override
  String get plusAfterCancel => 'if you cancel';

  @override
  String get plusAfterCancelDescription =>
      'benefits normally continue until the current subscription period ends. themes unlocked only through planarity+ will no longer be available. any themes you bought separately are still yours.';

  @override
  String get plusStoreUnavailable => 'subscribe to planarity+ in the ios app';

  @override
  String get plusManagementUnavailable =>
      'could not open subscription settings';

  @override
  String get purchaseRestore => 'restore purchases';

  @override
  String get purchaseRestored => 'purchases restored';

  @override
  String get purchaseNothingToRestore =>
      'no purchases to restore for this account';

  @override
  String get purchaseRestoreFailed => 'couldn’t restore purchases. try again.';

  @override
  String get purchaseUnavailable => 'purchases are unavailable right now.';

  @override
  String get purchaseMonthly => 'monthly';

  @override
  String get purchaseAnnual => 'annual';

  @override
  String get purchaseLifetime => 'lifetime · one-time purchase';

  @override
  String get purchaseWebRecurring =>
      'subscriptions renew automatically until canceled. manage web subscriptions in the billing portal.';

  @override
  String get purchaseWebTheme => 'buy a theme once and keep it.';

  @override
  String get purchaseWebMemberTheme =>
      'buy themes at your planarity+ price and keep them even without planarity+.';

  @override
  String purchaseRegularPrice(String price) {
    return 'regular price: $price';
  }

  @override
  String get purchasePending =>
      'your purchase is being confirmed. check back shortly.';

  @override
  String get purchaseRetry => 'try again';

  @override
  String get membershipChecking => 'checking access…';

  @override
  String get membershipUnavailable => 'couldn’t check access';

  @override
  String get plusWebBillingIssue =>
      'check your payment details in the billing portal';

  @override
  String get plusWebBillingDetails =>
      'see the billing portal for subscription details';

  @override
  String get plusWebPortal => 'web billing portal';

  @override
  String get plusWebPortalEmail =>
      'open the billing portal link in your subscription email to manage your planarity+ subscription.';

  @override
  String get blueprintBuy => 'buy blueprint';

  @override
  String get blueprintOwned => 'owned';

  @override
  String get blueprintIncluded => 'included with planarity+';

  @override
  String get blueprintPurchaseOnIos => 'available to buy on ios';

  @override
  String get themeChristmasTree => 'christmas tree';

  @override
  String get themeConstellation => 'constellation';

  @override
  String get themeKnot => 'knot';

  @override
  String remainingMovesSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moves remaining',
      one: '1 move remaining',
    );
    return '$_temp0';
  }

  @override
  String get selectedTheme => 'selected theme';

  @override
  String currentTheme(String themeName) {
    return 'current theme: $themeName';
  }

  @override
  String get account => 'account';

  @override
  String get accountSettings => 'account settings';

  @override
  String get accountDeleted => 'account deleted';

  @override
  String get accountExistsSignInInstead => 'account exists - sign in instead';

  @override
  String addedFriend(String friendName) {
    return 'added $friendName';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return 'add $inviterName to your friends list?';
  }

  @override
  String get addFriend => 'add friend';

  @override
  String get alreadySignedUp => 'already signed up?';

  @override
  String get anonymousPlayer => 'anonymous player';

  @override
  String get appleSignInUnavailablePlatform =>
      'apple sign-in is not available on this platform';

  @override
  String get appleSignInUnavailableRightNow =>
      'apple sign-in is not available right now';

  @override
  String get authConfigurationInvalid =>
      'auth configuration is invalid for this app';

  @override
  String get authConfigurationMissing => 'auth configuration is missing';

  @override
  String get back => 'back';

  @override
  String get cancel => 'cancel';

  @override
  String get continueLabel => 'continue';

  @override
  String continueWithScore(int totalScore) {
    return 'continue - $totalScore';
  }

  @override
  String get continueWithApple => 'continue with Apple';

  @override
  String get continueWithGoogle => 'continue with Google';

  @override
  String get copyInviteLink => 'copy invite link';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle =>
      'create an account with your email and password.';

  @override
  String get dailyGraphPuzzle => 'daily graph puzzle';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    String _temp0 = intl.Intl.pluralLogic(
      moveCount,
      locale: localeName,
      other: 'untangle the graph in $moveCount moves',
      one: 'untangle the graph in 1 move',
    );
    return '$_temp0';
  }

  @override
  String get levelSubtitleNoCrossings => 'get rid of all the crossings';

  @override
  String get levelSubtitleKeepStreak => 'keep the streak going';

  @override
  String get levelSubtitlePerfectSolve => 'chase a perfect solve';

  @override
  String get dailyScore => 'daily score';

  @override
  String get decline => 'decline';

  @override
  String get deleteAccount => 'delete account';

  @override
  String get details => 'details';

  @override
  String get detailsTooLong => 'details must be 1000 characters or less';

  @override
  String get displayName => 'display name';

  @override
  String get downloadOnAppStore => 'download on the App Store';

  @override
  String get androidTesterBannerTitle => 'planarity is coming to android';

  @override
  String get androidTesterBannerBody => 'help by becoming an early tester';

  @override
  String get androidTesterBannerJoin => 'join';

  @override
  String get email => 'email';

  @override
  String get enterEmailAndPassword => 'enter email and password';

  @override
  String get enterEmailFirst => 'enter your email first';

  @override
  String get enterValidEmail => 'enter a valid email';

  @override
  String failedNodes(int nodeCount) {
    return 'graph $nodeCount failed';
  }

  @override
  String get friendInvite => 'friend invite';

  @override
  String get friends => 'friends';

  @override
  String get global => 'global';

  @override
  String get globalSnapshot => 'global snapshot';

  @override
  String get globalTopScore => 'global top score';

  @override
  String get googleSignInUnavailablePlatform =>
      'google sign-in is not available on this platform';

  @override
  String get googleSignInNotConfigured =>
      'google sign-in is not configured for this app';

  @override
  String get googleSignInNotConfiguredIos =>
      'google sign-in is not configured for this iOS app';

  @override
  String get home => 'home';

  @override
  String get hideUserName => 'hide user name';

  @override
  String get ifEmailExistsResetLink =>
      'if that email exists, we sent a reset link';

  @override
  String get invalidEmailOrPassword => 'invalid email or password';

  @override
  String get invalidNameTrySomethingElse => 'invalid name - try something else';

  @override
  String get invite => 'invite';

  @override
  String get inviteLinkCopied => 'invite link copied';

  @override
  String get leaderboard => 'leaderboard';

  @override
  String get lifetimeScore => 'lifetime score';

  @override
  String lifetimeScoreValue(int score) {
    return 'lifetime score $score';
  }

  @override
  String get locked => 'locked';

  @override
  String get macosKeychainNotConfigured =>
      'macos keychain access is not configured';

  @override
  String get moreOptions => 'more options';

  @override
  String get networkErrorCheckConnection =>
      'network error - check your connection';

  @override
  String get newHere => 'new here?';

  @override
  String get noFriendsYet => 'you haven\'t added any friends yet';

  @override
  String get noFriendsLeaderboard =>
      'you haven\'t added any friends yet - open your profile to invite someone';

  @override
  String get noGlobalScoresYet => 'no global scores yet';

  @override
  String get originalByJohnTantalo => 'original by john tantalo';

  @override
  String get password => 'password';

  @override
  String get passwordMinLength => 'password must be at least 6 characters';

  @override
  String get passwordTooWeak => 'password is too weak';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'privacy options';

  @override
  String get rankingUpdate => 'ranking update';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'you ranked #$globalRank globally on $dateString';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'you ranked #$friendRank among friends and #$globalRank globally on $dateString';
  }

  @override
  String get planarGraphWikipedia => 'wikipedia: planar graph';

  @override
  String get pressAgainToDelete => 'press again to delete';

  @override
  String get profileTileOrder => 'account achievements friends plus themes';

  @override
  String get profile => 'profile';

  @override
  String get profileSubtitle => 'update how your name appears in your profile';

  @override
  String get reason => 'reason';

  @override
  String get remove => 'remove';

  @override
  String removeFriendQuestion(String displayName) {
    return 'remove $displayName from your friends list?';
  }

  @override
  String get removeFriend => 'remove friend';

  @override
  String get reportPlayer => 'report player';

  @override
  String get reportSubmitted => 'report submitted';

  @override
  String get reportSubmittedUnableRemoveFriend =>
      'report submitted - unable to remove friend';

  @override
  String get resetPassword => 'reset password';

  @override
  String get share => 'share';

  @override
  String get shareInvitePrompt =>
      'share this QR code or link to invite a friend';

  @override
  String get shareUnavailableBuild => 'share is unavailable on this build';

  @override
  String get signIn => 'sign in';

  @override
  String get signInAgainBeforeDeleting =>
      'sign in again before deleting your account';

  @override
  String get signInMethodNotEnabled => 'this sign-in method is not enabled';

  @override
  String get signInSubtitle => 'sign in with your email and password';

  @override
  String get signOut => 'sign out';

  @override
  String get guestRankTitle => 'see where you rank';

  @override
  String get guestRankDescription =>
      'create a free account to compete with players across the world';

  @override
  String get signUp => 'sign up';

  @override
  String get signUpToCompete => ' to compete with your friends';

  @override
  String solvedNodes(int nodeCount) {
    return 'graph $nodeCount solved';
  }

  @override
  String get start => 'start';

  @override
  String get submit => 'submit';

  @override
  String get thisPlayer => 'this player';

  @override
  String get tooManyAttempts => 'too many attempts - try again later';

  @override
  String get unableAuthenticateRightNow => 'unable to authenticate right now';

  @override
  String get unableCreateAccountRightNow =>
      'unable to create account right now';

  @override
  String get unableCreateProfileRightNow =>
      'unable to create your profile right now';

  @override
  String get unableDeleteAccountRightNow =>
      'unable to delete your account right now';

  @override
  String get unableDeleteProfileRightNow =>
      'unable to delete your profile right now';

  @override
  String get unableLoadFriendsLeaderboard =>
      'unable to load friends leaderboard right now';

  @override
  String get unableLoadGlobalLeaderboard =>
      'unable to load global leaderboard right now';

  @override
  String get unableSendResetEmailRightNow =>
      'unable to send reset email right now';

  @override
  String get unableSubmitReportRightNow => 'unable to submit report right now';

  @override
  String get unableUpdateHiddenNames => 'unable to update hidden names';

  @override
  String get unableCreateAccountNoUser => 'unable to create account right now';

  @override
  String get unhideUserName => 'unhide user name';

  @override
  String get you => 'you';

  @override
  String get youAndYourFriends => 'you and your friends';

  @override
  String get youAlreadyReportedPlayer => 'you already reported this player';

  @override
  String get youCantAddYourself => 'you can\'t add yourself';

  @override
  String get yourGlobalPosition => 'your global position';

  @override
  String get yourNewFriend => 'your new friend';

  @override
  String get friendAlreadyInList => 'this friend is already in your list';

  @override
  String get friendInviteNoLongerValid =>
      'that friend invite is no longer valid';

  @override
  String get about => 'about';

  @override
  String get aboutPlanarityTitle => 'what is planarity';

  @override
  String get aboutDefinitions => 'definitions';

  @override
  String get aboutGraphTerm => 'graph';

  @override
  String get aboutGraphDefinition =>
      'a set of vertices together with a set of edges between them';

  @override
  String get aboutVertexTerm => 'vertex';

  @override
  String get aboutVertexDefinition =>
      'one of the objects we choose to represent as a dot';

  @override
  String get aboutEdgeTerm => 'edge';

  @override
  String get aboutEdgeDefinition =>
      'an unordered pair of distinct vertices which we choose to represent as a line segment';

  @override
  String get aboutPlanarityTerm => 'planarity';

  @override
  String get aboutPlanarityDefinition =>
      'the ability to draw a graph in the plane with vertices at distinct points and edges that meet only at shared endpoints and never pass through another vertex';

  @override
  String get aboutSharedVertex => 'shared endpoint';

  @override
  String get aboutCrossing => 'edge crossing';

  @override
  String get aboutPlanarTitle => 'a cycle is planar';

  @override
  String get aboutPlanarDescription =>
      'a cycle follows at least three edges back to its first vertex without repeating any other vertex. put its vertices in order around a polygon and draw its edges along the sides. no edges cross. the square shows this for four vertices.';

  @override
  String get aboutSquare => 'a drawing with no crossings';

  @override
  String get aboutPractice => 'drag the vertices to untangle the same graph';

  @override
  String get aboutNoCrossings => 'no crossings';

  @override
  String get aboutCrossingsRemain => 'crossings remain';

  @override
  String get aboutSeparateVertices => 'separate overlapping vertices and edges';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'vertex $numberString';
  }

  @override
  String get aboutVertexHint => 'use the arrow keys to move this vertex';

  @override
  String get aboutStartPolygon => 'join neighbors around a polygon';

  @override
  String get aboutKeepEdge => 'keep an edge that does not cross another';

  @override
  String get aboutRejectEdge => 'leave out an edge that crosses another';

  @override
  String get aboutGenerationTitle => 'how the game builds planar graphs';

  @override
  String get aboutGenerationStart =>
      'start with the vertices around a convex polygon such as a square. join neighbors along the sides to get a drawing with no crossings.';

  @override
  String get aboutGenerationRule =>
      'then try adding diagonals. two diagonals with no shared endpoint cross exactly when their endpoints alternate around the polygon. the game uses this rule to skip any diagonal that would cross an edge it already kept.';

  @override
  String get aboutPuzzleDescription =>
      'each added edge keeps the drawing free of crossings so the finished graph is planar. the game then scatters the vertices without changing the edges. the original arrangement still works.\n\nthe first three levels start with a dot, a single edge and a triangle. each already has a drawing with no crossings.';

  @override
  String get aboutImpossibleTitle => 'some graphs are not planar';

  @override
  String get aboutImpossibleDescription =>
      'split six vertices into two groups of three. join every vertex in one group to every vertex in the other. this gives nine edges. the graph is not planar.';

  @override
  String get aboutWhy => 'proof';

  @override
  String get aboutImpossibleProof =>
      'suppose the graph had a drawing with no crossings. euler’s formula says that six vertices and nine edges in this connected graph give five faces including the outside.\n\nevery edge lies on a cycle and every cycle alternates between the two groups. so each face needs at least four edge sides and five faces need at least twenty. but each edge supplies two sides and nine edges supply only eighteen. this is a contradiction.';

  @override
  String get goal => 'goal';

  @override
  String get goalDescription =>
      'solve as many graphs as you can each day with as few moves as possible';

  @override
  String get aboutPuzzleTitle => 'why every planar graph is solvable';

  @override
  String get aboutSolutionDescription =>
      'a planar drawing can use curved edges. the game uses straight ones. the theorem of fáry says every finite simple planar graph also has a drawing with straight edges and no crossings.\n\nscale that drawing to fit the board and move each vertex to its place. the same edges now have no crossings so the puzzle is solved.';

  @override
  String get planarGraphDescription =>
      'every graph in planarity is solvable because it\'s a planar graph. a planar graph is a graph that can be drawn on a flat surface so that no edges cross, except where they meet at shared vertices.';

  @override
  String get reportReasonInappropriateDisplayName =>
      'inappropriate display name';

  @override
  String get reportReasonAbuse => 'abuse or harassment';

  @override
  String get reportReasonImpersonation => 'impersonation';

  @override
  String get reportReasonSpam => 'spam or scam';

  @override
  String get reportReasonOther => 'other';

  @override
  String nodesCount(int count) {
    return '$count nodes';
  }

  @override
  String movesCount(int count) {
    return '$count moves';
  }

  @override
  String scoreValue(int score) {
    return 'score $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'graph $level, unsolved, play';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'graph $level, solved in $moves moves, score $score, replay';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'graph $level, blocked';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'graph $level, replay in progress, continue';
  }

  @override
  String get replay => 'replay';

  @override
  String replayGraphQuestion(int level) {
    return 'replay graph $level';
  }

  @override
  String get replayWarning =>
      'until solved - score will reset to 0 and higher graphs will be locked';

  @override
  String get resetAndReplay => 'reset and replay';

  @override
  String get unableSaveProgress => 'unable to save progress right now';

  @override
  String get saveYourProgress => 'save your progress';

  @override
  String get saveProgressDescription =>
      'sign up for free to keep today\'s graphs and achievements across devices.';

  @override
  String get achievements => 'achievements';

  @override
  String get achievementFirstStepTitle => 'first step';

  @override
  String get achievementFirstStepDescription => 'solve your first graph';

  @override
  String get achievementPracticeTitle => 'practice';

  @override
  String get achievementPracticeDescription => 'solve 8 graphs';

  @override
  String get achievementPersistenceTitle => 'persistence';

  @override
  String get achievementPersistenceDescription => 'solve 16 graphs';

  @override
  String get achievementDedicationTitle => 'dedication';

  @override
  String get achievementDedicationDescription => 'solve 32 graphs';

  @override
  String get achievementPlanarityTitle => 'planarity';

  @override
  String get achievementPlanarityDescription => 'solve 64 graphs';

  @override
  String get achievementEfficientTitle => 'efficient';

  @override
  String get achievementEfficientDescription =>
      'solve a graph with at least 2 moves remaining';

  @override
  String get achievementPreciseTitle => 'precise';

  @override
  String get achievementPreciseDescription =>
      'solve a graph with at least 4 moves remaining';

  @override
  String get achievementOptimalTitle => 'optimal';

  @override
  String get achievementOptimalDescription =>
      'solve a graph with the maximum possible moves remaining';

  @override
  String get achievementCloseCallTitle => 'close call';

  @override
  String get achievementCloseCallDescription =>
      'solve a graph with no moves remaining';

  @override
  String get achievementSecondAttemptTitle => 'second attempt';

  @override
  String get achievementSecondAttemptDescription => 'replay a solved graph';

  @override
  String get achievementImprovementTitle => 'improvement';

  @override
  String get achievementImprovementDescription =>
      'beat your previous score on a replay';

  @override
  String get achievementRedemptionTitle => 'redemption';

  @override
  String get achievementRedemptionDescription =>
      'earn a nonzero score on a replay of a graph previously scored 0';

  @override
  String get achievementPerfectedTitle => 'perfected';

  @override
  String get achievementPerfectedDescription =>
      'improve a solved graph to its maximum possible score on a replay';

  @override
  String get unableLoadProfile => 'unable to load your profile right now';

  @override
  String get unableShareRightNow => 'unable to share right now';

  @override
  String get restart => 'restart';

  @override
  String get tutorialNodeInstruction => 'this is a node drag it anywhere';

  @override
  String get tutorialEdgesInstruction =>
      'nodes are connected by edges edges stay attached';

  @override
  String get tutorialSolvedInstruction =>
      'a graph is solved when no edges cross this one is already solved';
}
