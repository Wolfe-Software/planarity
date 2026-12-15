// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get themes => 'السمات';

  @override
  String get shopThemes => 'متجر السمات';

  @override
  String get themeDynamic => 'تلقائي';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeBlueprint => 'مخطط هندسي';

  @override
  String get plusUpgrade => 'الترقية إلى planarity+';

  @override
  String get plusStatus => 'الحالة';

  @override
  String get plusActive => 'نشط';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => 'غير نشط';

  @override
  String get plusCancel => 'إلغاء اشتراك planarity+';

  @override
  String plusRenewsOn(String date) {
    return 'يتجدد الاشتراك في $date';
  }

  @override
  String plusAccessEndsOn(String date) {
    return 'ينتهي الوصول في $date';
  }

  @override
  String get plusBillingIssue => 'راجع تفاصيل الدفع في متجر التطبيقات';

  @override
  String get plusBillingDetails => 'اطّلع على تفاصيل الدفع في متجر التطبيقات';

  @override
  String get plusManage => 'إدارة الاشتراك';

  @override
  String get plusAppStore => 'متجر التطبيقات';

  @override
  String get plusIncluded => 'ما يشمله planarity+';

  @override
  String get plusAdFree => 'اللعب بلا إعلانات';

  @override
  String get plusBrowseThemes => 'تصفّح كل السمات المشمولة';

  @override
  String get plusAfterCancel => 'إذا ألغيت الاشتراك';

  @override
  String get plusAfterCancelDescription =>
      'تستمر المزايا عادةً حتى نهاية فترة الاشتراك الحالية. بعدها لن تتوفر السمات التي أتاحها planarity+ فقط. وتبقى لك السمات التي اشتريتها بشكل منفصل.';

  @override
  String get plusStoreUnavailable => 'اشترك في planarity+ عبر التطبيق على ios';

  @override
  String get plusManagementUnavailable => 'تعذّر فتح إعدادات الاشتراك';

  @override
  String get purchaseRestore => 'استعادة المشتريات';

  @override
  String get purchaseRestored => 'تمت استعادة المشتريات';

  @override
  String get purchaseNothingToRestore =>
      'لا توجد مشتريات يمكن استعادتها لهذا الحساب';

  @override
  String get purchaseRestoreFailed => 'تعذرت استعادة المشتريات. حاول مرة أخرى.';

  @override
  String get purchaseUnavailable => 'عمليات الشراء غير متاحة الآن.';

  @override
  String get purchaseMonthly => 'شهري';

  @override
  String get purchaseAnnual => 'سنوي';

  @override
  String get purchaseLifetime => 'مدى الحياة · دفعة واحدة';

  @override
  String get purchaseWebRecurring =>
      'يتجدد الاشتراك تلقائيًا ما لم تلغه. يمكنك إدارة اشتراكات الويب في بوابة الفوترة.';

  @override
  String get purchaseWebTheme => 'اشترِ السمة مرة واحدة واحتفظ بها.';

  @override
  String get purchaseWebMemberTheme =>
      'اشترِ السمات بسعر planarity+ واحتفظ بها حتى دون اشتراك.';

  @override
  String purchaseRegularPrice(String price) {
    return 'السعر العادي: $price';
  }

  @override
  String get purchasePending =>
      'جارٍ تأكيد عملية الشراء. تحقّق مجددًا بعد قليل.';

  @override
  String get purchaseRetry => 'حاول مجددًا';

  @override
  String get membershipChecking => 'جارٍ التحقق من صلاحية الوصول…';

  @override
  String get membershipUnavailable => 'تعذّر التحقق من صلاحية الوصول';

  @override
  String get plusWebBillingIssue => 'تحقّق من بيانات الدفع في بوابة الفوترة';

  @override
  String get plusWebBillingDetails =>
      'اطّلع على تفاصيل الاشتراك في بوابة الفوترة';

  @override
  String get plusWebPortal => 'بوابة الفوترة على الويب';

  @override
  String get plusWebPortalEmail =>
      'افتح رابط بوابة الفوترة في رسالة الاشتراك لإدارة اشتراكك في planarity+.';

  @override
  String get blueprintBuy => 'شراء السمة';

  @override
  String get blueprintOwned => 'تم الشراء';

  @override
  String get blueprintIncluded => 'متاحة مع planarity+';

  @override
  String get blueprintPurchaseOnIos => 'متاحة للشراء على iOS';

  @override
  String get themeChristmasTree => 'شجرة عيد الميلاد';

  @override
  String get themeConstellation => 'كوكبة';

  @override
  String get themeKnot => 'عقدة';

  @override
  String remainingMovesSemantics(int count) {
    return 'الحركات المتبقية: $count';
  }

  @override
  String get selectedTheme => 'السمة المحددة';

  @override
  String currentTheme(String themeName) {
    return 'السمة الحالية: $themeName';
  }

  @override
  String get account => 'الحساب';

  @override
  String get accountSettings => 'إعدادات الحساب';

  @override
  String get accountDeleted => 'تم حذف الحساب';

  @override
  String get accountExistsSignInInstead =>
      'الحساب موجود - سجّل الدخول بدلًا من ذلك';

  @override
  String addedFriend(String friendName) {
    return 'تمت إضافة $friendName';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return 'هل تريد إضافة $inviterName إلى قائمة أصدقائك؟';
  }

  @override
  String get addFriend => 'إضافة صديق';

  @override
  String get alreadySignedUp => 'هل سجلت بالفعل؟';

  @override
  String get anonymousPlayer => 'لاعب مجهول';

  @override
  String get appleSignInUnavailablePlatform =>
      'تسجيل الدخول عبر Apple غير متاح على هذه المنصة';

  @override
  String get appleSignInUnavailableRightNow =>
      'تسجيل الدخول عبر Apple غير متاح الآن';

  @override
  String get authConfigurationInvalid =>
      'إعدادات المصادقة غير صالحة لهذا التطبيق';

  @override
  String get authConfigurationMissing => 'إعدادات المصادقة مفقودة';

  @override
  String get back => 'رجوع';

  @override
  String get cancel => 'إلغاء';

  @override
  String get continueLabel => 'متابعة';

  @override
  String continueWithScore(int totalScore) {
    return 'متابعة - $totalScore';
  }

  @override
  String get continueWithApple => 'المتابعة باستخدام Apple';

  @override
  String get continueWithGoogle => 'المتابعة باستخدام Google';

  @override
  String get copyInviteLink => 'نسخ رابط الدعوة';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle =>
      'أنشئ حسابًا باستخدام بريدك الإلكتروني وكلمة المرور';

  @override
  String get dailyGraphPuzzle => 'لغز الرسم البياني اليومي';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    String _temp0 = intl.Intl.pluralLogic(
      moveCount,
      locale: localeName,
      other: 'فك الرسم البياني في $moveCount حركة',
      many: 'فك الرسم البياني في $moveCount حركة',
      few: 'فك الرسم البياني في $moveCount حركات',
      two: 'فك الرسم البياني في حركتين',
      one: 'فك الرسم البياني في حركة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get levelSubtitleNoCrossings => 'تخلص من كل التقاطعات';

  @override
  String get levelSubtitleKeepStreak => 'واصل السلسلة';

  @override
  String get levelSubtitlePerfectSolve => 'اسع إلى حل مثالي';

  @override
  String get dailyScore => 'نتيجة اليوم';

  @override
  String get decline => 'رفض';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get details => 'التفاصيل';

  @override
  String get detailsTooLong => 'يجب أن تكون التفاصيل 1000 حرف أو أقل';

  @override
  String get displayName => 'اسم العرض';

  @override
  String get downloadOnAppStore => 'تنزيل من App Store';

  @override
  String get androidTesterBannerTitle => 'بلاناريتي قادمة إلى أندرويد';

  @override
  String get androidTesterBannerBody => 'ساعدنا بأن تصبح من أوائل المختبرين';

  @override
  String get androidTesterBannerJoin => 'انضم';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get enterEmailAndPassword => 'أدخل البريد الإلكتروني وكلمة المرور';

  @override
  String get enterEmailFirst => 'أدخل بريدك الإلكتروني أولًا';

  @override
  String get enterValidEmail => 'أدخل بريدًا إلكترونيًا صالحًا';

  @override
  String failedNodes(int nodeCount) {
    return 'فشل الرسم البياني $nodeCount';
  }

  @override
  String get friendInvite => 'دعوة صداقة';

  @override
  String get friends => 'الأصدقاء';

  @override
  String get global => 'عالمي';

  @override
  String get globalSnapshot => 'لقطة عالمية';

  @override
  String get globalTopScore => 'أعلى نتيجة عالمية';

  @override
  String get googleSignInUnavailablePlatform =>
      'تسجيل الدخول عبر Google غير متاح على هذه المنصة';

  @override
  String get googleSignInNotConfigured =>
      'تسجيل الدخول عبر Google غير مهيأ لهذا التطبيق';

  @override
  String get googleSignInNotConfiguredIos =>
      'تسجيل الدخول عبر Google غير مهيأ لتطبيق iOS هذا';

  @override
  String get home => 'الرئيسية';

  @override
  String get hideUserName => 'إخفاء اسم المستخدم';

  @override
  String get ifEmailExistsResetLink =>
      'إذا كان هذا البريد موجودًا، فقد أرسلنا رابط إعادة التعيين';

  @override
  String get invalidEmailOrPassword =>
      'البريد الإلكتروني أو كلمة المرور غير صالحة';

  @override
  String get invalidNameTrySomethingElse => 'اسم غير صالح - جرّب اسمًا آخر';

  @override
  String get invite => 'دعوة';

  @override
  String get inviteLinkCopied => 'تم نسخ رابط الدعوة';

  @override
  String get leaderboard => 'لوحة الصدارة';

  @override
  String get lifetimeScore => 'النتيجة الكلية';

  @override
  String lifetimeScoreValue(int score) {
    return 'النتيجة الكلية $score';
  }

  @override
  String get locked => 'مقفل';

  @override
  String get macosKeychainNotConfigured => 'وصول سلسلة مفاتيح macOS غير مهيأ';

  @override
  String get moreOptions => 'خيارات أكثر';

  @override
  String get networkErrorCheckConnection => 'خطأ في الشبكة - تحقق من الاتصال';

  @override
  String get newHere => 'جديد هنا؟';

  @override
  String get noFriendsYet => 'لم تضف أي أصدقاء بعد';

  @override
  String get noFriendsLeaderboard =>
      'لم تضف أي أصدقاء بعد - افتح ملفك الشخصي لدعوة شخص ما';

  @override
  String get noGlobalScoresYet => 'لا توجد نتائج عالمية بعد';

  @override
  String get originalByJohnTantalo => 'الأصل من john tantalo';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordMinLength =>
      'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل';

  @override
  String get passwordTooWeak => 'كلمة المرور ضعيفة جدًا';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'خيارات الخصوصية';

  @override
  String get rankingUpdate => 'تحديث الترتيب';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'حصلت على المرتبة #$globalRank عالميًا في $dateString';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'حصلت على المرتبة #$friendRank بين الأصدقاء والمرتبة #$globalRank عالميًا في $dateString';
  }

  @override
  String get planarGraphWikipedia => 'ويكيبيديا: رسم بياني مستوٍ';

  @override
  String get pressAgainToDelete => 'اضغط مرة أخرى للحذف';

  @override
  String get profileTileOrder => 'friends achievements account themes plus';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get profileSubtitle => 'حدّث طريقة ظهور اسمك في ملفك الشخصي';

  @override
  String get reason => 'السبب';

  @override
  String get remove => 'إزالة';

  @override
  String removeFriendQuestion(String displayName) {
    return 'هل تريد إزالة $displayName من قائمة أصدقائك؟';
  }

  @override
  String get removeFriend => 'إزالة صديق';

  @override
  String get reportPlayer => 'الإبلاغ عن لاعب';

  @override
  String get reportSubmitted => 'تم إرسال البلاغ';

  @override
  String get reportSubmittedUnableRemoveFriend =>
      'تم إرسال البلاغ - تعذرت إزالة الصديق';

  @override
  String get resetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get share => 'مشاركة';

  @override
  String get shareInvitePrompt => 'شارك رمز QR أو الرابط هذا لدعوة صديق';

  @override
  String get shareUnavailableBuild => 'المشاركة غير متاحة في هذا الإصدار';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signInAgainBeforeDeleting => 'سجّل الدخول مرة أخرى قبل حذف حسابك';

  @override
  String get signInMethodNotEnabled => 'طريقة تسجيل الدخول هذه غير مفعلة';

  @override
  String get signInSubtitle => 'سجّل الدخول ببريدك الإلكتروني وكلمة المرور';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get guestRankTitle => 'اعرف ترتيبك';

  @override
  String get guestRankDescription =>
      'أنشئ حسابًا مجانيًا لتنافس لاعبين من حول العالم';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get signUpToCompete => ' للمنافسة مع أصدقائك';

  @override
  String solvedNodes(int nodeCount) {
    return 'تم حل الرسم البياني $nodeCount';
  }

  @override
  String get start => 'ابدأ';

  @override
  String get submit => 'إرسال';

  @override
  String get thisPlayer => 'هذا اللاعب';

  @override
  String get tooManyAttempts => 'محاولات كثيرة جدًا - حاول لاحقًا';

  @override
  String get unableAuthenticateRightNow => 'تعذرت المصادقة الآن';

  @override
  String get unableCreateAccountRightNow => 'تعذر إنشاء الحساب الآن';

  @override
  String get unableCreateProfileRightNow => 'تعذر إنشاء ملفك الشخصي الآن';

  @override
  String get unableDeleteAccountRightNow => 'تعذر حذف حسابك الآن';

  @override
  String get unableDeleteProfileRightNow => 'تعذر حذف ملفك الشخصي الآن';

  @override
  String get unableLoadFriendsLeaderboard =>
      'تعذر تحميل لوحة أصدقاء الصدارة الآن';

  @override
  String get unableLoadGlobalLeaderboard =>
      'تعذر تحميل لوحة الصدارة العالمية الآن';

  @override
  String get unableSendResetEmailRightNow =>
      'تعذر إرسال بريد إعادة التعيين الآن';

  @override
  String get unableSubmitReportRightNow => 'تعذر إرسال البلاغ الآن';

  @override
  String get unableUpdateHiddenNames => 'تعذر تحديث الأسماء المخفية';

  @override
  String get unableCreateAccountNoUser => 'تعذر إنشاء الحساب الآن';

  @override
  String get unhideUserName => 'إظهار اسم المستخدم';

  @override
  String get you => 'أنت';

  @override
  String get youAndYourFriends => 'أنت وأصدقاؤك';

  @override
  String get youAlreadyReportedPlayer => 'لقد أبلغت عن هذا اللاعب بالفعل';

  @override
  String get youCantAddYourself => 'لا يمكنك إضافة نفسك';

  @override
  String get yourGlobalPosition => 'مركزك العالمي';

  @override
  String get yourNewFriend => 'صديقك الجديد';

  @override
  String get friendAlreadyInList => 'هذا الصديق موجود بالفعل في قائمتك';

  @override
  String get friendInviteNoLongerValid => 'دعوة الصداقة هذه لم تعد صالحة';

  @override
  String get about => 'حول';

  @override
  String get aboutPlanarityTitle => 'ما معنى قابلية الرسم على المستوى';

  @override
  String get aboutDefinitions => 'تعريفات';

  @override
  String get aboutGraphTerm => 'الرسم البياني';

  @override
  String get aboutGraphDefinition =>
      'مجموعة من الرؤوس ومجموعة من الحوافّ بينها';

  @override
  String get aboutVertexTerm => 'الرأس';

  @override
  String get aboutVertexDefinition => 'أحد العناصر التي نختار تمثيلها بنقطة';

  @override
  String get aboutEdgeTerm => 'الحافة';

  @override
  String get aboutEdgeDefinition =>
      'زوج غير مرتب من رأسين مختلفين نختار تمثيله بقطعة مستقيمة';

  @override
  String get aboutPlanarityTerm => 'الاستوائية';

  @override
  String get aboutPlanarityDefinition =>
      'إمكانية رسم الرسم البياني على المستوى بحيث يكون كل رأس في نقطة مختلفة ولا تلتقي الحوافّ إلا عند أطراف مشتركة ولا تمرّ بأي رأس آخر';

  @override
  String get aboutSharedVertex => 'طرف مشترك';

  @override
  String get aboutCrossing => 'تقاطع حافتين';

  @override
  String get aboutPlanarTitle => 'الدورة قابلة للرسم على المستوى';

  @override
  String get aboutPlanarDescription =>
      'تتبع الدورة ثلاث حوافّ على الأقل حتى تعود إلى الرأس الأول دون تكرار أي رأس آخر. ضع الرؤوس بالترتيب حول مضلّع وارسم الحوافّ على أضلاعه. لا تتقاطع الحوافّ. يوضّح المربّع حالة أربعة رؤوس.';

  @override
  String get aboutSquare => 'رسم بلا تقاطعات';

  @override
  String get aboutPractice => 'اسحب الرؤوس لفكّ تشابك الرسم البياني نفسه';

  @override
  String get aboutNoCrossings => 'بلا تقاطعات';

  @override
  String get aboutCrossingsRemain => 'لا تزال هناك تقاطعات';

  @override
  String get aboutSeparateVertices => 'افصل الرؤوس والحوافّ المتراكبة';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'الرأس $numberString';
  }

  @override
  String get aboutVertexHint => 'استخدم مفاتيح الأسهم لتحريك هذا الرأس';

  @override
  String get aboutStartPolygon => 'صِل الرؤوس المتجاورة حول مضلّع';

  @override
  String get aboutKeepEdge => 'احتفظ بالحافة التي لا تتقاطع مع غيرها';

  @override
  String get aboutRejectEdge => 'استبعد الحافة التي تتقاطع مع حافة أخرى';

  @override
  String get aboutGenerationTitle => 'كيف تنشئ اللعبة رسومًا بيانية مستوية';

  @override
  String get aboutGenerationStart =>
      'نضع الرؤوس حول مضلع محدب مثل المربع. نصل الرؤوس المتجاورة بأضلاعه فنحصل على رسم بلا تقاطعات.';

  @override
  String get aboutGenerationRule =>
      'ثم نجرّب إضافة أقطار. يتقاطع قطران لا يشتركان في طرف إذا وفقط إذا تعاقبت أطرافهما حول المضلع. تستبعد اللعبة بهذه القاعدة كل قطر يتقاطع مع حافة سبق اختيارها.';

  @override
  String get aboutPuzzleDescription =>
      'تبقى كل رسمة بلا تقاطعات بعد إضافة أي حافة مقبولة ولذلك يكون الرسم البياني الناتج مستويًا. ثم تبعثر اللعبة الرؤوس دون تغيير الحوافّ فيظل الترتيب الأصلي صالحًا.\n\nتبدأ المستويات الثلاثة الأولى بنقطة ثم حافة واحدة ثم مثلث. ولكل منها رسم بلا تقاطعات.';

  @override
  String get aboutImpossibleTitle => 'ليست كل الرسوم البيانية مستوية';

  @override
  String get aboutImpossibleDescription =>
      'قسّم ستة رؤوس إلى مجموعتين في كل منهما ثلاثة رؤوس. صِل كل رأس من إحدى المجموعتين بكل رأس من المجموعة الأخرى. ينتج عن ذلك تسع حوافّ. هذا الرسم البياني غير مستوٍ.';

  @override
  String get aboutWhy => 'البرهان';

  @override
  String get aboutImpossibleProof =>
      'لنفترض أن الرسم ممكن بلا تقاطعات. بحسب صيغة أويلر، لهذا الرسم البياني المتّصل ذي الرؤوس الستة والحوافّ التسع خمسة أوجه بما فيها الوجه الخارجي.\n\nتقع كل حافة ضمن دورة وتتعاقب المجموعتان في كل دورة. لذا يحتاج كل وجه إلى أربعة جوانب من الحوافّ على الأقل، وتحتاج الأوجه الخمسة إلى عشرين على الأقل. لكن الحوافّ التسع لا تعطي سوى ثمانية عشر جانبًا. وهذا تناقض.';

  @override
  String get goal => 'الهدف';

  @override
  String get goalDescription =>
      'حل أكبر عدد ممكن من الرسوم البيانية كل يوم بأقل عدد ممكن من الحركات';

  @override
  String get aboutPuzzleTitle => 'لماذا يمكن حل كل رسم بياني مستوٍ';

  @override
  String get aboutSolutionDescription =>
      'قد تكون حوافّ الرسم المستوي منحنية لكن اللعبة ترسمها مستقيمة. تقول مبرهنة فاري إن لكل رسم بياني مستوٍ بسيط ومنتهٍ رسمًا بحوافّ مستقيمة بلا تقاطعات.\n\nنضبط حجم الرسم ليلائم اللوحة وننقل كل رأس إلى موضعه فيه. تبقى الحوافّ نفسها من دون تقاطعات فيُحل اللغز.';

  @override
  String get planarGraphDescription =>
      'كل رسم بياني في planarity قابل للحل لأنه رسم بياني مستوٍ. الرسم البياني المستوي يمكن رسمه على سطح مسطح بحيث لا تتقاطع الحواف إلا عند الرؤوس المشتركة.';

  @override
  String get reportReasonInappropriateDisplayName => 'اسم عرض غير مناسب';

  @override
  String get reportReasonAbuse => 'إساءة أو مضايقة';

  @override
  String get reportReasonImpersonation => 'انتحال شخصية';

  @override
  String get reportReasonSpam => 'رسائل مزعجة أو احتيال';

  @override
  String get reportReasonOther => 'أخرى';

  @override
  String nodesCount(int count) {
    return '$count عقدة';
  }

  @override
  String movesCount(int count) {
    return '$count حركة';
  }

  @override
  String scoreValue(int score) {
    return 'النتيجة $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'الرسم البياني $level، غير محلول، العب';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'الرسم البياني $level، تم حله في $moves حركة، النتيجة $score، أعد اللعب';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'الرسم البياني $level، غير متاح';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'الرسم البياني $level، إعادة اللعب جارية، تابع';
  }

  @override
  String get replay => 'إعادة اللعب';

  @override
  String replayGraphQuestion(int level) {
    return 'إعادة لعب الرسم البياني $level';
  }

  @override
  String get replayWarning =>
      'حتى الحل - ستُعاد النتيجة إلى 0 وستُقفل الرسوم البيانية الأعلى';

  @override
  String get resetAndReplay => 'إعادة الضبط واللعب';

  @override
  String get unableSaveProgress => 'تعذر حفظ التقدم الآن';

  @override
  String get saveYourProgress => 'احفظ تقدمك';

  @override
  String get saveProgressDescription =>
      'أنشئ حسابًا مجانًا للاحتفاظ برسوم اليوم البيانية والإنجازات على جميع أجهزتك.';

  @override
  String get achievements => 'الإنجازات';

  @override
  String get achievementFirstStepTitle => 'الخطوة الأولى';

  @override
  String get achievementFirstStepDescription => 'حل أول رسم بياني لك';

  @override
  String get achievementPracticeTitle => 'التدريب';

  @override
  String get achievementPracticeDescription => 'حل 8 رسوم بيانية';

  @override
  String get achievementPersistenceTitle => 'المثابرة';

  @override
  String get achievementPersistenceDescription => 'حل 16 رسمًا بيانيًا';

  @override
  String get achievementDedicationTitle => 'التفاني';

  @override
  String get achievementDedicationDescription => 'حل 32 رسمًا بيانيًا';

  @override
  String get achievementPlanarityTitle => 'الاستواء';

  @override
  String get achievementPlanarityDescription => 'حل 64 رسمًا بيانيًا';

  @override
  String get achievementEfficientTitle => 'الكفاءة';

  @override
  String get achievementEfficientDescription =>
      'حل رسمًا بيانيًا مع بقاء حركتين على الأقل';

  @override
  String get achievementPreciseTitle => 'الدقة';

  @override
  String get achievementPreciseDescription =>
      'حل رسمًا بيانيًا مع بقاء 4 حركات على الأقل';

  @override
  String get achievementOptimalTitle => 'الحل الأمثل';

  @override
  String get achievementOptimalDescription =>
      'حل رسمًا بيانيًا مع بقاء أكبر عدد ممكن من الحركات';

  @override
  String get achievementCloseCallTitle => 'في اللحظة الأخيرة';

  @override
  String get achievementCloseCallDescription =>
      'حل رسمًا بيانيًا دون بقاء أي حركة';

  @override
  String get achievementSecondAttemptTitle => 'المحاولة الثانية';

  @override
  String get achievementSecondAttemptDescription => 'أعد لعب رسم بياني محلول';

  @override
  String get achievementImprovementTitle => 'التحسن';

  @override
  String get achievementImprovementDescription =>
      'تجاوز نتيجتك السابقة عند إعادة اللعب';

  @override
  String get achievementRedemptionTitle => 'التعويض';

  @override
  String get achievementRedemptionDescription =>
      'احصل على نتيجة أكبر من صفر عند إعادة رسم بياني سبق أن سجلت فيه 0';

  @override
  String get achievementPerfectedTitle => 'الإتقان';

  @override
  String get achievementPerfectedDescription =>
      'حسّن رسمًا بيانيًا محلولًا إلى أعلى نتيجة ممكنة عند إعادة اللعب';

  @override
  String get unableLoadProfile => 'تعذر تحميل ملفك الشخصي الآن';

  @override
  String get unableShareRightNow => 'تعذرت المشاركة الآن';

  @override
  String get restart => 'إعادة البدء';

  @override
  String get tutorialNodeInstruction => 'هذه عقدة اسحبها إلى أي مكان';

  @override
  String get tutorialEdgesInstruction =>
      'العقد متصلة بحواف وتبقى الحواف مرتبطة بها';

  @override
  String get tutorialSolvedInstruction =>
      'يُحل الرسم البياني عندما لا تتقاطع أي حواف وهذا الرسم محلول بالفعل';
}
