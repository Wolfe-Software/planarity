// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get themes => 'تھیمز';

  @override
  String get shopThemes => 'تھیمز کی دکان';

  @override
  String get themeDynamic => 'خودکار';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تاریک';

  @override
  String get themeBlueprint => 'نقشہ';

  @override
  String get plusUpgrade => 'planarity+ پر اپ گریڈ کریں';

  @override
  String get plusStatus => 'حالت';

  @override
  String get plusActive => 'فعال';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => 'غیر فعال';

  @override
  String get plusCancel => 'planarity+ منسوخ کریں';

  @override
  String plusRenewsOn(String date) {
    return '$date کو تجدید ہوگی';
  }

  @override
  String plusAccessEndsOn(String date) {
    return '$date کو رسائی ختم ہوگی';
  }

  @override
  String get plusBillingIssue => 'ایپ اسٹور میں اپنی ادائیگی کی تفصیلات دیکھیں';

  @override
  String get plusBillingDetails => 'ادائیگی کی تفصیلات ایپ اسٹور میں دیکھیں';

  @override
  String get plusManage => 'رکنیت کا انتظام کریں';

  @override
  String get plusAppStore => 'ایپ اسٹور';

  @override
  String get plusIncluded => 'planarity+ میں شامل';

  @override
  String get plusAdFree => 'اشتہار کے بغیر کھیلیں';

  @override
  String get plusBrowseThemes => 'تمام شامل تھیمز دیکھیں';

  @override
  String get plusAfterCancel => 'رکنیت منسوخ کرنے پر';

  @override
  String get plusAfterCancelDescription =>
      'فوائد عام طور پر رکنیت کی موجودہ مدت کے اختتام تک جاری رہتے ہیں۔ پھر صرف planarity+ کے ذریعے ملنے والی تھیمز دستیاب نہیں رہتیں۔ الگ سے خریدی گئی تھیمز آپ کی رہیں گی۔';

  @override
  String get plusStoreUnavailable => 'ios ایپ میں planarity+ کی رکنیت لیں';

  @override
  String get plusManagementUnavailable => 'رکنیت کی ترتیبات نہیں کھل سکیں';

  @override
  String get purchaseRestore => 'خریداری بحال کریں';

  @override
  String get purchaseRestored => 'خریداری بحال ہو گئی';

  @override
  String get purchaseNothingToRestore =>
      'اس اکاؤنٹ میں بحال کرنے کے لیے کوئی خریداری نہیں ہے';

  @override
  String get purchaseRestoreFailed =>
      'خریداری بحال نہیں ہو سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get purchaseUnavailable => 'اس وقت خریداری دستیاب نہیں ہے۔';

  @override
  String get purchaseMonthly => 'ماہانہ';

  @override
  String get purchaseAnnual => 'سالانہ';

  @override
  String get purchaseLifetime => 'تاحیات · ایک بار کی خریداری';

  @override
  String get purchaseWebRecurring =>
      'منسوخ کرنے تک رکنیت خودکار طور پر تجدید ہوتی ہے۔ ویب رکنیت کا انتظام بلنگ پورٹل سے کریں۔';

  @override
  String get purchaseWebTheme => 'تھیم ایک بار خریدیں اور اپنے پاس رکھیں۔';

  @override
  String get purchaseWebMemberTheme =>
      'تھیمز planarity+ کی قیمت پر خریدیں اور planarity+ کے بغیر بھی انہیں اپنے پاس رکھیں۔';

  @override
  String purchaseRegularPrice(String price) {
    return 'عام قیمت: $price';
  }

  @override
  String get purchasePending =>
      'آپ کی خریداری کی تصدیق ہو رہی ہے۔ کچھ دیر میں دوبارہ دیکھیں۔';

  @override
  String get purchaseRetry => 'دوبارہ کوشش کریں';

  @override
  String get membershipChecking => 'رسائی کی جانچ ہو رہی ہے…';

  @override
  String get membershipUnavailable => 'رسائی کی جانچ نہیں ہو سکی';

  @override
  String get plusWebBillingIssue =>
      'بلنگ پورٹل میں اپنی ادائیگی کی تفصیلات دیکھیں';

  @override
  String get plusWebBillingDetails => 'رکنیت کی تفصیلات بلنگ پورٹل میں دیکھیں';

  @override
  String get plusWebPortal => 'ویب بلنگ پورٹل';

  @override
  String get plusWebPortalEmail =>
      'اپنی planarity+ رکنیت کا انتظام کرنے کے لیے رکنیت کی ای میل میں بلنگ پورٹل کا لنک کھولیں۔';

  @override
  String get blueprintBuy => 'تھیم خریدیں';

  @override
  String get blueprintOwned => 'خریدا گیا';

  @override
  String get blueprintIncluded => 'planarity+ میں شامل';

  @override
  String get blueprintPurchaseOnIos => 'iOS پر خریداری کے لیے دستیاب';

  @override
  String get themeChristmasTree => 'کرسمس ٹری';

  @override
  String get themeConstellation => 'ستاروں کا جھرمٹ';

  @override
  String get themeKnot => 'گرہ';

  @override
  String remainingMovesSemantics(int count) {
    return 'باقی چالیں: $count';
  }

  @override
  String get selectedTheme => 'منتخب تھیم';

  @override
  String currentTheme(String themeName) {
    return 'موجودہ تھیم: $themeName';
  }

  @override
  String get account => 'اکاؤنٹ';

  @override
  String get accountSettings => 'اکاؤنٹ کی ترتیبات';

  @override
  String get accountDeleted => 'اکاؤنٹ حذف کر دیا گیا';

  @override
  String get accountExistsSignInInstead =>
      'اکاؤنٹ موجود ہے - اس کے بجائے سائن ان کریں';

  @override
  String addedFriend(String friendName) {
    return '$friendName کو شامل کر دیا گیا';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return 'کیا $inviterName کو اپنی دوستوں کی فہرست میں شامل کریں؟';
  }

  @override
  String get addFriend => 'دوست کا ا ضافہ کریں';

  @override
  String get alreadySignedUp => 'پہلے ہی سائن اپ کر چکے ہیں ؟';

  @override
  String get anonymousPlayer => 'گمنام کھلاڑی';

  @override
  String get appleSignInUnavailablePlatform =>
      'ایپل سائن ان اس پلیٹ فارم پر دستیاب نہیں ہے';

  @override
  String get appleSignInUnavailableRightNow =>
      'ایپل سائن ان ابھی دستیاب نہیں ہے';

  @override
  String get authConfigurationInvalid => 'اس ایپ کے لیے AUTH کنفیگریشن غلط ہے';

  @override
  String get authConfigurationMissing => 'aUTH کنفیگریشن موجود نہیں ہے';

  @override
  String get back => 'واپس';

  @override
  String get cancel => 'منسوخ';

  @override
  String get continueLabel => 'جاری رکھیں';

  @override
  String continueWithScore(int totalScore) {
    return 'جاری رکھیں - $totalScore';
  }

  @override
  String get continueWithApple => 'apple کے ساتھ جاری رکھیں';

  @override
  String get continueWithGoogle => 'گوگل کے ساتھ جاری رکھیں';

  @override
  String get copyInviteLink => 'دعوت نامہ کا لنک کاپی کریں';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle =>
      'اپنے ای میل اور پاس ورڈ کے ساتھ ایک اکاؤنٹ بنائیں ۔';

  @override
  String get dailyGraphPuzzle => 'روزانہ گراف پہیلی';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return 'گراف کو $moveCount چالوں میں سلجھائیں';
  }

  @override
  String get levelSubtitleNoCrossings => 'تمام کراسنگ ختم کریں';

  @override
  String get levelSubtitleKeepStreak => 'سلسلہ جاری رکھیں';

  @override
  String get levelSubtitlePerfectSolve => 'بہترین حل کی کوشش کریں';

  @override
  String get dailyScore => 'روزانہ اسکور';

  @override
  String get decline => 'مسترد کرنا';

  @override
  String get deleteAccount => 'اکاؤنٹ حذف کریں';

  @override
  String get details => 'تفصیلات';

  @override
  String get detailsTooLong => 'تفصیلات 1000 حروف یا اس سے کم ہونی چاہئیں';

  @override
  String get displayName => 'ڈسپلے نام';

  @override
  String get downloadOnAppStore => 'App Store سے ڈاؤن لوڈ کریں';

  @override
  String get androidTesterBannerTitle => 'پلینیرٹی اینڈرائیڈ پر آ رہی ہے';

  @override
  String get androidTesterBannerBody =>
      'ایپ کو ریلیز سے پہلے آزما کر ہماری مدد کریں';

  @override
  String get androidTesterBannerJoin => 'شامل ہوں';

  @override
  String get email => 'ای میل';

  @override
  String get enterEmailAndPassword => 'ای میل اور پاس ورڈ درج کریں';

  @override
  String get enterEmailFirst => 'پہلے اپنا ای میل درج کریں';

  @override
  String get enterValidEmail => ' مہربانی کریتھ کریو صحیح ای میل درج ۔';

  @override
  String failedNodes(int nodeCount) {
    return 'گراف $nodeCount ناکام ہوا';
  }

  @override
  String get friendInvite => 'دوست کو مدعو کریں';

  @override
  String get friends => 'دوست';

  @override
  String get global => 'عالمی';

  @override
  String get globalSnapshot => 'عالمی سنیپ شاٹ';

  @override
  String get globalTopScore => 'عالمی ٹاپ اسکور';

  @override
  String get googleSignInUnavailablePlatform =>
      'گوگل سائن ان اس پلیٹ فارم پر دستیاب نہیں ہے';

  @override
  String get googleSignInNotConfigured =>
      'گوگل سائن ان اس ایپ کے لیے تشکیل شدہ نہیں ہے';

  @override
  String get googleSignInNotConfiguredIos =>
      'گوگل سائن ان اس iOS ایپ کے لیے تشکیل شدہ نہیں ہے';

  @override
  String get home => 'ہوم';

  @override
  String get hideUserName => 'صارف کا نام چھپائیں';

  @override
  String get ifEmailExistsResetLink =>
      'اگر وہ ای میل موجود ہے تو ہم نے ایک ری سیٹ لنک بھیجا ہے';

  @override
  String get invalidEmailOrPassword => 'ناکارہ ای میل یا پاس ورڈ';

  @override
  String get invalidNameTrySomethingElse => 'غلط نام - کچھ اور آزمائیں';

  @override
  String get invite => 'دعوت دیں';

  @override
  String get inviteLinkCopied => 'دعوت نامہ کا لنک کاپی ہو گیا';

  @override
  String get leaderboard => 'لیڈر بورڈ';

  @override
  String get lifetimeScore => 'لائف ٹائم اسکور';

  @override
  String lifetimeScoreValue(int score) {
    return 'کل اسکور $score';
  }

  @override
  String get locked => 'لاک';

  @override
  String get macosKeychainNotConfigured =>
      'macos کیچین تک رسائی تشکیل شدہ نہیں ہے';

  @override
  String get moreOptions => 'مزید آپشنز';

  @override
  String get networkErrorCheckConnection =>
      'نیٹ ورک کی خرابی - اپنا کنکشن چیک کریں';

  @override
  String get newHere => 'یہاں نئے ہیں؟';

  @override
  String get noFriendsYet => 'آپ نے ابھی تک کوئی دوست شامل نہیں کیا ہے';

  @override
  String get noFriendsLeaderboard =>
      'آپ نے ابھی تک کوئی دوست شامل نہیں کیا ہے - کسی کو مدعو کرنے کے لیے اپنی پروفائل کھولیں';

  @override
  String get noGlobalScoresYet => 'ابھی کوئی عالمی اسکور نہیں';

  @override
  String get originalByJohnTantalo => 'اصل از جان ٹینٹالو';

  @override
  String get password => 'پاس ورڈ';

  @override
  String get passwordMinLength =>
      'پاس ورڈ لازماً کم از کم 6 حروف و علامات پر مشتمل ہو';

  @override
  String get passwordTooWeak => 'پاس ورڈ بہت کمزور ہے';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'رازداری کے اختیارات';

  @override
  String get rankingUpdate => 'درجہ بندی کی تازہ کاری';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'آپ نے $dateString کو عالمی سطح پر #$globalRank مقام حاصل کیا';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'آپ نے $dateString کو دوستوں میں #$friendRank اور عالمی سطح پر #$globalRank مقام حاصل کیا';
  }

  @override
  String get planarGraphWikipedia => 'ویکیپیڈیا: پلینار گراف';

  @override
  String get pressAgainToDelete => 'حذف کرنے کے لیے دوبارہ دبائیں';

  @override
  String get profileTileOrder => 'account themes friends achievements plus';

  @override
  String get profile => 'پروفائل';

  @override
  String get profileSubtitle =>
      'اپ ڈیٹ کریں کہ آپ کا نام آپ کی پروفائل میں کیسے ظاہر ہوتا ہے';

  @override
  String get reason => 'وجہ';

  @override
  String get remove => 'ہٹائیں';

  @override
  String removeFriendQuestion(String displayName) {
    return 'کیا $displayName کو اپنی دوستوں کی فہرست سے ہٹائیں؟';
  }

  @override
  String get removeFriend => 'دوست کو ہٹائیں';

  @override
  String get reportPlayer => 'رپورٹ پلیئر';

  @override
  String get reportSubmitted => 'رپورٹ جمع کرائی گئی';

  @override
  String get reportSubmittedUnableRemoveFriend =>
      'رپورٹ جمع کرائی گئی - دوست کو ہٹانے سے قاصر';

  @override
  String get resetPassword => 'پاس ورڈ ری سیٹ کریں';

  @override
  String get share => 'شیئر کریں';

  @override
  String get shareInvitePrompt =>
      'کسی دوست کو مدعو کرنے کے لیے یہ QR کوڈ یا لنک شیئر کریں';

  @override
  String get shareUnavailableBuild => 'اس بلڈ پر شیئر دستیاب نہیں ہے';

  @override
  String get signIn => 'سائن ان';

  @override
  String get signInAgainBeforeDeleting =>
      'اپنا اکاؤنٹ حذف کرنے سے پہلے دوبارہ سائن ان کریں';

  @override
  String get signInMethodNotEnabled => 'سائن ان کا یہ طریقہ فعال نہیں ہے';

  @override
  String get signInSubtitle => 'اپنے ای میل اور پاس ورڈ کے ساتھ سائن ان کریں';

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get guestRankTitle => 'اپنی درجہ بندی دیکھیں';

  @override
  String get guestRankDescription =>
      'دنیا بھر کے کھلاڑیوں سے مقابلہ کرنے کے لیے مفت اکاؤنٹ بنائیں';

  @override
  String get signUp => 'سائن اپ';

  @override
  String get signUpToCompete => ' اپنے دوستوں کے ساتھ مقابلہ کرنے کے لیے';

  @override
  String solvedNodes(int nodeCount) {
    return 'گراف $nodeCount حل ہوا';
  }

  @override
  String get start => 'شروع کریں';

  @override
  String get submit => 'جمع کریں';

  @override
  String get thisPlayer => 'یہ کھلاڑی';

  @override
  String get tooManyAttempts => 'بہت زیادہ کوششیں - بعد میں دوبارہ کوشش کریں';

  @override
  String get unableAuthenticateRightNow => 'ابھی توثیق کرنے سے قاصر';

  @override
  String get unableCreateAccountRightNow => 'ابھی اکاؤنٹ بنانے سے قاصر';

  @override
  String get unableCreateProfileRightNow => 'ابھی آپ کی پروفائل بنانے سے قاصر';

  @override
  String get unableDeleteAccountRightNow =>
      'ابھی آپ کا اکاؤنٹ حذف کرنے سے قاصر';

  @override
  String get unableDeleteProfileRightNow =>
      'ابھی آپ کی پروفائل حذف کرنے سے قاصر';

  @override
  String get unableLoadFriendsLeaderboard =>
      'ابھی دوستوں کے لیڈر بورڈ کو لوڈ کرنے سے قاصر';

  @override
  String get unableLoadGlobalLeaderboard =>
      'عالمی لیڈر بورڈ کو ابھی لوڈ کرنے سے قاصر';

  @override
  String get unableSendResetEmailRightNow =>
      'ابھی ری سیٹ ای میل بھیجنے سے قاصر';

  @override
  String get unableSubmitReportRightNow => 'ابھی رپورٹ جمع کرانے سے قاصر';

  @override
  String get unableUpdateHiddenNames => 'پوشیدہ ناموں کو اپ ڈیٹ کرنے سے قاصر';

  @override
  String get unableCreateAccountNoUser => 'ابھی اکاؤنٹ بنانے سے قاصر';

  @override
  String get unhideUserName => 'صارف کا نام ظاہر نہ کریں';

  @override
  String get you => 'آپ';

  @override
  String get youAndYourFriends => 'آپ اور آپ کے دوست';

  @override
  String get youAlreadyReportedPlayer =>
      'آپ پہلے ہی اس کھلاڑی کی اطلاع دے چکے ہیں';

  @override
  String get youCantAddYourself => 'آپ خود کو شامل نہیں کر سکتے';

  @override
  String get yourGlobalPosition => 'آپ کی عالمی پوزیشن';

  @override
  String get yourNewFriend => 'آپ کا نیا دوست';

  @override
  String get friendAlreadyInList => 'یہ دوست پہلے ہی آپ کی فہرست میں شامل ہے';

  @override
  String get friendInviteNoLongerValid =>
      'یہ دوست کا دعوت نامہ اب درست نہیں ہے';

  @override
  String get about => 'بارے میں';

  @override
  String get aboutPlanarityTitle => 'گراف کی سطحیت کیا ہے';

  @override
  String get aboutDefinitions => 'تعریفیں';

  @override
  String get aboutGraphTerm => 'گراف';

  @override
  String get aboutGraphDefinition =>
      'راسوں کا ایک مجموعہ اور ان راسوں کے درمیان کناروں کا ایک مجموعہ';

  @override
  String get aboutVertexTerm => 'راس';

  @override
  String get aboutVertexDefinition =>
      'ان چیزوں میں سے ایک جنہیں ہم نقطے سے ظاہر کرتے ہیں';

  @override
  String get aboutEdgeTerm => 'کنارہ';

  @override
  String get aboutEdgeDefinition =>
      'دو مختلف راسوں کا جوڑا جس میں ترتیب کی اہمیت نہیں اور جسے ہم خط کے ایک قطعے سے ظاہر کرنے کا انتخاب کرتے ہیں';

  @override
  String get aboutPlanarityTerm => 'سطحیت';

  @override
  String get aboutPlanarityDefinition =>
      'گراف کو مستوی پر یوں بنانے کی صلاحیت کہ ہر راس الگ نقطے پر ہو اور کنارے صرف مشترک سروں پر ملیں اور کسی دوسرے راس سے نہ گزریں';

  @override
  String get aboutSharedVertex => 'مشترک سرا';

  @override
  String get aboutCrossing => 'کناروں کا تقاطع';

  @override
  String get aboutPlanarTitle => 'چکر سطحی ہوتا ہے';

  @override
  String get aboutPlanarDescription =>
      'ایک چکر کم از کم تین کناروں پر چلتے ہوئے کسی اور راس کو دہرائے بغیر پہلے راس پر لوٹ آتا ہے۔ راسوں کو ترتیب سے ایک کثیرالاضلاع کے گرد رکھیں اور کنارے اس کے اضلاع کے ساتھ بنائیں۔ کوئی تقاطع نہیں ہوگا۔ مربع چار راسوں کی مثال ہے۔';

  @override
  String get aboutSquare => 'تقاطع کے بغیر ایک شکل';

  @override
  String get aboutPractice => 'اسی گراف کو سلجھانے کے لیے راس کھینچیں';

  @override
  String get aboutNoCrossings => 'کوئی تقاطع نہیں';

  @override
  String get aboutCrossingsRemain => 'ابھی تقاطع باقی ہیں';

  @override
  String get aboutSeparateVertices =>
      'ایک دوسرے پر آئے ہوئے راس اور کنارے الگ کریں';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'راس $numberString';
  }

  @override
  String get aboutVertexHint =>
      'اس راس کو منتقل کرنے کے لیے تیر والی کلیدیں استعمال کریں';

  @override
  String get aboutStartPolygon => 'کثیرالاضلاع کے گرد ساتھ والے راس ملائیں';

  @override
  String get aboutKeepEdge => 'جو کنارہ کسی اور کنارے کو نہ کاٹے اسے رکھیں';

  @override
  String get aboutRejectEdge => 'جو کنارہ کسی اور کنارے کو کاٹے اسے چھوڑ دیں';

  @override
  String get aboutGenerationTitle => 'کھیل سطحی گراف کیسے بناتا ہے';

  @override
  String get aboutGenerationStart =>
      'راسوں کو مربع جیسے محدب کثیرالاضلاع کے کونوں پر رکھیں۔ پڑوسی راسوں کو اضلاع کے ساتھ ملانے سے تقاطع کے بغیر شکل بنتی ہے۔';

  @override
  String get aboutGenerationRule =>
      'پھر وتر شامل کرنے کی کوشش کریں۔ مشترک سرے کے بغیر دو وتر عین اس وقت ایک دوسرے کو کاٹتے ہیں جب ان کے سرے کثیرالاضلاع کے گرد باری باری آتے ہیں۔ کھیل اس اصول سے وہ وتر چھوڑ دیتا ہے جو پہلے سے چنے گئے کنارے کو کاٹے۔';

  @override
  String get aboutPuzzleDescription =>
      'ہر کنارہ شامل کرنے کے بعد بھی کوئی تقاطع نہیں ہوتا اس لیے تیار گراف سطحی ہے۔ پھر کھیل کنارے بدلے بغیر راس بکھیر دیتا ہے۔ اصل ترتیب اب بھی کارآمد ہے۔\n\nپہلے تین مرحلے ایک نقطے، ایک کنارے اور ایک مثلث سے شروع ہوتے ہیں۔ تینوں کی شکل پہلے سے تقاطع کے بغیر ہے۔';

  @override
  String get aboutImpossibleTitle => 'کچھ گراف سطحی نہیں ہوتے';

  @override
  String get aboutImpossibleDescription =>
      'چھ راسوں کو تین تین کے دو گروہوں میں بانٹیں۔ ایک گروہ کے ہر راس کو دوسرے کے ہر راس سے جوڑیں۔ نو کنارے بنیں گے۔ یہ گراف سطحی نہیں ہے۔';

  @override
  String get aboutWhy => 'ثبوت';

  @override
  String get aboutImpossibleProof =>
      'فرض کریں کہ گراف کو تقاطع کے بغیر بنایا جا سکتا ہے۔ اویلر کے فارمولے کے مطابق اس مربوط گراف میں چھ راسوں اور نو کناروں سے پانچ خطے بنیں گے جن میں بیرونی خطہ بھی شامل ہے۔\n\nہر کنارہ کسی چکر میں ہے اور ہر چکر میں دونوں گروہ باری باری آتے ہیں۔ اس لیے ہر خطے کو کناروں کی کم از کم چار جانبیں اور پانچ خطوں کو کم از کم بیس جانبیں درکار ہیں۔ مگر نو کناروں کی کل اٹھارہ جانبیں ہیں۔ یہ ایک تضاد ہے۔';

  @override
  String get goal => 'ہدف';

  @override
  String get goalDescription =>
      'زیادہ سے زیادہ گراف حل کریں جتنا آپ ہر دن کر سکتے ہیں زیادہ سے زیادہ چند چالوں کے ساتھ';

  @override
  String get aboutPuzzleTitle => 'ہر سطحی گراف کا حل کیوں ہے';

  @override
  String get aboutSolutionDescription =>
      'سطحی شکل میں کنارے خم دار ہو سکتے ہیں۔ کھیل میں کنارے سیدھے ہوتے ہیں۔ فاری کے قضیے کے مطابق ہر متناہی سادہ سطحی گراف سیدھے کناروں سے بھی تقاطع کے بغیر بنایا جا سکتا ہے۔\n\nشکل کا پیمانہ بورڈ کے مطابق کریں اور ہر راس اس کی جگہ پر لے جائیں۔ کنارے وہی ہیں لیکن اب ایک دوسرے کو نہیں کاٹتے اور پہیلی حل ہو جاتی ہے۔';

  @override
  String get planarGraphDescription =>
      'پلینارٹی میں ہر گراف حل کرنے کے قابل ہے کیونکہ یہ پلینار گراف ہے ۔ پلینار گراف ایک گراف ہے جسے ایک فلیٹ سطح پر کھینچا جا سکتا ہے تاکہ کوئی کنارہ کراس نہ ہو، سوائے اس کے کہ جہاں وہ مشترکہ چوٹیوں پر ملتے ہیں ۔';

  @override
  String get reportReasonInappropriateDisplayName => 'نامناسب ڈسپلے کا نام';

  @override
  String get reportReasonAbuse => 'بدسلوکی یا ہراساں کرنا';

  @override
  String get reportReasonImpersonation => 'نقالی';

  @override
  String get reportReasonSpam => 'سپیم یا دھوکہ دہی';

  @override
  String get reportReasonOther => 'دیگر';

  @override
  String nodesCount(int count) {
    return '$count نوڈز';
  }

  @override
  String movesCount(int count) {
    return '$count چالیں';
  }

  @override
  String scoreValue(int score) {
    return 'اسکور $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'گراف $level، حل نہیں ہوا، کھیلیں';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'گراف $level، $moves چالوں میں حل ہوا، اسکور $score، دوبارہ کھیلیں';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'گراف $level، مقفل';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'گراف $level، دوبارہ کھیل جاری ہے، جاری رکھیں';
  }

  @override
  String get replay => 'دوبارہ کھیلیں';

  @override
  String replayGraphQuestion(int level) {
    return 'گراف $level دوبارہ کھیلیں';
  }

  @override
  String get replayWarning =>
      'حل ہونے تک - اسکور 0 پر ری سیٹ ہو جائے گا اور اگلے گراف مقفل رہیں گے';

  @override
  String get resetAndReplay => 'ری سیٹ کرکے دوبارہ کھیلیں';

  @override
  String get unableSaveProgress => 'اس وقت پیش رفت محفوظ نہیں کی جا سکتی';

  @override
  String get saveYourProgress => 'اپنی پیش رفت محفوظ کریں';

  @override
  String get saveProgressDescription =>
      'آج کے گراف اور کامیابیاں اپنے تمام آلات پر رکھنے کے لیے مفت سائن اپ کریں۔';

  @override
  String get achievements => 'کامیابیاں';

  @override
  String get achievementFirstStepTitle => 'پہلا قدم';

  @override
  String get achievementFirstStepDescription => 'اپنا پہلا گراف حل کریں';

  @override
  String get achievementPracticeTitle => 'مشق';

  @override
  String get achievementPracticeDescription => '8 گراف حل کریں';

  @override
  String get achievementPersistenceTitle => 'ثابت قدمی';

  @override
  String get achievementPersistenceDescription => '16 گراف حل کریں';

  @override
  String get achievementDedicationTitle => 'لگن';

  @override
  String get achievementDedicationDescription => '32 گراف حل کریں';

  @override
  String get achievementPlanarityTitle => 'پلینارٹی';

  @override
  String get achievementPlanarityDescription => '64 گراف حل کریں';

  @override
  String get achievementEfficientTitle => 'موثر';

  @override
  String get achievementEfficientDescription =>
      'کم از کم 2 چالیں باقی رکھتے ہوئے گراف حل کریں';

  @override
  String get achievementPreciseTitle => 'درست';

  @override
  String get achievementPreciseDescription =>
      'کم از کم 4 چالیں باقی رکھتے ہوئے گراف حل کریں';

  @override
  String get achievementOptimalTitle => 'بہترین';

  @override
  String get achievementOptimalDescription =>
      'زیادہ سے زیادہ ممکنہ چالیں باقی رکھتے ہوئے گراف حل کریں';

  @override
  String get achievementCloseCallTitle => 'بال بال';

  @override
  String get achievementCloseCallDescription =>
      'کوئی چال باقی رکھے بغیر گراف حل کریں';

  @override
  String get achievementSecondAttemptTitle => 'دوسری کوشش';

  @override
  String get achievementSecondAttemptDescription => 'حل شدہ گراف دوبارہ کھیلیں';

  @override
  String get achievementImprovementTitle => 'بہتری';

  @override
  String get achievementImprovementDescription =>
      'دوبارہ کھیل کر اپنا پچھلا اسکور توڑیں';

  @override
  String get achievementRedemptionTitle => 'ازالہ';

  @override
  String get achievementRedemptionDescription =>
      'جس گراف پر پہلے 0 اسکور ہوا تھا اسے دوبارہ کھیل کر صفر سے زیادہ اسکور حاصل کریں';

  @override
  String get achievementPerfectedTitle => 'کمال';

  @override
  String get achievementPerfectedDescription =>
      'حل شدہ گراف کو دوبارہ کھیل کر اس کے زیادہ سے زیادہ ممکنہ اسکور تک بہتر کریں';

  @override
  String get unableLoadProfile => 'اس وقت آپ کی پروفائل لوڈ نہیں کی جا سکتی';

  @override
  String get unableShareRightNow => 'اس وقت شیئر نہیں کیا جا سکتا';

  @override
  String get restart => 'دوبارہ شروع کریں';

  @override
  String get tutorialNodeInstruction => 'یہ ایک نوڈ ہے اسے کہیں بھی گھسیٹیں';

  @override
  String get tutorialEdgesInstruction =>
      'نوڈ کناروں سے جڑے ہوتے ہیں کنارے نوڈ سے جڑے رہتے ہیں';

  @override
  String get tutorialSolvedInstruction =>
      'جب کنارے ایک دوسرے کو نہ کاٹیں تو گراف حل ہو جاتا ہے یہ گراف پہلے ہی حل شدہ ہے';
}
