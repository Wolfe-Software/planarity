// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get themes => 'থিম';

  @override
  String get shopThemes => 'থিমের দোকান';

  @override
  String get themeDynamic => 'স্বয়ংক্রিয়';

  @override
  String get themeLight => 'হালকা';

  @override
  String get themeDark => 'গাঢ়';

  @override
  String get themeBlueprint => 'নীলনকশা';

  @override
  String get plusUpgrade => 'planarity+-এ আপগ্রেড করুন';

  @override
  String get plusStatus => 'স্থিতি';

  @override
  String get plusActive => 'সক্রিয়';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => 'নিষ্ক্রিয়';

  @override
  String get plusCancel => 'planarity+ বাতিল করুন';

  @override
  String plusRenewsOn(String date) {
    return '$date তারিখে নবায়ন হবে';
  }

  @override
  String plusAccessEndsOn(String date) {
    return '$date তারিখে অ্যাক্সেস শেষ হবে';
  }

  @override
  String get plusBillingIssue => 'অ্যাপ স্টোরে আপনার বিলিং তথ্য যাচাই করুন';

  @override
  String get plusBillingDetails => 'বিলিং তথ্য অ্যাপ স্টোরে দেখুন';

  @override
  String get plusManage => 'সাবস্ক্রিপশন পরিচালনা করুন';

  @override
  String get plusAppStore => 'অ্যাপ স্টোর';

  @override
  String get plusIncluded => 'planarity+ এ যা আছে';

  @override
  String get plusAdFree => 'বিজ্ঞাপন ছাড়া খেলা';

  @override
  String get plusBrowseThemes => 'অন্তর্ভুক্ত সব থিম দেখুন';

  @override
  String get plusAfterCancel => 'বাতিল করলে';

  @override
  String get plusAfterCancelDescription =>
      'সুবিধাগুলো সাধারণত বর্তমান সাবস্ক্রিপশনের মেয়াদ শেষ হওয়া পর্যন্ত থাকে। এরপর শুধু planarity+ দিয়ে পাওয়া থিমগুলো আর ব্যবহার করা যাবে না। আলাদাভাবে কেনা থিমগুলো আপনারই থাকবে।';

  @override
  String get plusStoreUnavailable => 'ios অ্যাপে planarity+ সাবস্ক্রাইব করুন';

  @override
  String get plusManagementUnavailable => 'সাবস্ক্রিপশনের সেটিংস খোলা যায়নি';

  @override
  String get purchaseRestore => 'কেনাকাটা পুনরুদ্ধার করুন';

  @override
  String get purchaseRestored => 'কেনাকাটা পুনরুদ্ধার করা হয়েছে';

  @override
  String get purchaseNothingToRestore =>
      'এই অ্যাকাউন্টে পুনরুদ্ধার করার মতো কোনো কেনাকাটা নেই';

  @override
  String get purchaseRestoreFailed =>
      'কেনাকাটা পুনরুদ্ধার করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get purchaseUnavailable => 'এখন কেনাকাটা করা যাচ্ছে না।';

  @override
  String get purchaseMonthly => 'মাসিক';

  @override
  String get purchaseAnnual => 'বার্ষিক';

  @override
  String get purchaseLifetime => 'আজীবন · একবারের কেনাকাটা';

  @override
  String get purchaseWebRecurring =>
      'বাতিল না করলে সাবস্ক্রিপশন স্বয়ংক্রিয়ভাবে নবায়ন হয়। ওয়েব সাবস্ক্রিপশন বিলিং পোর্টালে পরিচালনা করুন।';

  @override
  String get purchaseWebTheme => 'থিম একবার কিনে রেখে দিন।';

  @override
  String get purchaseWebMemberTheme =>
      'planarity+ দামে থিম কিনুন এবং planarity+ ছাড়াও সেগুলো রেখে দিন।';

  @override
  String purchaseRegularPrice(String price) {
    return 'সাধারণ দাম: $price';
  }

  @override
  String get purchasePending =>
      'আপনার কেনাকাটা নিশ্চিত করা হচ্ছে। কিছুক্ষণ পর আবার দেখুন।';

  @override
  String get purchaseRetry => 'আবার চেষ্টা করুন';

  @override
  String get membershipChecking => 'অ্যাক্সেস যাচাই করা হচ্ছে…';

  @override
  String get membershipUnavailable => 'অ্যাক্সেস যাচাই করা যায়নি';

  @override
  String get plusWebBillingIssue => 'বিলিং পোর্টালে পেমেন্টের তথ্য দেখুন';

  @override
  String get plusWebBillingDetails =>
      'সাবস্ক্রিপশনের তথ্য বিলিং পোর্টালে দেখুন';

  @override
  String get plusWebPortal => 'ওয়েব বিলিং পোর্টাল';

  @override
  String get plusWebPortalEmail =>
      'planarity+ সাবস্ক্রিপশন পরিচালনা করতে সাবস্ক্রিপশন ইমেলে থাকা বিলিং পোর্টালের লিঙ্ক খুলুন।';

  @override
  String get blueprintBuy => 'থিমটি কিনুন';

  @override
  String get blueprintOwned => 'কেনা হয়েছে';

  @override
  String get blueprintIncluded => 'planarity+-এ অন্তর্ভুক্ত';

  @override
  String get blueprintPurchaseOnIos => 'iOS-এ কেনা যায়';

  @override
  String get themeChristmasTree => 'ক্রিসমাস ট্রি';

  @override
  String get themeConstellation => 'নক্ষত্রমণ্ডল';

  @override
  String get themeKnot => 'গিঁট';

  @override
  String remainingMovesSemantics(int count) {
    return 'বাকি চাল: $count';
  }

  @override
  String get selectedTheme => 'নির্বাচিত থিম';

  @override
  String currentTheme(String themeName) {
    return 'বর্তমান থিম: $themeName';
  }

  @override
  String get account => 'অ্যাকাউন্ট';

  @override
  String get accountSettings => 'অ্যাকাউন্ট সেটিংস';

  @override
  String get accountDeleted => 'অ্যাকাউন্ট মুছে ফেলা হয়েছে';

  @override
  String get accountExistsSignInInstead => 'অ্যাকাউন্ট আছে - সাইন ইন করুন';

  @override
  String addedFriend(String friendName) {
    return '$friendName যোগ করা হয়েছে';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return '$inviterName কে আপনার বন্ধু তালিকায় যোগ করবেন?';
  }

  @override
  String get addFriend => 'বন্ধু যোগ করুন';

  @override
  String get alreadySignedUp => 'আগেই সাইন আপ করেছেন?';

  @override
  String get anonymousPlayer => 'বেনামী খেলোয়াড়';

  @override
  String get appleSignInUnavailablePlatform =>
      'অ্যাপল সাইন-ইন এই প্ল্যাটফর্মে উপলব্ধ নয়';

  @override
  String get appleSignInUnavailableRightNow => 'অ্যাপল সাইন-ইন এখন উপলব্ধ নয়';

  @override
  String get authConfigurationInvalid =>
      'এই অ্যাপের জন্য প্রমাণীকরণ কনফিগারেশন অবৈধ';

  @override
  String get authConfigurationMissing => 'প্রমাণ কনফিগারেশন অনুপস্থিত';

  @override
  String get back => 'ফিরে যান';

  @override
  String get cancel => 'বাতিল';

  @override
  String get continueLabel => 'চালিয়ে যান';

  @override
  String continueWithScore(int totalScore) {
    return 'চালিয়ে যান - $totalScore';
  }

  @override
  String get continueWithApple => 'অ্যাপলের সাথে চালিয়ে যান';

  @override
  String get continueWithGoogle => 'Google এর সাথে চালিয়ে যান';

  @override
  String get copyInviteLink => 'আমন্ত্রণ লিঙ্ক কপি করুন';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle =>
      'আপনার ইমেল এবং পাসওয়ার্ড দিয়ে একটি অ্যাকাউন্ট তৈরি করুন।';

  @override
  String get dailyGraphPuzzle => 'দৈনিক গ্রাফ ধাঁধা';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return '$moveCount চালে গ্রাফটি খুলুন';
  }

  @override
  String get levelSubtitleNoCrossings => 'সব ক্রসিং সরিয়ে দিন';

  @override
  String get levelSubtitleKeepStreak => 'ধারাবাহিকতা চালিয়ে যান';

  @override
  String get levelSubtitlePerfectSolve => 'নিখুঁত সমাধানের চেষ্টা করুন';

  @override
  String get dailyScore => 'দৈনিক স্কোর';

  @override
  String get decline => 'হ্রাস';

  @override
  String get deleteAccount => 'অ্যাকাউন্ট মুছুন';

  @override
  String get details => 'বিস্তারিত';

  @override
  String get detailsTooLong => 'বিবরণ 1000 অক্ষর বা তার কম হতে হবে';

  @override
  String get displayName => 'প্রদর্শনের নাম';

  @override
  String get downloadOnAppStore => 'App Store থেকে ডাউনলোড করুন';

  @override
  String get androidTesterBannerTitle => 'প্ল্যানারিটি অ্যান্ড্রয়েডে আসছে';

  @override
  String get androidTesterBannerBody =>
      'প্রথম দিকের একজন পরীক্ষক হয়ে সাহায্য করুন';

  @override
  String get androidTesterBannerJoin => 'যোগ দিন';

  @override
  String get email => 'ইমেল';

  @override
  String get enterEmailAndPassword => 'ইমেইল এবং পাসওয়ার্ড লিখুন';

  @override
  String get enterEmailFirst => 'প্রথমে আপনার ইমেইল লিখুন';

  @override
  String get enterValidEmail => 'একটি বৈধ ইমেইল লিখুন';

  @override
  String failedNodes(int nodeCount) {
    return 'গ্রাফ $nodeCount ব্যর্থ';
  }

  @override
  String get friendInvite => 'বন্ধু আমন্ত্রণ';

  @override
  String get friends => 'বন্ধু';

  @override
  String get global => 'বিশ্বব্যাপী';

  @override
  String get globalSnapshot => 'বিশ্বব্যাপী স্ন্যাপশট';

  @override
  String get globalTopScore => 'বিশ্বব্যাপী শীর্ষ স্কোর';

  @override
  String get googleSignInUnavailablePlatform =>
      'এই প্ল্যাটফর্মে google সাইন-ইন উপলব্ধ নেই৷';

  @override
  String get googleSignInNotConfigured =>
      'এই অ্যাপের জন্য google সাইন-ইন কনফিগার করা নেই';

  @override
  String get googleSignInNotConfiguredIos =>
      'এই iOS অ্যাপের জন্য google সাইন-ইন কনফিগার করা নেই';

  @override
  String get home => 'হোম';

  @override
  String get hideUserName => 'ব্যবহারকারীর নাম লুকান';

  @override
  String get ifEmailExistsResetLink =>
      'যদি সেই ইমেলটি বিদ্যমান থাকে, আমরা একটি রিসেট লিঙ্ক পাঠিয়েছি';

  @override
  String get invalidEmailOrPassword => 'অবৈধ ইমেল বা পাসওয়ার্ড';

  @override
  String get invalidNameTrySomethingElse => 'অবৈধ নাম - অন্য কিছু চেষ্টা করুন';

  @override
  String get invite => 'আমন্ত্রণ';

  @override
  String get inviteLinkCopied => 'আমন্ত্রণ লিঙ্ক কপি করা হয়েছে';

  @override
  String get leaderboard => 'লিডারবোর্ড';

  @override
  String get lifetimeScore => 'আজীবন স্কোর';

  @override
  String lifetimeScoreValue(int score) {
    return 'মোট স্কোর $score';
  }

  @override
  String get locked => 'তালাবদ্ধ';

  @override
  String get macosKeychainNotConfigured =>
      'macos কীচেন অ্যাক্সেস কনফিগার করা নেই';

  @override
  String get moreOptions => 'আরও বিকল্প';

  @override
  String get networkErrorCheckConnection =>
      'নেটওয়ার্ক ত্রুটি - আপনার সংযোগ পরীক্ষা করুন';

  @override
  String get newHere => 'এখানে নতুন?';

  @override
  String get noFriendsYet => 'আপনি এখনও কোনো বন্ধু যোগ করেননি';

  @override
  String get noFriendsLeaderboard =>
      'আপনি এখনও কোনো বন্ধু যোগ করেননি - কাউকে আমন্ত্রণ জানাতে আপনার প্রোফাইল খুলুন৷';

  @override
  String get noGlobalScoresYet => 'এখনও কোনো বিশ্বব্যাপী স্কোর নেই';

  @override
  String get originalByJohnTantalo => 'জন তান্টালো দ্বারা মূল';

  @override
  String get password => 'পাসওয়ার্ড';

  @override
  String get passwordMinLength => 'পাসওয়ার্ড কমপক্ষে 6 অক্ষরের হতে হবে';

  @override
  String get passwordTooWeak => 'পাসওয়ার্ড খুব দুর্বল';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'গোপনীয়তার বিকল্প';

  @override
  String get rankingUpdate => 'র‍্যাঙ্কিং আপডেট';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'আপনি $dateString তারিখে বিশ্বব্যাপী #$globalRank স্থান অর্জন করেছেন';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'আপনি $dateString তারিখে বন্ধুদের মধ্যে #$friendRank এবং বিশ্বব্যাপী #$globalRank স্থান অর্জন করেছেন';
  }

  @override
  String get planarGraphWikipedia => 'উইকিপিডিয়া: প্ল্যানার গ্রাফ';

  @override
  String get pressAgainToDelete => 'মুছে ফেলার জন্য আবার টিপুন';

  @override
  String get profileTileOrder => 'achievements account themes friends plus';

  @override
  String get profile => 'প্রোফাইল';

  @override
  String get profileSubtitle =>
      'আপনার প্রোফাইলে আপনার নাম কীভাবে প্রদর্শিত হবে তা আপডেট করুন';

  @override
  String get reason => 'কারণ';

  @override
  String get remove => 'সরান';

  @override
  String removeFriendQuestion(String displayName) {
    return '$displayName কে আপনার বন্ধু তালিকা থেকে সরাবেন?';
  }

  @override
  String get removeFriend => 'বন্ধুকে সরিয়ে দাও';

  @override
  String get reportPlayer => 'রিপোর্ট প্লেয়ার';

  @override
  String get reportSubmitted => 'প্রতিবেদন জমা';

  @override
  String get reportSubmittedUnableRemoveFriend =>
      'রিপোর্ট জমা - বন্ধু অপসারণ করতে অক্ষম';

  @override
  String get resetPassword => 'পাসওয়ার্ড রিসেট করুন';

  @override
  String get share => 'শেয়ার';

  @override
  String get shareInvitePrompt =>
      'বন্ধুকে আমন্ত্রণ জানাতে এই QR কোড বা লিঙ্কটি শেয়ার করুন';

  @override
  String get shareUnavailableBuild => 'শেয়ার এই বিল্ডে অনুপলব্ধ';

  @override
  String get signIn => 'সাইন ইন';

  @override
  String get signInAgainBeforeDeleting =>
      'আপনার অ্যাকাউন্ট মুছে ফেলার আগে আবার সাইন ইন করুন';

  @override
  String get signInMethodNotEnabled => 'এই সাইন-ইন পদ্ধতি সক্রিয় করা নেই';

  @override
  String get signInSubtitle => 'আপনার ইমেইল এবং পাসওয়ার্ড দিয়ে সাইন ইন করুন';

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get guestRankTitle => 'র‍্যাঙ্কিংয়ে আপনার অবস্থান দেখুন';

  @override
  String get guestRankDescription =>
      'বিশ্বজুড়ে খেলোয়াড়দের সঙ্গে প্রতিযোগিতা করতে একটি বিনামূল্যের অ্যাকাউন্ট তৈরি করুন';

  @override
  String get signUp => 'সাইন আপ';

  @override
  String get signUpToCompete => ' আপনার বন্ধুদের সাথে প্রতিযোগিতা করতে';

  @override
  String solvedNodes(int nodeCount) {
    return 'গ্রাফ $nodeCount সমাধান হয়েছে';
  }

  @override
  String get start => 'শুরু';

  @override
  String get submit => 'জমা দিন';

  @override
  String get thisPlayer => 'এই খেলোয়াড়';

  @override
  String get tooManyAttempts => 'অনেক বেশি প্রচেষ্টা - পরে আবার চেষ্টা করুন';

  @override
  String get unableAuthenticateRightNow => 'এই মুহূর্তে প্রমাণীকরণ করতে অক্ষম';

  @override
  String get unableCreateAccountRightNow =>
      'এই মুহূর্তে অ্যাকাউন্ট তৈরি করতে অক্ষম';

  @override
  String get unableCreateProfileRightNow =>
      'এই মুহূর্তে আপনার প্রোফাইল তৈরি করতে অক্ষম';

  @override
  String get unableDeleteAccountRightNow =>
      'এই মুহূর্তে আপনার অ্যাকাউন্ট মুছে ফেলতে অক্ষম';

  @override
  String get unableDeleteProfileRightNow =>
      'এই মুহূর্তে আপনার প্রোফাইল মুছে ফেলতে অক্ষম';

  @override
  String get unableLoadFriendsLeaderboard =>
      'এই মুহূর্তে বন্ধুদের লিডারবোর্ড লোড করতে অক্ষম৷';

  @override
  String get unableLoadGlobalLeaderboard =>
      'এই মুহূর্তে গ্লোবাল লিডারবোর্ড লোড করতে অক্ষম৷';

  @override
  String get unableSendResetEmailRightNow =>
      'এই মুহূর্তে রিসেট ইমেল পাঠাতে অক্ষম';

  @override
  String get unableSubmitReportRightNow => 'এই মুহূর্তে রিপোর্ট জমা দিতে অক্ষম';

  @override
  String get unableUpdateHiddenNames => 'লুকানো নাম আপডেট করতে অক্ষম';

  @override
  String get unableCreateAccountNoUser =>
      'এই মুহূর্তে অ্যাকাউন্ট তৈরি করতে অক্ষম';

  @override
  String get unhideUserName => 'ব্যবহারকারীর নাম লুকান';

  @override
  String get you => 'আপনি';

  @override
  String get youAndYourFriends => 'আপনি এবং আপনার বন্ধুরা';

  @override
  String get youAlreadyReportedPlayer => 'আপনি ইতিমধ্যে এই প্লেয়ার রিপোর্ট';

  @override
  String get youCantAddYourself => 'আপনি নিজেকে যোগ করতে পারবেন না';

  @override
  String get yourGlobalPosition => 'আপনার বিশ্বব্যাপী অবস্থান';

  @override
  String get yourNewFriend => 'আপনার নতুন বন্ধু';

  @override
  String get friendAlreadyInList => 'এই বন্ধু ইতিমধ্যে আপনার তালিকায় আছে';

  @override
  String get friendInviteNoLongerValid => 'সেই বন্ধুর আমন্ত্রণটি আর বৈধ নয়';

  @override
  String get about => 'সম্পর্কে';

  @override
  String get aboutPlanarityTitle => 'গ্রাফের সমতলীয়তা কী';

  @override
  String get aboutDefinitions => 'সংজ্ঞা';

  @override
  String get aboutGraphTerm => 'গ্রাফ';

  @override
  String get aboutGraphDefinition =>
      'শীর্ষবিন্দুর একটি সেট এবং সেই শীর্ষবিন্দুগুলোর মধ্যকার ধারের একটি সেট';

  @override
  String get aboutVertexTerm => 'শীর্ষবিন্দু';

  @override
  String get aboutVertexDefinition =>
      'যেসব বস্তুকে বিন্দু দিয়ে দেখানোর জন্য বেছে নিই সেগুলোর একটি';

  @override
  String get aboutEdgeTerm => 'ধার';

  @override
  String get aboutEdgeDefinition =>
      'দুটি আলাদা শীর্ষবিন্দুর একটি জোড়া, যেখানে ক্রমের গুরুত্ব নেই এবং যেটিকে আমরা রেখাংশ দিয়ে দেখানোর জন্য বেছে নিই';

  @override
  String get aboutPlanarityTerm => 'সমতলীয়তা';

  @override
  String get aboutPlanarityDefinition =>
      'গ্রাফকে সমতলে এমনভাবে আঁকার সামর্থ্য যাতে প্রতিটি শীর্ষবিন্দু আলাদা জায়গায় থাকে এবং ধারগুলো শুধু অভিন্ন প্রান্তবিন্দুতে মেলে ও অন্য কোনো শীর্ষবিন্দুর মধ্য দিয়ে যায় না';

  @override
  String get aboutSharedVertex => 'সাধারণ প্রান্তবিন্দু';

  @override
  String get aboutCrossing => 'ধারের ছেদ';

  @override
  String get aboutPlanarTitle => 'চক্র সমতলীয়';

  @override
  String get aboutPlanarDescription =>
      'একটি চক্র অন্তত তিনটি ধার ধরে চলে অন্য কোনো শীর্ষবিন্দু না ঘুরে আবার প্রথম শীর্ষবিন্দুতে ফেরে। শীর্ষবিন্দুগুলো একটি বহুভুজের চারপাশে ক্রমে বসিয়ে তার বাহু বরাবর ধার আঁকুন। কোনো ছেদ হবে না। বর্গটি চারটি শীর্ষবিন্দুর উদাহরণ।';

  @override
  String get aboutSquare => 'ছেদহীন একটি আঁকা';

  @override
  String get aboutPractice => 'একই গ্রাফের জট খুলতে শীর্ষবিন্দুগুলো টানুন';

  @override
  String get aboutNoCrossings => 'কোনো ছেদ নেই';

  @override
  String get aboutCrossingsRemain => 'এখনও ছেদ আছে';

  @override
  String get aboutSeparateVertices =>
      'ওপর ওপর থাকা শীর্ষবিন্দু ও ধার আলাদা করুন';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'শীর্ষবিন্দু $numberString';
  }

  @override
  String get aboutVertexHint =>
      'এই শীর্ষবিন্দু সরাতে তিরচিহ্নের কী ব্যবহার করুন';

  @override
  String get aboutStartPolygon =>
      'বহুভুজের চারপাশে পাশের শীর্ষবিন্দুগুলো যুক্ত করুন';

  @override
  String get aboutKeepEdge => 'অন্য কোনো ধারকে না কাটলে ধারটি রাখুন';

  @override
  String get aboutRejectEdge => 'অন্য ধারকে কাটলে ধারটি বাদ দিন';

  @override
  String get aboutGenerationTitle => 'খেলা যেভাবে সমতলীয় গ্রাফ তৈরি করে';

  @override
  String get aboutGenerationStart =>
      'বর্গের মতো একটি উত্তল বহুভুজের কোণে শীর্ষবিন্দুগুলো রাখি। বহুভুজের বাহু ধরে পাশের শীর্ষবিন্দুগুলো যোগ করলে ছেদহীন চিত্র পাওয়া যায়।';

  @override
  String get aboutGenerationRule =>
      'তারপর কর্ণ যোগ করার চেষ্টা করি। অভিন্ন প্রান্ত নেই এমন দুটি কর্ণ ঠিক তখনই কাটাকাটি করে যখন বহুভুজের চারপাশে তাদের প্রান্তগুলো পালা করে আসে। এই নিয়মে খেলা আগে বেছে নেওয়া কোনো ধারকে কাটবে এমন কর্ণ বাদ দেয়।';

  @override
  String get aboutPuzzleDescription =>
      'প্রতিটি ধার যোগ করার পরেও চিত্রে কোনো ছেদ থাকে না। তাই তৈরি গ্রাফটি সমতলীয়। তারপর খেলা ধার না বদলে শীর্ষবিন্দুগুলো ছড়িয়ে দেয়। আগের বিন্যাস এখনও কাজ করে।\n\nপ্রথম তিনটি স্তর একটি বিন্দু, একটি ধার ও একটি ত্রিভুজ দিয়ে শুরু হয়। তিনটিরই ছেদহীন চিত্র আগে থেকেই আছে।';

  @override
  String get aboutImpossibleTitle => 'কিছু গ্রাফ সমতলীয় নয়';

  @override
  String get aboutImpossibleDescription =>
      'ছয়টি শীর্ষবিন্দুকে তিনটি করে দুই দলে ভাগ করুন। এক দলের প্রতিটি শীর্ষবিন্দুকে অন্য দলের প্রতিটির সঙ্গে যুক্ত করুন। নয়টি ধার হবে। এই গ্রাফটি সমতলীয় নয়।';

  @override
  String get aboutWhy => 'প্রমাণ';

  @override
  String get aboutImpossibleProof =>
      'ধরা যাক গ্রাফটি ছেদহীনভাবে আঁকা যায়। অয়লারের সূত্র অনুযায়ী ছয়টি শীর্ষবিন্দু ও নয়টি ধারবিশিষ্ট এই সংযুক্ত গ্রাফে বাইরেরটিসহ পাঁচটি অঞ্চল হবে।\n\nপ্রতিটি ধার কোনো চক্রে আছে এবং প্রতিটি চক্রে দল দুটি পালা করে আসে। তাই প্রতি অঞ্চলের সীমানায় অন্তত চারটি ধারের পাশ লাগে এবং পাঁচটি অঞ্চলে অন্তত বিশটি লাগে। কিন্তু নয়টি ধারের পাশ মোট আঠারোটি। এটি একটি বিরোধ।';

  @override
  String get goal => 'লক্ষ্য';

  @override
  String get goalDescription =>
      'যতটা সম্ভব কম চাল দিয়ে আপনি প্রতিদিন যত গ্রাফ সমাধান করতে পারেন';

  @override
  String get aboutPuzzleTitle => 'প্রতিটি সমতলীয় গ্রাফের সমাধান কেন আছে';

  @override
  String get aboutSolutionDescription =>
      'সমতল চিত্রে ধার বাঁকা হতে পারে। খেলায় ধার সোজা। ফারির উপপাদ্য বলে প্রতিটি সসীম সরল সমতলীয় গ্রাফকে সোজা ধার দিয়েও ছেদ ছাড়া আঁকা যায়।\n\nচিত্রটির আকার বোর্ডের সঙ্গে মিলিয়ে প্রতিটি শীর্ষবিন্দুকে তার জায়গায় সরাও। একই ধারগুলো আর একে অন্যকে কাটে না তাই ধাঁধার সমাধান হয়ে যায়।';

  @override
  String get planarGraphDescription =>
      'প্ল্যানারিটির প্রতিটি গ্রাফ সমাধানযোগ্য কারণ এটি একটি প্ল্যানার গ্রাফ। একটি প্ল্যানার গ্রাফ হল একটি গ্রাফ যা একটি সমতল পৃষ্ঠে আঁকা যায় যাতে কোন প্রান্ত অতিক্রম না হয়, যেখানে তারা ভাগ করা শীর্ষে মিলিত হয়।';

  @override
  String get reportReasonInappropriateDisplayName => 'অনুপযুক্ত প্রদর্শন নাম';

  @override
  String get reportReasonAbuse => 'অপব্যবহার বা হয়রানি';

  @override
  String get reportReasonImpersonation => 'ছদ্মবেশ ধারণ';

  @override
  String get reportReasonSpam => 'স্প্যাম বা প্রতারণা';

  @override
  String get reportReasonOther => 'অন্যান্য';

  @override
  String nodesCount(int count) {
    return '$countটি নোড';
  }

  @override
  String movesCount(int count) {
    return '$countটি চাল';
  }

  @override
  String scoreValue(int score) {
    return 'স্কোর $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'গ্রাফ $level, সমাধান করা হয়নি, খেলুন';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'গ্রাফ $level, $moves চালে সমাধান করা হয়েছে, স্কোর $score, আবার খেলুন';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'গ্রাফ $level, লক করা আছে';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'গ্রাফ $level, আবার খেলা চলছে, চালিয়ে যান';
  }

  @override
  String get replay => 'আবার খেলুন';

  @override
  String replayGraphQuestion(int level) {
    return 'গ্রাফ $level আবার খেলুন';
  }

  @override
  String get replayWarning =>
      'সমাধান না হওয়া পর্যন্ত - স্কোর 0-তে রিসেট হবে এবং পরবর্তী গ্রাফগুলো লক থাকবে';

  @override
  String get resetAndReplay => 'রিসেট করে আবার খেলুন';

  @override
  String get unableSaveProgress => 'এই মুহূর্তে অগ্রগতি সংরক্ষণ করা যাচ্ছে না';

  @override
  String get saveYourProgress => 'আপনার অগ্রগতি সংরক্ষণ করুন';

  @override
  String get saveProgressDescription =>
      'আজকের গ্রাফ ও অর্জনগুলো সব ডিভাইসে রাখতে বিনামূল্যে সাইন আপ করুন।';

  @override
  String get achievements => 'অর্জন';

  @override
  String get achievementFirstStepTitle => 'প্রথম পদক্ষেপ';

  @override
  String get achievementFirstStepDescription => 'আপনার প্রথম গ্রাফ সমাধান করুন';

  @override
  String get achievementPracticeTitle => 'অনুশীলন';

  @override
  String get achievementPracticeDescription => '8টি গ্রাফ সমাধান করুন';

  @override
  String get achievementPersistenceTitle => 'অধ্যবসায়';

  @override
  String get achievementPersistenceDescription => '16টি গ্রাফ সমাধান করুন';

  @override
  String get achievementDedicationTitle => 'নিষ্ঠা';

  @override
  String get achievementDedicationDescription => '32টি গ্রাফ সমাধান করুন';

  @override
  String get achievementPlanarityTitle => 'প্ল্যানারিটি';

  @override
  String get achievementPlanarityDescription => '64টি গ্রাফ সমাধান করুন';

  @override
  String get achievementEfficientTitle => 'দক্ষ';

  @override
  String get achievementEfficientDescription =>
      'অন্তত 2টি চাল বাকি রেখে একটি গ্রাফ সমাধান করুন';

  @override
  String get achievementPreciseTitle => 'নিখুঁত';

  @override
  String get achievementPreciseDescription =>
      'অন্তত 4টি চাল বাকি রেখে একটি গ্রাফ সমাধান করুন';

  @override
  String get achievementOptimalTitle => 'সর্বোত্তম';

  @override
  String get achievementOptimalDescription =>
      'সর্বোচ্চ সম্ভব চাল বাকি রেখে একটি গ্রাফ সমাধান করুন';

  @override
  String get achievementCloseCallTitle => 'অল্পের জন্য';

  @override
  String get achievementCloseCallDescription =>
      'কোনো চাল বাকি না রেখে একটি গ্রাফ সমাধান করুন';

  @override
  String get achievementSecondAttemptTitle => 'দ্বিতীয় প্রচেষ্টা';

  @override
  String get achievementSecondAttemptDescription =>
      'সমাধান করা একটি গ্রাফ আবার খেলুন';

  @override
  String get achievementImprovementTitle => 'উন্নতি';

  @override
  String get achievementImprovementDescription =>
      'আবার খেলে আপনার আগের স্কোর ছাড়িয়ে যান';

  @override
  String get achievementRedemptionTitle => 'ঘুরে দাঁড়ানো';

  @override
  String get achievementRedemptionDescription =>
      'আগে 0 স্কোর করা গ্রাফ আবার খেলে শূন্যের বেশি স্কোর করুন';

  @override
  String get achievementPerfectedTitle => 'সম্পূর্ণ নিখুঁত';

  @override
  String get achievementPerfectedDescription =>
      'আবার খেলে সমাধান করা একটি গ্রাফের স্কোর সর্বোচ্চ সম্ভব স্কোরে উন্নীত করুন';

  @override
  String get unableLoadProfile =>
      'এই মুহূর্তে আপনার প্রোফাইল লোড করা যাচ্ছে না';

  @override
  String get unableShareRightNow => 'এই মুহূর্তে শেয়ার করা যাচ্ছে না';

  @override
  String get restart => 'আবার শুরু করুন';

  @override
  String get tutorialNodeInstruction =>
      'এটি একটি নোড এটিকে যেকোনো জায়গায় টেনে নিন';

  @override
  String get tutorialEdgesInstruction =>
      'নোডগুলো প্রান্ত দিয়ে যুক্ত থাকে প্রান্তগুলো নোডের সঙ্গে যুক্ত থাকে';

  @override
  String get tutorialSolvedInstruction =>
      'কোনো প্রান্ত পরস্পরকে ছেদ না করলে গ্রাফটি সমাধান হয় এটি ইতিমধ্যেই সমাধান করা';
}
