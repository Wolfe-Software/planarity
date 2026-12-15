// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get themes => 'थीम';

  @override
  String get shopThemes => 'थीम की दुकान';

  @override
  String get themeDynamic => 'स्वचालित';

  @override
  String get themeLight => 'हल्की';

  @override
  String get themeDark => 'गहरी';

  @override
  String get themeBlueprint => 'नील-नक्शा';

  @override
  String get plusUpgrade => 'planarity+ में अपग्रेड करें';

  @override
  String get plusStatus => 'स्थिति';

  @override
  String get plusActive => 'सक्रिय';

  @override
  String get plusTitle => 'planarity+';

  @override
  String get plusInactive => 'निष्क्रिय';

  @override
  String get plusCancel => 'planarity+ रद्द करें';

  @override
  String plusRenewsOn(String date) {
    return '$date को नवीनीकरण होगा';
  }

  @override
  String plusAccessEndsOn(String date) {
    return '$date को ऐक्सेस खत्म होगा';
  }

  @override
  String get plusBillingIssue => 'ऐप स्टोर में अपनी बिलिंग की जानकारी जाँचें';

  @override
  String get plusBillingDetails => 'बिलिंग की जानकारी ऐप स्टोर में देखें';

  @override
  String get plusManage => 'सदस्यता प्रबंधित करें';

  @override
  String get plusAppStore => 'ऐप स्टोर';

  @override
  String get plusIncluded => 'planarity+ में शामिल';

  @override
  String get plusAdFree => 'बिना विज्ञापन के खेलें';

  @override
  String get plusBrowseThemes => 'शामिल सभी थीम देखें';

  @override
  String get plusAfterCancel => 'सदस्यता रद्द करने पर';

  @override
  String get plusAfterCancelDescription =>
      'फ़ायदे आम तौर पर सदस्यता की मौजूदा अवधि खत्म होने तक जारी रहते हैं। उसके बाद सिर्फ़ planarity+ से मिली थीम उपलब्ध नहीं होंगी। अलग से खरीदी गई थीम आपकी ही रहेंगी।';

  @override
  String get plusStoreUnavailable => 'ios ऐप में planarity+ की सदस्यता लें';

  @override
  String get plusManagementUnavailable => 'सदस्यता की सेटिंग नहीं खुल सकी';

  @override
  String get purchaseRestore => 'खरीदारियाँ बहाल करें';

  @override
  String get purchaseRestored => 'खरीदारियाँ बहाल हो गईं';

  @override
  String get purchaseNothingToRestore =>
      'इस खाते में बहाल करने के लिए कोई खरीदारी नहीं है';

  @override
  String get purchaseRestoreFailed =>
      'खरीदारियाँ बहाल नहीं हो सकीं। फिर से कोशिश करें।';

  @override
  String get purchaseUnavailable => 'अभी खरीदारी उपलब्ध नहीं है।';

  @override
  String get purchaseMonthly => 'मासिक';

  @override
  String get purchaseAnnual => 'वार्षिक';

  @override
  String get purchaseLifetime => 'आजीवन · एक बार की खरीदारी';

  @override
  String get purchaseWebRecurring =>
      'रद्द करने तक सदस्यताएँ अपने आप नवीनीकृत होती हैं। वेब सदस्यताएँ बिलिंग पोर्टल में प्रबंधित करें।';

  @override
  String get purchaseWebTheme => 'थीम एक बार खरीदें और उसे अपने पास रखें।';

  @override
  String get purchaseWebMemberTheme =>
      'planarity+ की कीमत पर थीम खरीदें और planarity+ के बिना भी उन्हें रखें।';

  @override
  String purchaseRegularPrice(String price) {
    return 'सामान्य कीमत: $price';
  }

  @override
  String get purchasePending =>
      'आपकी खरीदारी की पुष्टि हो रही है। थोड़ी देर बाद फिर देखें।';

  @override
  String get purchaseRetry => 'फिर कोशिश करें';

  @override
  String get membershipChecking => 'पहुँच की जाँच हो रही है…';

  @override
  String get membershipUnavailable => 'पहुँच की जाँच नहीं हो सकी';

  @override
  String get plusWebBillingIssue =>
      'बिलिंग पोर्टल में अपने भुगतान का विवरण देखें';

  @override
  String get plusWebBillingDetails =>
      'सदस्यता का विवरण बिलिंग पोर्टल में देखें';

  @override
  String get plusWebPortal => 'वेब बिलिंग पोर्टल';

  @override
  String get plusWebPortalEmail =>
      'अपनी planarity+ सदस्यता प्रबंधित करने के लिए सदस्यता ईमेल में बिलिंग पोर्टल का लिंक खोलें।';

  @override
  String get blueprintBuy => 'थीम खरीदें';

  @override
  String get blueprintOwned => 'खरीदा गया';

  @override
  String get blueprintIncluded => 'planarity+ में शामिल';

  @override
  String get blueprintPurchaseOnIos => 'iOS पर खरीदने के लिए उपलब्ध';

  @override
  String get themeChristmasTree => 'क्रिसमस ट्री';

  @override
  String get themeConstellation => 'तारामंडल';

  @override
  String get themeKnot => 'गाँठ';

  @override
  String remainingMovesSemantics(int count) {
    return 'बाकी चालें: $count';
  }

  @override
  String get selectedTheme => 'चुनी गई थीम';

  @override
  String currentTheme(String themeName) {
    return 'वर्तमान थीम: $themeName';
  }

  @override
  String get account => 'खाता';

  @override
  String get accountSettings => 'खाता सेटिंग';

  @override
  String get accountDeleted => 'खाता हटा दिया गया';

  @override
  String get accountExistsSignInInstead => 'खाता मौजूद है - साइन इन करें';

  @override
  String addedFriend(String friendName) {
    return '$friendName जोड़ा गया';
  }

  @override
  String addFriendQuestion(String inviterName) {
    return '$inviterName को अपनी मित्र सूची में जोड़ें?';
  }

  @override
  String get addFriend => 'मित्र जोड़ें';

  @override
  String get alreadySignedUp => 'पहले से साइन अप है?';

  @override
  String get anonymousPlayer => 'अनाम खिलाड़ी';

  @override
  String get appleSignInUnavailablePlatform =>
      'इस प्लेटफ़ॉर्म पर Apple साइन-इन उपलब्ध नहीं है';

  @override
  String get appleSignInUnavailableRightNow =>
      'Apple साइन-इन अभी उपलब्ध नहीं है';

  @override
  String get authConfigurationInvalid =>
      'इस ऐप के लिए प्रमाणीकरण कॉन्फ़िगरेशन अमान्य है';

  @override
  String get authConfigurationMissing =>
      'प्रमाणीकरण कॉन्फ़िगरेशन मौजूद नहीं है';

  @override
  String get back => 'वापस';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String continueWithScore(int totalScore) {
    return 'जारी रखें - $totalScore';
  }

  @override
  String get continueWithApple => 'Apple के साथ जारी रखें';

  @override
  String get continueWithGoogle => 'Google के साथ जारी रखें';

  @override
  String get copyInviteLink => 'आमंत्रण लिंक कॉपी करें';

  @override
  String get copyrightNateWolfe => '© nate wolfe';

  @override
  String get createAccountSubtitle => 'अपने ईमेल और पासवर्ड से खाता बनाएँ';

  @override
  String get dailyGraphPuzzle => 'दैनिक ग्राफ पहेली';

  @override
  String levelSubtitleUntangleMoves(int moveCount) {
    return 'ग्राफ को $moveCount चालों में सुलझाएँ';
  }

  @override
  String get levelSubtitleNoCrossings => 'सभी क्रॉसिंग हटाएँ';

  @override
  String get levelSubtitleKeepStreak => 'श्रृंखला जारी रखें';

  @override
  String get levelSubtitlePerfectSolve => 'एक परफ़ेक्ट हल की कोशिश करें';

  @override
  String get dailyScore => 'दैनिक स्कोर';

  @override
  String get decline => 'अस्वीकार करें';

  @override
  String get deleteAccount => 'खाता हटाएँ';

  @override
  String get details => 'विवरण';

  @override
  String get detailsTooLong => 'विवरण 1000 अक्षर या कम होना चाहिए';

  @override
  String get displayName => 'प्रदर्शित नाम';

  @override
  String get downloadOnAppStore => 'App Store से डाउनलोड करें';

  @override
  String get androidTesterBannerTitle => 'प्लैनैरिटी android पर आ रहा है';

  @override
  String get androidTesterBannerBody =>
      'ऐप को रिलीज़ से पहले आज़माकर हमारी मदद करें';

  @override
  String get androidTesterBannerJoin => 'शामिल हों';

  @override
  String get email => 'ईमेल';

  @override
  String get enterEmailAndPassword => 'ईमेल और पासवर्ड दर्ज करें';

  @override
  String get enterEmailFirst => 'पहले अपना ईमेल दर्ज करें';

  @override
  String get enterValidEmail => 'मान्य ईमेल दर्ज करें';

  @override
  String failedNodes(int nodeCount) {
    return 'ग्राफ $nodeCount विफल';
  }

  @override
  String get friendInvite => 'मित्र आमंत्रण';

  @override
  String get friends => 'मित्र';

  @override
  String get global => 'वैश्विक';

  @override
  String get globalSnapshot => 'वैश्विक झलक';

  @override
  String get globalTopScore => 'वैश्विक शीर्ष स्कोर';

  @override
  String get googleSignInUnavailablePlatform =>
      'इस प्लेटफ़ॉर्म पर Google साइन-इन उपलब्ध नहीं है';

  @override
  String get googleSignInNotConfigured =>
      'इस ऐप के लिए Google साइन-इन कॉन्फ़िगर नहीं है';

  @override
  String get googleSignInNotConfiguredIos =>
      'इस iOS ऐप के लिए Google साइन-इन कॉन्फ़िगर नहीं है';

  @override
  String get home => 'होम';

  @override
  String get hideUserName => 'उपयोगकर्ता नाम छिपाएँ';

  @override
  String get ifEmailExistsResetLink =>
      'यदि वह ईमेल मौजूद है, तो हमने रीसेट लिंक भेज दिया है';

  @override
  String get invalidEmailOrPassword => 'ईमेल या पासवर्ड अमान्य है';

  @override
  String get invalidNameTrySomethingElse => 'अमान्य नाम - कुछ और आज़माएँ';

  @override
  String get invite => 'आमंत्रित करें';

  @override
  String get inviteLinkCopied => 'आमंत्रण लिंक कॉपी किया गया';

  @override
  String get leaderboard => 'लीडरबोर्ड';

  @override
  String get lifetimeScore => 'कुल स्कोर';

  @override
  String lifetimeScoreValue(int score) {
    return 'कुल स्कोर $score';
  }

  @override
  String get locked => 'लॉक';

  @override
  String get macosKeychainNotConfigured =>
      'macOS कीचेन एक्सेस कॉन्फ़िगर नहीं है';

  @override
  String get moreOptions => 'अधिक विकल्प';

  @override
  String get networkErrorCheckConnection =>
      'नेटवर्क त्रुटि - अपना कनेक्शन जाँचें';

  @override
  String get newHere => 'नए हैं?';

  @override
  String get noFriendsYet => 'आपने अभी तक कोई मित्र नहीं जोड़ा है';

  @override
  String get noFriendsLeaderboard =>
      'आपने अभी तक कोई मित्र नहीं जोड़ा है - किसी को आमंत्रित करने के लिए अपना प्रोफ़ाइल खोलें';

  @override
  String get noGlobalScoresYet => 'अभी कोई वैश्विक स्कोर नहीं है';

  @override
  String get originalByJohnTantalo => 'john tantalo द्वारा मूल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get passwordMinLength => 'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए';

  @override
  String get passwordTooWeak => 'पासवर्ड बहुत कमजोर है';

  @override
  String get planarity => 'planarity';

  @override
  String get privacyOptions => 'गोपनीयता विकल्प';

  @override
  String get rankingUpdate => 'रैंकिंग अपडेट';

  @override
  String rankingGlobalResult(int globalRank, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'आपने $dateString को वैश्विक स्तर पर #$globalRank स्थान प्राप्त किया';
  }

  @override
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'आपने $dateString को दोस्तों में #$friendRank और वैश्विक स्तर पर #$globalRank स्थान प्राप्त किया';
  }

  @override
  String get planarGraphWikipedia => 'wikipedia: समतलीय ग्राफ';

  @override
  String get pressAgainToDelete => 'हटाने के लिए फिर दबाएँ';

  @override
  String get profileTileOrder => 'achievements account themes friends plus';

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String get profileSubtitle =>
      'अपना नाम प्रोफ़ाइल में कैसे दिखे, इसे अपडेट करें';

  @override
  String get reason => 'कारण';

  @override
  String get remove => 'हटाएँ';

  @override
  String removeFriendQuestion(String displayName) {
    return '$displayName को अपनी मित्र सूची से हटाएँ?';
  }

  @override
  String get removeFriend => 'मित्र हटाएँ';

  @override
  String get reportPlayer => 'खिलाड़ी की रिपोर्ट करें';

  @override
  String get reportSubmitted => 'रिपोर्ट भेजी गई';

  @override
  String get reportSubmittedUnableRemoveFriend =>
      'रिपोर्ट भेजी गई - मित्र को हटाया नहीं जा सका';

  @override
  String get resetPassword => 'पासवर्ड रीसेट करें';

  @override
  String get share => 'साझा करें';

  @override
  String get shareInvitePrompt =>
      'मित्र को आमंत्रित करने के लिए यह QR कोड या लिंक साझा करें';

  @override
  String get shareUnavailableBuild => 'इस बिल्ड में साझा करना उपलब्ध नहीं है';

  @override
  String get signIn => 'साइन इन';

  @override
  String get signInAgainBeforeDeleting =>
      'अपना खाता हटाने से पहले फिर से साइन इन करें';

  @override
  String get signInMethodNotEnabled => 'यह साइन-इन तरीका सक्षम नहीं है';

  @override
  String get signInSubtitle => 'अपने ईमेल और पासवर्ड से साइन इन करें';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get guestRankTitle => 'अपनी रैंक देखें';

  @override
  String get guestRankDescription =>
      'दुनिया भर के खिलाड़ियों से मुकाबला करने के लिए मुफ़्त खाता बनाएँ';

  @override
  String get signUp => 'साइन अप';

  @override
  String get signUpToCompete => ' अपने मित्रों से प्रतिस्पर्धा करने के लिए';

  @override
  String solvedNodes(int nodeCount) {
    return 'ग्राफ $nodeCount हल हुआ';
  }

  @override
  String get start => 'शुरू करें';

  @override
  String get submit => 'भेजें';

  @override
  String get thisPlayer => 'यह खिलाड़ी';

  @override
  String get tooManyAttempts => 'बहुत अधिक प्रयास - बाद में फिर कोशिश करें';

  @override
  String get unableAuthenticateRightNow => 'अभी प्रमाणीकरण नहीं हो सका';

  @override
  String get unableCreateAccountRightNow => 'अभी खाता नहीं बनाया जा सका';

  @override
  String get unableCreateProfileRightNow =>
      'अभी आपका प्रोफ़ाइल नहीं बनाया जा सका';

  @override
  String get unableDeleteAccountRightNow => 'अभी आपका खाता हटाया नहीं जा सका';

  @override
  String get unableDeleteProfileRightNow =>
      'अभी आपका प्रोफ़ाइल हटाया नहीं जा सका';

  @override
  String get unableLoadFriendsLeaderboard =>
      'अभी मित्र लीडरबोर्ड लोड नहीं हो सका';

  @override
  String get unableLoadGlobalLeaderboard =>
      'अभी वैश्विक लीडरबोर्ड लोड नहीं हो सका';

  @override
  String get unableSendResetEmailRightNow => 'अभी रीसेट ईमेल नहीं भेजा जा सका';

  @override
  String get unableSubmitReportRightNow => 'अभी रिपोर्ट नहीं भेजी जा सकी';

  @override
  String get unableUpdateHiddenNames => 'छिपे नाम अपडेट नहीं किए जा सके';

  @override
  String get unableCreateAccountNoUser => 'अभी खाता नहीं बनाया जा सका';

  @override
  String get unhideUserName => 'उपयोगकर्ता नाम दिखाएँ';

  @override
  String get you => 'आप';

  @override
  String get youAndYourFriends => 'आप और आपके मित्र';

  @override
  String get youAlreadyReportedPlayer => 'आप इस खिलाड़ी की रिपोर्ट कर चुके हैं';

  @override
  String get youCantAddYourself => 'आप स्वयं को नहीं जोड़ सकते';

  @override
  String get yourGlobalPosition => 'आपकी वैश्विक स्थिति';

  @override
  String get yourNewFriend => 'आपका नया मित्र';

  @override
  String get friendAlreadyInList => 'यह मित्र पहले से आपकी सूची में है';

  @override
  String get friendInviteNoLongerValid => 'वह मित्र आमंत्रण अब मान्य नहीं है';

  @override
  String get about => 'परिचय';

  @override
  String get aboutPlanarityTitle => 'समतलीयता क्या है';

  @override
  String get aboutDefinitions => 'परिभाषाएँ';

  @override
  String get aboutGraphTerm => 'ग्राफ़';

  @override
  String get aboutGraphDefinition =>
      'शीर्षों का एक समुच्चय और उन शीर्षों के बीच के किनारों का एक समुच्चय';

  @override
  String get aboutVertexTerm => 'शीर्ष';

  @override
  String get aboutVertexDefinition =>
      'उन वस्तुओं में से एक जिन्हें हम बिंदु के रूप में दिखाना चुनते हैं';

  @override
  String get aboutEdgeTerm => 'किनारा';

  @override
  String get aboutEdgeDefinition =>
      'दो अलग शीर्षों की एक जोड़ी जिसमें क्रम मायने नहीं रखता और जिसे हम रेखाखंड के रूप में दिखाना चुनते हैं';

  @override
  String get aboutPlanarityTerm => 'समतलीयता';

  @override
  String get aboutPlanarityDefinition =>
      'ग्राफ़ को समतल पर इस तरह बनाने की क्षमता कि हर शीर्ष अलग बिंदु पर हो और किनारे सिर्फ़ साझा सिरों पर मिलें और किसी दूसरे शीर्ष से न गुज़रें';

  @override
  String get aboutSharedVertex => 'साझा सिरा';

  @override
  String get aboutCrossing => 'किनारों का प्रतिच्छेद';

  @override
  String get aboutPlanarTitle => 'एक चक्र समतलीय है';

  @override
  String get aboutPlanarDescription =>
      'चक्र कम से कम तीन किनारों के साथ चलता है और किसी अन्य शीर्ष को दोहराए बिना पहले शीर्ष पर लौटता है। उसके शीर्षों को क्रम से किसी बहुभुज के चारों ओर रखें और किनारों को उसकी भुजाओं पर बनाएँ। कोई किनारा दूसरे को नहीं काटेगा। वर्ग चार शीर्षों का उदाहरण है।';

  @override
  String get aboutSquare => 'बिना प्रतिच्छेद का एक चित्र';

  @override
  String get aboutPractice => 'उसी ग्राफ़ को सुलझाने के लिए शीर्षों को खींचें';

  @override
  String get aboutNoCrossings => 'कोई प्रतिच्छेद नहीं';

  @override
  String get aboutCrossingsRemain => 'अब भी प्रतिच्छेद हैं';

  @override
  String get aboutSeparateVertices =>
      'एक-दूसरे पर आए शीर्षों और किनारों को अलग करें';

  @override
  String aboutVertex(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'शीर्ष $numberString';
  }

  @override
  String get aboutVertexHint =>
      'इस शीर्ष को हिलाने के लिए तीर वाली कुंजियों का उपयोग करें';

  @override
  String get aboutStartPolygon => 'बहुभुज के चारों ओर पास-पास के शीर्ष जोड़ें';

  @override
  String get aboutKeepEdge => 'जो किनारा किसी और को न काटे उसे रखें';

  @override
  String get aboutRejectEdge => 'जो किनारा किसी और को काटे उसे छोड़ दें';

  @override
  String get aboutGenerationTitle => 'खेल समतलीय ग्राफ़ कैसे बनाता है';

  @override
  String get aboutGenerationStart =>
      'शीर्षों को वर्ग जैसे किसी उत्तल बहुभुज के कोनों पर रखें। पड़ोसी शीर्षों को बहुभुज की भुजाओं के साथ जोड़ने पर किनारे एक दूसरे को नहीं काटते।';

  @override
  String get aboutGenerationRule =>
      'फिर विकर्ण जोड़ने की कोशिश करें। साझा सिरा न रखने वाले दो विकर्ण ठीक तभी एक दूसरे को काटते हैं जब उनके सिरे बहुभुज के चारों ओर बारी बारी से आते हैं। इस नियम से खेल हर उस विकर्ण को छोड़ देता है जो पहले से चुने गए किसी किनारे को काटता।';

  @override
  String get aboutPuzzleDescription =>
      'हर किनारा जोड़ने के बाद भी कोई किनारा दूसरे को नहीं काटता। इसलिए बना हुआ ग्राफ़ समतलीय है। फिर खेल किनारे बदले बिना शीर्षों को बिखेरता है। मूल व्यवस्था अब भी काम करती है।\n\nपहले तीन स्तर एक बिंदु, एक किनारे और एक त्रिभुज से शुरू होते हैं। तीनों के चित्र में किनारे पहले से ही एक दूसरे को नहीं काटते।';

  @override
  String get aboutImpossibleTitle => 'कुछ ग्राफ़ समतलीय नहीं हैं';

  @override
  String get aboutImpossibleDescription =>
      'छह शीर्षों को तीन-तीन के दो समूहों में बाँटें। एक समूह के हर शीर्ष को दूसरे समूह के हर शीर्ष से जोड़ें। इससे नौ किनारे बनते हैं। यह ग्राफ़ समतलीय नहीं है।';

  @override
  String get aboutWhy => 'प्रमाण';

  @override
  String get aboutImpossibleProof =>
      'मान लें कि ग्राफ़ बिना प्रतिच्छेद के बनाया जा सकता है। ऑयलर के सूत्र से इस छह शीर्षों और नौ किनारों वाले संयोजित ग्राफ़ में बाहरी क्षेत्र समेत पाँच क्षेत्र होंगे।\n\nहर किनारा किसी चक्र में है और हर चक्र दोनों समूहों से बारी-बारी गुज़रता है। इसलिए हर क्षेत्र की सीमा को किनारों के कम से कम चार पार्श्व चाहिए और पाँच क्षेत्रों को कम से कम बीस। मगर नौ किनारों के केवल अठारह पार्श्व हैं। यह एक विरोधाभास है।';

  @override
  String get goal => 'लक्ष्य';

  @override
  String get goalDescription =>
      'हर दिन कम से कम चालों में जितने हो सकें उतने ग्राफ हल करें';

  @override
  String get aboutPuzzleTitle => 'हर समतलीय ग्राफ़ का हल क्यों है';

  @override
  String get aboutSolutionDescription =>
      'समतल चित्र में किनारे घुमावदार हो सकते हैं। खेल में किनारे सीधे होते हैं। फारी के प्रमेय के अनुसार हर परिमित सरल समतलीय ग्राफ़ को सीधे किनारों से भी इस तरह बना सकते हैं कि कोई किनारा दूसरे को न काटे।\n\nचित्र का आकार बोर्ड के अनुसार बदलें और हर शीर्ष को उसकी जगह ले जाएँ। किनारे वही रहते हैं लेकिन अब वे एक दूसरे को नहीं काटते और पहेली हल हो जाती है।';

  @override
  String get planarGraphDescription =>
      'planarity में हर ग्राफ हल हो सकता है क्योंकि वह समतलीय ग्राफ है। समतलीय ग्राफ ऐसा ग्राफ है जिसे सपाट सतह पर इस तरह बनाया जा सकता है कि किनारे न कटें, सिवाय जहाँ वे साझा शीर्षों पर मिलते हैं।';

  @override
  String get reportReasonInappropriateDisplayName => 'अनुचित प्रदर्शित नाम';

  @override
  String get reportReasonAbuse => 'दुर्व्यवहार या उत्पीड़न';

  @override
  String get reportReasonImpersonation => 'प्रतिरूपण';

  @override
  String get reportReasonSpam => 'स्पैम या धोखाधड़ी';

  @override
  String get reportReasonOther => 'अन्य';

  @override
  String nodesCount(int count) {
    return '$count नोड';
  }

  @override
  String movesCount(int count) {
    return '$count चालें';
  }

  @override
  String scoreValue(int score) {
    return 'स्कोर $score';
  }

  @override
  String graphUnsolvedSemantics(int level) {
    return 'ग्राफ $level, अनसुलझा, खेलें';
  }

  @override
  String graphSolvedSemantics(int level, int moves, int score) {
    return 'ग्राफ $level, $moves चालों में हल किया गया, स्कोर $score, फिर से खेलें';
  }

  @override
  String graphBlockedSemantics(int level) {
    return 'ग्राफ $level, लॉक है';
  }

  @override
  String graphReplayInProgressSemantics(int level) {
    return 'ग्राफ $level, दोबारा खेलना जारी है, आगे बढ़ें';
  }

  @override
  String get replay => 'फिर से खेलें';

  @override
  String replayGraphQuestion(int level) {
    return 'ग्राफ $level फिर से खेलें';
  }

  @override
  String get replayWarning =>
      'हल होने तक - स्कोर 0 पर रीसेट होगा और आगे के ग्राफ लॉक रहेंगे';

  @override
  String get resetAndReplay => 'रीसेट करके फिर खेलें';

  @override
  String get unableSaveProgress => 'अभी प्रगति सहेजी नहीं जा सकी';

  @override
  String get saveYourProgress => 'अपनी प्रगति सहेजें';

  @override
  String get saveProgressDescription =>
      'आज के ग्राफ और उपलब्धियाँ सभी डिवाइस पर बनाए रखने के लिए मुफ़्त साइन अप करें।';

  @override
  String get achievements => 'उपलब्धियाँ';

  @override
  String get achievementFirstStepTitle => 'पहला कदम';

  @override
  String get achievementFirstStepDescription => 'अपना पहला ग्राफ हल करें';

  @override
  String get achievementPracticeTitle => 'अभ्यास';

  @override
  String get achievementPracticeDescription => '8 ग्राफ हल करें';

  @override
  String get achievementPersistenceTitle => 'दृढ़ता';

  @override
  String get achievementPersistenceDescription => '16 ग्राफ हल करें';

  @override
  String get achievementDedicationTitle => 'समर्पण';

  @override
  String get achievementDedicationDescription => '32 ग्राफ हल करें';

  @override
  String get achievementPlanarityTitle => 'समतलीयता';

  @override
  String get achievementPlanarityDescription => '64 ग्राफ हल करें';

  @override
  String get achievementEfficientTitle => 'कुशल';

  @override
  String get achievementEfficientDescription =>
      'कम से कम 2 चालें बचाकर एक ग्राफ हल करें';

  @override
  String get achievementPreciseTitle => 'सटीक';

  @override
  String get achievementPreciseDescription =>
      'कम से कम 4 चालें बचाकर एक ग्राफ हल करें';

  @override
  String get achievementOptimalTitle => 'सर्वोत्तम';

  @override
  String get achievementOptimalDescription =>
      'अधिकतम संभव चालें बचाकर एक ग्राफ हल करें';

  @override
  String get achievementCloseCallTitle => 'बाल-बाल';

  @override
  String get achievementCloseCallDescription =>
      'कोई चाल बचाए बिना एक ग्राफ हल करें';

  @override
  String get achievementSecondAttemptTitle => 'दूसरा प्रयास';

  @override
  String get achievementSecondAttemptDescription =>
      'हल किया हुआ ग्राफ फिर से खेलें';

  @override
  String get achievementImprovementTitle => 'सुधार';

  @override
  String get achievementImprovementDescription =>
      'फिर से खेलकर अपना पिछला स्कोर पार करें';

  @override
  String get achievementRedemptionTitle => 'वापसी';

  @override
  String get achievementRedemptionDescription =>
      'जिस ग्राफ पर पहले 0 स्कोर मिला था, उसे फिर से खेलकर शून्य से अधिक स्कोर पाएँ';

  @override
  String get achievementPerfectedTitle => 'पूर्णता';

  @override
  String get achievementPerfectedDescription =>
      'हल किए हुए ग्राफ को फिर से खेलकर उसके अधिकतम संभव स्कोर तक सुधारें';

  @override
  String get unableLoadProfile => 'अभी आपकी प्रोफ़ाइल लोड नहीं की जा सकी';

  @override
  String get unableShareRightNow => 'अभी साझा नहीं किया जा सका';

  @override
  String get restart => 'फिर से शुरू करें';

  @override
  String get tutorialNodeInstruction => 'यह एक नोड है इसे कहीं भी खींचें';

  @override
  String get tutorialEdgesInstruction =>
      'नोड किनारों से जुड़े होते हैं किनारे नोड से जुड़े रहते हैं';

  @override
  String get tutorialSolvedInstruction =>
      'जब किनारे एक-दूसरे को नहीं काटते तब ग्राफ हल हो जाता है यह ग्राफ पहले से हल है';
}
