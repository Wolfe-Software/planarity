import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @themes.
  ///
  /// In en, this message translates to:
  /// **'themes'**
  String get themes;

  /// No description provided for @shopThemes.
  ///
  /// In en, this message translates to:
  /// **'shop themes'**
  String get shopThemes;

  /// No description provided for @themeDynamic.
  ///
  /// In en, this message translates to:
  /// **'dynamic'**
  String get themeDynamic;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'dark'**
  String get themeDark;

  /// No description provided for @themeBlueprint.
  ///
  /// In en, this message translates to:
  /// **'blueprint'**
  String get themeBlueprint;

  /// No description provided for @plusUpgrade.
  ///
  /// In en, this message translates to:
  /// **'upgrade to planarity+'**
  String get plusUpgrade;

  /// No description provided for @plusStatus.
  ///
  /// In en, this message translates to:
  /// **'status'**
  String get plusStatus;

  /// No description provided for @plusActive.
  ///
  /// In en, this message translates to:
  /// **'active'**
  String get plusActive;

  /// No description provided for @plusTitle.
  ///
  /// In en, this message translates to:
  /// **'planarity+'**
  String get plusTitle;

  /// No description provided for @plusInactive.
  ///
  /// In en, this message translates to:
  /// **'inactive'**
  String get plusInactive;

  /// No description provided for @plusCancel.
  ///
  /// In en, this message translates to:
  /// **'cancel planarity+'**
  String get plusCancel;

  /// No description provided for @plusRenewsOn.
  ///
  /// In en, this message translates to:
  /// **'renews on {date}'**
  String plusRenewsOn(String date);

  /// No description provided for @plusAccessEndsOn.
  ///
  /// In en, this message translates to:
  /// **'access ends on {date}'**
  String plusAccessEndsOn(String date);

  /// No description provided for @plusBillingIssue.
  ///
  /// In en, this message translates to:
  /// **'check your billing details in the app store'**
  String get plusBillingIssue;

  /// No description provided for @plusBillingDetails.
  ///
  /// In en, this message translates to:
  /// **'see the app store for billing details'**
  String get plusBillingDetails;

  /// No description provided for @plusManage.
  ///
  /// In en, this message translates to:
  /// **'manage subscription'**
  String get plusManage;

  /// No description provided for @plusAppStore.
  ///
  /// In en, this message translates to:
  /// **'app store'**
  String get plusAppStore;

  /// No description provided for @plusIncluded.
  ///
  /// In en, this message translates to:
  /// **'included with planarity+'**
  String get plusIncluded;

  /// No description provided for @plusAdFree.
  ///
  /// In en, this message translates to:
  /// **'ad-free play'**
  String get plusAdFree;

  /// No description provided for @plusBrowseThemes.
  ///
  /// In en, this message translates to:
  /// **'browse all included themes'**
  String get plusBrowseThemes;

  /// No description provided for @plusAfterCancel.
  ///
  /// In en, this message translates to:
  /// **'if you cancel'**
  String get plusAfterCancel;

  /// No description provided for @plusAfterCancelDescription.
  ///
  /// In en, this message translates to:
  /// **'benefits normally continue until the current subscription period ends. themes unlocked only through planarity+ will no longer be available. any themes you bought separately are still yours.'**
  String get plusAfterCancelDescription;

  /// No description provided for @plusStoreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'subscribe to planarity+ in the ios app'**
  String get plusStoreUnavailable;

  /// No description provided for @plusManagementUnavailable.
  ///
  /// In en, this message translates to:
  /// **'could not open subscription settings'**
  String get plusManagementUnavailable;

  /// No description provided for @purchaseRestore.
  ///
  /// In en, this message translates to:
  /// **'restore purchases'**
  String get purchaseRestore;

  /// No description provided for @purchaseRestored.
  ///
  /// In en, this message translates to:
  /// **'purchases restored'**
  String get purchaseRestored;

  /// No description provided for @purchaseNothingToRestore.
  ///
  /// In en, this message translates to:
  /// **'no purchases to restore for this account'**
  String get purchaseNothingToRestore;

  /// No description provided for @purchaseRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'couldn’t restore purchases. try again.'**
  String get purchaseRestoreFailed;

  /// No description provided for @purchaseUnavailable.
  ///
  /// In en, this message translates to:
  /// **'purchases are unavailable right now.'**
  String get purchaseUnavailable;

  /// No description provided for @purchaseMonthly.
  ///
  /// In en, this message translates to:
  /// **'monthly'**
  String get purchaseMonthly;

  /// No description provided for @purchaseAnnual.
  ///
  /// In en, this message translates to:
  /// **'annual'**
  String get purchaseAnnual;

  /// No description provided for @purchaseLifetime.
  ///
  /// In en, this message translates to:
  /// **'lifetime · one-time purchase'**
  String get purchaseLifetime;

  /// No description provided for @purchaseWebRecurring.
  ///
  /// In en, this message translates to:
  /// **'subscriptions renew automatically until canceled. manage web subscriptions in the billing portal.'**
  String get purchaseWebRecurring;

  /// No description provided for @purchaseWebTheme.
  ///
  /// In en, this message translates to:
  /// **'buy a theme once and keep it.'**
  String get purchaseWebTheme;

  /// No description provided for @purchaseWebMemberTheme.
  ///
  /// In en, this message translates to:
  /// **'buy themes at your planarity+ price and keep them even without planarity+.'**
  String get purchaseWebMemberTheme;

  /// No description provided for @purchaseRegularPrice.
  ///
  /// In en, this message translates to:
  /// **'regular price: {price}'**
  String purchaseRegularPrice(String price);

  /// No description provided for @purchasePending.
  ///
  /// In en, this message translates to:
  /// **'your purchase is being confirmed. check back shortly.'**
  String get purchasePending;

  /// No description provided for @purchaseRetry.
  ///
  /// In en, this message translates to:
  /// **'try again'**
  String get purchaseRetry;

  /// No description provided for @membershipChecking.
  ///
  /// In en, this message translates to:
  /// **'checking access…'**
  String get membershipChecking;

  /// No description provided for @membershipUnavailable.
  ///
  /// In en, this message translates to:
  /// **'couldn’t check access'**
  String get membershipUnavailable;

  /// No description provided for @plusWebBillingIssue.
  ///
  /// In en, this message translates to:
  /// **'check your payment details in the billing portal'**
  String get plusWebBillingIssue;

  /// No description provided for @plusWebBillingDetails.
  ///
  /// In en, this message translates to:
  /// **'see the billing portal for subscription details'**
  String get plusWebBillingDetails;

  /// No description provided for @plusWebPortal.
  ///
  /// In en, this message translates to:
  /// **'web billing portal'**
  String get plusWebPortal;

  /// No description provided for @plusWebPortalEmail.
  ///
  /// In en, this message translates to:
  /// **'open the billing portal link in your subscription email to manage your planarity+ subscription.'**
  String get plusWebPortalEmail;

  /// No description provided for @blueprintBuy.
  ///
  /// In en, this message translates to:
  /// **'buy blueprint'**
  String get blueprintBuy;

  /// No description provided for @blueprintOwned.
  ///
  /// In en, this message translates to:
  /// **'owned'**
  String get blueprintOwned;

  /// No description provided for @blueprintIncluded.
  ///
  /// In en, this message translates to:
  /// **'included with planarity+'**
  String get blueprintIncluded;

  /// No description provided for @blueprintPurchaseOnIos.
  ///
  /// In en, this message translates to:
  /// **'available to buy on ios'**
  String get blueprintPurchaseOnIos;

  /// No description provided for @themeChristmasTree.
  ///
  /// In en, this message translates to:
  /// **'christmas tree'**
  String get themeChristmasTree;

  /// No description provided for @themeConstellation.
  ///
  /// In en, this message translates to:
  /// **'constellation'**
  String get themeConstellation;

  /// No description provided for @themeKnot.
  ///
  /// In en, this message translates to:
  /// **'knot'**
  String get themeKnot;

  /// No description provided for @remainingMovesSemantics.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {1 move remaining} other {{count} moves remaining}}'**
  String remainingMovesSemantics(int count);

  /// No description provided for @selectedTheme.
  ///
  /// In en, this message translates to:
  /// **'selected theme'**
  String get selectedTheme;

  /// No description provided for @currentTheme.
  ///
  /// In en, this message translates to:
  /// **'current theme: {themeName}'**
  String currentTheme(String themeName);

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'account'**
  String get account;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'account settings'**
  String get accountSettings;

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'account deleted'**
  String get accountDeleted;

  /// No description provided for @accountExistsSignInInstead.
  ///
  /// In en, this message translates to:
  /// **'account exists - sign in instead'**
  String get accountExistsSignInInstead;

  /// No description provided for @addedFriend.
  ///
  /// In en, this message translates to:
  /// **'added {friendName}'**
  String addedFriend(String friendName);

  /// No description provided for @addFriendQuestion.
  ///
  /// In en, this message translates to:
  /// **'add {inviterName} to your friends list?'**
  String addFriendQuestion(String inviterName);

  /// No description provided for @addFriend.
  ///
  /// In en, this message translates to:
  /// **'add friend'**
  String get addFriend;

  /// No description provided for @alreadySignedUp.
  ///
  /// In en, this message translates to:
  /// **'already signed up?'**
  String get alreadySignedUp;

  /// No description provided for @anonymousPlayer.
  ///
  /// In en, this message translates to:
  /// **'anonymous player'**
  String get anonymousPlayer;

  /// No description provided for @appleSignInUnavailablePlatform.
  ///
  /// In en, this message translates to:
  /// **'apple sign-in is not available on this platform'**
  String get appleSignInUnavailablePlatform;

  /// No description provided for @appleSignInUnavailableRightNow.
  ///
  /// In en, this message translates to:
  /// **'apple sign-in is not available right now'**
  String get appleSignInUnavailableRightNow;

  /// No description provided for @authConfigurationInvalid.
  ///
  /// In en, this message translates to:
  /// **'auth configuration is invalid for this app'**
  String get authConfigurationInvalid;

  /// No description provided for @authConfigurationMissing.
  ///
  /// In en, this message translates to:
  /// **'auth configuration is missing'**
  String get authConfigurationMissing;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'back'**
  String get back;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'cancel'**
  String get cancel;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'continue'**
  String get continueLabel;

  /// No description provided for @continueWithScore.
  ///
  /// In en, this message translates to:
  /// **'continue - {totalScore}'**
  String continueWithScore(int totalScore);

  /// No description provided for @continueWithApple.
  ///
  /// In en, this message translates to:
  /// **'continue with Apple'**
  String get continueWithApple;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @copyInviteLink.
  ///
  /// In en, this message translates to:
  /// **'copy invite link'**
  String get copyInviteLink;

  /// No description provided for @copyrightNateWolfe.
  ///
  /// In en, this message translates to:
  /// **'© nate wolfe'**
  String get copyrightNateWolfe;

  /// No description provided for @createAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'create an account with your email and password.'**
  String get createAccountSubtitle;

  /// No description provided for @dailyGraphPuzzle.
  ///
  /// In en, this message translates to:
  /// **'daily graph puzzle'**
  String get dailyGraphPuzzle;

  /// No description provided for @levelSubtitleUntangleMoves.
  ///
  /// In en, this message translates to:
  /// **'{moveCount, plural, one {untangle the graph in 1 move} other {untangle the graph in {moveCount} moves}}'**
  String levelSubtitleUntangleMoves(int moveCount);

  /// No description provided for @levelSubtitleNoCrossings.
  ///
  /// In en, this message translates to:
  /// **'get rid of all the crossings'**
  String get levelSubtitleNoCrossings;

  /// No description provided for @levelSubtitleKeepStreak.
  ///
  /// In en, this message translates to:
  /// **'keep the streak going'**
  String get levelSubtitleKeepStreak;

  /// No description provided for @levelSubtitlePerfectSolve.
  ///
  /// In en, this message translates to:
  /// **'chase a perfect solve'**
  String get levelSubtitlePerfectSolve;

  /// No description provided for @dailyScore.
  ///
  /// In en, this message translates to:
  /// **'daily score'**
  String get dailyScore;

  /// No description provided for @decline.
  ///
  /// In en, this message translates to:
  /// **'decline'**
  String get decline;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'delete account'**
  String get deleteAccount;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'details'**
  String get details;

  /// No description provided for @detailsTooLong.
  ///
  /// In en, this message translates to:
  /// **'details must be 1000 characters or less'**
  String get detailsTooLong;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'display name'**
  String get displayName;

  /// No description provided for @downloadOnAppStore.
  ///
  /// In en, this message translates to:
  /// **'download on the App Store'**
  String get downloadOnAppStore;

  /// No description provided for @androidTesterBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'planarity is coming to android'**
  String get androidTesterBannerTitle;

  /// No description provided for @androidTesterBannerBody.
  ///
  /// In en, this message translates to:
  /// **'help by becoming an early tester'**
  String get androidTesterBannerBody;

  /// No description provided for @androidTesterBannerJoin.
  ///
  /// In en, this message translates to:
  /// **'join'**
  String get androidTesterBannerJoin;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'email'**
  String get email;

  /// No description provided for @enterEmailAndPassword.
  ///
  /// In en, this message translates to:
  /// **'enter email and password'**
  String get enterEmailAndPassword;

  /// No description provided for @enterEmailFirst.
  ///
  /// In en, this message translates to:
  /// **'enter your email first'**
  String get enterEmailFirst;

  /// No description provided for @enterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'enter a valid email'**
  String get enterValidEmail;

  /// No description provided for @failedNodes.
  ///
  /// In en, this message translates to:
  /// **'graph {nodeCount} failed'**
  String failedNodes(int nodeCount);

  /// No description provided for @friendInvite.
  ///
  /// In en, this message translates to:
  /// **'friend invite'**
  String get friendInvite;

  /// No description provided for @friends.
  ///
  /// In en, this message translates to:
  /// **'friends'**
  String get friends;

  /// No description provided for @global.
  ///
  /// In en, this message translates to:
  /// **'global'**
  String get global;

  /// No description provided for @globalSnapshot.
  ///
  /// In en, this message translates to:
  /// **'global snapshot'**
  String get globalSnapshot;

  /// No description provided for @globalTopScore.
  ///
  /// In en, this message translates to:
  /// **'global top score'**
  String get globalTopScore;

  /// No description provided for @googleSignInUnavailablePlatform.
  ///
  /// In en, this message translates to:
  /// **'google sign-in is not available on this platform'**
  String get googleSignInUnavailablePlatform;

  /// No description provided for @googleSignInNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'google sign-in is not configured for this app'**
  String get googleSignInNotConfigured;

  /// No description provided for @googleSignInNotConfiguredIos.
  ///
  /// In en, this message translates to:
  /// **'google sign-in is not configured for this iOS app'**
  String get googleSignInNotConfiguredIos;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'home'**
  String get home;

  /// No description provided for @hideUserName.
  ///
  /// In en, this message translates to:
  /// **'hide user name'**
  String get hideUserName;

  /// No description provided for @ifEmailExistsResetLink.
  ///
  /// In en, this message translates to:
  /// **'if that email exists, we sent a reset link'**
  String get ifEmailExistsResetLink;

  /// No description provided for @invalidEmailOrPassword.
  ///
  /// In en, this message translates to:
  /// **'invalid email or password'**
  String get invalidEmailOrPassword;

  /// No description provided for @invalidNameTrySomethingElse.
  ///
  /// In en, this message translates to:
  /// **'invalid name - try something else'**
  String get invalidNameTrySomethingElse;

  /// No description provided for @invite.
  ///
  /// In en, this message translates to:
  /// **'invite'**
  String get invite;

  /// No description provided for @inviteLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'invite link copied'**
  String get inviteLinkCopied;

  /// No description provided for @leaderboard.
  ///
  /// In en, this message translates to:
  /// **'leaderboard'**
  String get leaderboard;

  /// No description provided for @lifetimeScore.
  ///
  /// In en, this message translates to:
  /// **'lifetime score'**
  String get lifetimeScore;

  /// No description provided for @lifetimeScoreValue.
  ///
  /// In en, this message translates to:
  /// **'lifetime score {score}'**
  String lifetimeScoreValue(int score);

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'locked'**
  String get locked;

  /// No description provided for @macosKeychainNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'macos keychain access is not configured'**
  String get macosKeychainNotConfigured;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'more options'**
  String get moreOptions;

  /// No description provided for @networkErrorCheckConnection.
  ///
  /// In en, this message translates to:
  /// **'network error - check your connection'**
  String get networkErrorCheckConnection;

  /// No description provided for @newHere.
  ///
  /// In en, this message translates to:
  /// **'new here?'**
  String get newHere;

  /// No description provided for @noFriendsYet.
  ///
  /// In en, this message translates to:
  /// **'you haven\'t added any friends yet'**
  String get noFriendsYet;

  /// No description provided for @noFriendsLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'you haven\'t added any friends yet - open your profile to invite someone'**
  String get noFriendsLeaderboard;

  /// No description provided for @noGlobalScoresYet.
  ///
  /// In en, this message translates to:
  /// **'no global scores yet'**
  String get noGlobalScoresYet;

  /// No description provided for @originalByJohnTantalo.
  ///
  /// In en, this message translates to:
  /// **'original by john tantalo'**
  String get originalByJohnTantalo;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'password'**
  String get password;

  /// No description provided for @passwordMinLength.
  ///
  /// In en, this message translates to:
  /// **'password must be at least 6 characters'**
  String get passwordMinLength;

  /// No description provided for @passwordTooWeak.
  ///
  /// In en, this message translates to:
  /// **'password is too weak'**
  String get passwordTooWeak;

  /// No description provided for @planarity.
  ///
  /// In en, this message translates to:
  /// **'planarity'**
  String get planarity;

  /// No description provided for @privacyOptions.
  ///
  /// In en, this message translates to:
  /// **'privacy options'**
  String get privacyOptions;

  /// No description provided for @rankingUpdate.
  ///
  /// In en, this message translates to:
  /// **'ranking update'**
  String get rankingUpdate;

  /// No description provided for @rankingGlobalResult.
  ///
  /// In en, this message translates to:
  /// **'you ranked #{globalRank} globally on {date}'**
  String rankingGlobalResult(int globalRank, DateTime date);

  /// No description provided for @rankingFriendsAndGlobalResult.
  ///
  /// In en, this message translates to:
  /// **'you ranked #{friendRank} among friends and #{globalRank} globally on {date}'**
  String rankingFriendsAndGlobalResult(
    int friendRank,
    int globalRank,
    DateTime date,
  );

  /// No description provided for @planarGraphWikipedia.
  ///
  /// In en, this message translates to:
  /// **'wikipedia: planar graph'**
  String get planarGraphWikipedia;

  /// No description provided for @pressAgainToDelete.
  ///
  /// In en, this message translates to:
  /// **'press again to delete'**
  String get pressAgainToDelete;

  /// Order the five untranslated IDs by the alphabetical order of the localized Profile tile labels. Keep the IDs space-separated and do not translate them.
  ///
  /// In en, this message translates to:
  /// **'account achievements friends plus themes'**
  String get profileTileOrder;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'profile'**
  String get profile;

  /// No description provided for @profileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'update how your name appears in your profile'**
  String get profileSubtitle;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'reason'**
  String get reason;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'remove'**
  String get remove;

  /// No description provided for @removeFriendQuestion.
  ///
  /// In en, this message translates to:
  /// **'remove {displayName} from your friends list?'**
  String removeFriendQuestion(String displayName);

  /// No description provided for @removeFriend.
  ///
  /// In en, this message translates to:
  /// **'remove friend'**
  String get removeFriend;

  /// No description provided for @reportPlayer.
  ///
  /// In en, this message translates to:
  /// **'report player'**
  String get reportPlayer;

  /// No description provided for @reportSubmitted.
  ///
  /// In en, this message translates to:
  /// **'report submitted'**
  String get reportSubmitted;

  /// No description provided for @reportSubmittedUnableRemoveFriend.
  ///
  /// In en, this message translates to:
  /// **'report submitted - unable to remove friend'**
  String get reportSubmittedUnableRemoveFriend;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'reset password'**
  String get resetPassword;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'share'**
  String get share;

  /// No description provided for @shareInvitePrompt.
  ///
  /// In en, this message translates to:
  /// **'share this QR code or link to invite a friend'**
  String get shareInvitePrompt;

  /// No description provided for @shareUnavailableBuild.
  ///
  /// In en, this message translates to:
  /// **'share is unavailable on this build'**
  String get shareUnavailableBuild;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'sign in'**
  String get signIn;

  /// No description provided for @signInAgainBeforeDeleting.
  ///
  /// In en, this message translates to:
  /// **'sign in again before deleting your account'**
  String get signInAgainBeforeDeleting;

  /// No description provided for @signInMethodNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'this sign-in method is not enabled'**
  String get signInMethodNotEnabled;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'sign in with your email and password'**
  String get signInSubtitle;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'sign out'**
  String get signOut;

  /// No description provided for @guestRankTitle.
  ///
  /// In en, this message translates to:
  /// **'see where you rank'**
  String get guestRankTitle;

  /// No description provided for @guestRankDescription.
  ///
  /// In en, this message translates to:
  /// **'create a free account to compete with players across the world'**
  String get guestRankDescription;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'sign up'**
  String get signUp;

  /// No description provided for @signUpToCompete.
  ///
  /// In en, this message translates to:
  /// **' to compete with your friends'**
  String get signUpToCompete;

  /// No description provided for @solvedNodes.
  ///
  /// In en, this message translates to:
  /// **'graph {nodeCount} solved'**
  String solvedNodes(int nodeCount);

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'start'**
  String get start;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'submit'**
  String get submit;

  /// No description provided for @thisPlayer.
  ///
  /// In en, this message translates to:
  /// **'this player'**
  String get thisPlayer;

  /// No description provided for @tooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'too many attempts - try again later'**
  String get tooManyAttempts;

  /// No description provided for @unableAuthenticateRightNow.
  ///
  /// In en, this message translates to:
  /// **'unable to authenticate right now'**
  String get unableAuthenticateRightNow;

  /// No description provided for @unableCreateAccountRightNow.
  ///
  /// In en, this message translates to:
  /// **'unable to create account right now'**
  String get unableCreateAccountRightNow;

  /// No description provided for @unableCreateProfileRightNow.
  ///
  /// In en, this message translates to:
  /// **'unable to create your profile right now'**
  String get unableCreateProfileRightNow;

  /// No description provided for @unableDeleteAccountRightNow.
  ///
  /// In en, this message translates to:
  /// **'unable to delete your account right now'**
  String get unableDeleteAccountRightNow;

  /// No description provided for @unableDeleteProfileRightNow.
  ///
  /// In en, this message translates to:
  /// **'unable to delete your profile right now'**
  String get unableDeleteProfileRightNow;

  /// No description provided for @unableLoadFriendsLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'unable to load friends leaderboard right now'**
  String get unableLoadFriendsLeaderboard;

  /// No description provided for @unableLoadGlobalLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'unable to load global leaderboard right now'**
  String get unableLoadGlobalLeaderboard;

  /// No description provided for @unableSendResetEmailRightNow.
  ///
  /// In en, this message translates to:
  /// **'unable to send reset email right now'**
  String get unableSendResetEmailRightNow;

  /// No description provided for @unableSubmitReportRightNow.
  ///
  /// In en, this message translates to:
  /// **'unable to submit report right now'**
  String get unableSubmitReportRightNow;

  /// No description provided for @unableUpdateHiddenNames.
  ///
  /// In en, this message translates to:
  /// **'unable to update hidden names'**
  String get unableUpdateHiddenNames;

  /// No description provided for @unableCreateAccountNoUser.
  ///
  /// In en, this message translates to:
  /// **'unable to create account right now'**
  String get unableCreateAccountNoUser;

  /// No description provided for @unhideUserName.
  ///
  /// In en, this message translates to:
  /// **'unhide user name'**
  String get unhideUserName;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'you'**
  String get you;

  /// No description provided for @youAndYourFriends.
  ///
  /// In en, this message translates to:
  /// **'you and your friends'**
  String get youAndYourFriends;

  /// No description provided for @youAlreadyReportedPlayer.
  ///
  /// In en, this message translates to:
  /// **'you already reported this player'**
  String get youAlreadyReportedPlayer;

  /// No description provided for @youCantAddYourself.
  ///
  /// In en, this message translates to:
  /// **'you can\'t add yourself'**
  String get youCantAddYourself;

  /// No description provided for @yourGlobalPosition.
  ///
  /// In en, this message translates to:
  /// **'your global position'**
  String get yourGlobalPosition;

  /// No description provided for @yourNewFriend.
  ///
  /// In en, this message translates to:
  /// **'your new friend'**
  String get yourNewFriend;

  /// No description provided for @friendAlreadyInList.
  ///
  /// In en, this message translates to:
  /// **'this friend is already in your list'**
  String get friendAlreadyInList;

  /// No description provided for @friendInviteNoLongerValid.
  ///
  /// In en, this message translates to:
  /// **'that friend invite is no longer valid'**
  String get friendInviteNoLongerValid;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'about'**
  String get about;

  /// No description provided for @aboutPlanarityTitle.
  ///
  /// In en, this message translates to:
  /// **'what is planarity'**
  String get aboutPlanarityTitle;

  /// No description provided for @aboutDefinitions.
  ///
  /// In en, this message translates to:
  /// **'definitions'**
  String get aboutDefinitions;

  /// No description provided for @aboutGraphTerm.
  ///
  /// In en, this message translates to:
  /// **'graph'**
  String get aboutGraphTerm;

  /// No description provided for @aboutGraphDefinition.
  ///
  /// In en, this message translates to:
  /// **'a set of vertices together with a set of edges between them'**
  String get aboutGraphDefinition;

  /// No description provided for @aboutVertexTerm.
  ///
  /// In en, this message translates to:
  /// **'vertex'**
  String get aboutVertexTerm;

  /// No description provided for @aboutVertexDefinition.
  ///
  /// In en, this message translates to:
  /// **'one of the objects we choose to represent as a dot'**
  String get aboutVertexDefinition;

  /// No description provided for @aboutEdgeTerm.
  ///
  /// In en, this message translates to:
  /// **'edge'**
  String get aboutEdgeTerm;

  /// No description provided for @aboutEdgeDefinition.
  ///
  /// In en, this message translates to:
  /// **'an unordered pair of distinct vertices which we choose to represent as a line segment'**
  String get aboutEdgeDefinition;

  /// No description provided for @aboutPlanarityTerm.
  ///
  /// In en, this message translates to:
  /// **'planarity'**
  String get aboutPlanarityTerm;

  /// No description provided for @aboutPlanarityDefinition.
  ///
  /// In en, this message translates to:
  /// **'the ability to draw a graph in the plane with vertices at distinct points and edges that meet only at shared endpoints and never pass through another vertex'**
  String get aboutPlanarityDefinition;

  /// No description provided for @aboutSharedVertex.
  ///
  /// In en, this message translates to:
  /// **'shared endpoint'**
  String get aboutSharedVertex;

  /// No description provided for @aboutCrossing.
  ///
  /// In en, this message translates to:
  /// **'edge crossing'**
  String get aboutCrossing;

  /// No description provided for @aboutPlanarTitle.
  ///
  /// In en, this message translates to:
  /// **'a cycle is planar'**
  String get aboutPlanarTitle;

  /// No description provided for @aboutPlanarDescription.
  ///
  /// In en, this message translates to:
  /// **'a cycle follows at least three edges back to its first vertex without repeating any other vertex. put its vertices in order around a polygon and draw its edges along the sides. no edges cross. the square shows this for four vertices.'**
  String get aboutPlanarDescription;

  /// No description provided for @aboutSquare.
  ///
  /// In en, this message translates to:
  /// **'a drawing with no crossings'**
  String get aboutSquare;

  /// No description provided for @aboutPractice.
  ///
  /// In en, this message translates to:
  /// **'drag the vertices to untangle the same graph'**
  String get aboutPractice;

  /// No description provided for @aboutNoCrossings.
  ///
  /// In en, this message translates to:
  /// **'no crossings'**
  String get aboutNoCrossings;

  /// No description provided for @aboutCrossingsRemain.
  ///
  /// In en, this message translates to:
  /// **'crossings remain'**
  String get aboutCrossingsRemain;

  /// No description provided for @aboutSeparateVertices.
  ///
  /// In en, this message translates to:
  /// **'separate overlapping vertices and edges'**
  String get aboutSeparateVertices;

  /// No description provided for @aboutVertex.
  ///
  /// In en, this message translates to:
  /// **'vertex {number}'**
  String aboutVertex(int number);

  /// No description provided for @aboutVertexHint.
  ///
  /// In en, this message translates to:
  /// **'use the arrow keys to move this vertex'**
  String get aboutVertexHint;

  /// No description provided for @aboutStartPolygon.
  ///
  /// In en, this message translates to:
  /// **'join neighbors around a polygon'**
  String get aboutStartPolygon;

  /// No description provided for @aboutKeepEdge.
  ///
  /// In en, this message translates to:
  /// **'keep an edge that does not cross another'**
  String get aboutKeepEdge;

  /// No description provided for @aboutRejectEdge.
  ///
  /// In en, this message translates to:
  /// **'leave out an edge that crosses another'**
  String get aboutRejectEdge;

  /// No description provided for @aboutGenerationTitle.
  ///
  /// In en, this message translates to:
  /// **'how the game builds planar graphs'**
  String get aboutGenerationTitle;

  /// No description provided for @aboutGenerationStart.
  ///
  /// In en, this message translates to:
  /// **'start with the vertices around a convex polygon such as a square. join neighbors along the sides to get a drawing with no crossings.'**
  String get aboutGenerationStart;

  /// No description provided for @aboutGenerationRule.
  ///
  /// In en, this message translates to:
  /// **'then try adding diagonals. two diagonals with no shared endpoint cross exactly when their endpoints alternate around the polygon. the game uses this rule to skip any diagonal that would cross an edge it already kept.'**
  String get aboutGenerationRule;

  /// No description provided for @aboutPuzzleDescription.
  ///
  /// In en, this message translates to:
  /// **'each added edge keeps the drawing free of crossings so the finished graph is planar. the game then scatters the vertices without changing the edges. the original arrangement still works.\n\nthe first three levels start with a dot, a single edge and a triangle. each already has a drawing with no crossings.'**
  String get aboutPuzzleDescription;

  /// No description provided for @aboutImpossibleTitle.
  ///
  /// In en, this message translates to:
  /// **'some graphs are not planar'**
  String get aboutImpossibleTitle;

  /// No description provided for @aboutImpossibleDescription.
  ///
  /// In en, this message translates to:
  /// **'split six vertices into two groups of three. join every vertex in one group to every vertex in the other. this gives nine edges. the graph is not planar.'**
  String get aboutImpossibleDescription;

  /// No description provided for @aboutWhy.
  ///
  /// In en, this message translates to:
  /// **'proof'**
  String get aboutWhy;

  /// No description provided for @aboutImpossibleProof.
  ///
  /// In en, this message translates to:
  /// **'suppose the graph had a drawing with no crossings. euler’s formula says that six vertices and nine edges in this connected graph give five faces including the outside.\n\nevery edge lies on a cycle and every cycle alternates between the two groups. so each face needs at least four edge sides and five faces need at least twenty. but each edge supplies two sides and nine edges supply only eighteen. this is a contradiction.'**
  String get aboutImpossibleProof;

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'goal'**
  String get goal;

  /// No description provided for @goalDescription.
  ///
  /// In en, this message translates to:
  /// **'solve as many graphs as you can each day with as few moves as possible'**
  String get goalDescription;

  /// No description provided for @aboutPuzzleTitle.
  ///
  /// In en, this message translates to:
  /// **'why every planar graph is solvable'**
  String get aboutPuzzleTitle;

  /// No description provided for @aboutSolutionDescription.
  ///
  /// In en, this message translates to:
  /// **'a planar drawing can use curved edges. the game uses straight ones. the theorem of fáry says every finite simple planar graph also has a drawing with straight edges and no crossings.\n\nscale that drawing to fit the board and move each vertex to its place. the same edges now have no crossings so the puzzle is solved.'**
  String get aboutSolutionDescription;

  /// No description provided for @planarGraphDescription.
  ///
  /// In en, this message translates to:
  /// **'every graph in planarity is solvable because it\'s a planar graph. a planar graph is a graph that can be drawn on a flat surface so that no edges cross, except where they meet at shared vertices.'**
  String get planarGraphDescription;

  /// No description provided for @reportReasonInappropriateDisplayName.
  ///
  /// In en, this message translates to:
  /// **'inappropriate display name'**
  String get reportReasonInappropriateDisplayName;

  /// No description provided for @reportReasonAbuse.
  ///
  /// In en, this message translates to:
  /// **'abuse or harassment'**
  String get reportReasonAbuse;

  /// No description provided for @reportReasonImpersonation.
  ///
  /// In en, this message translates to:
  /// **'impersonation'**
  String get reportReasonImpersonation;

  /// No description provided for @reportReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'spam or scam'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'other'**
  String get reportReasonOther;

  /// No description provided for @nodesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} nodes'**
  String nodesCount(int count);

  /// No description provided for @movesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} moves'**
  String movesCount(int count);

  /// No description provided for @scoreValue.
  ///
  /// In en, this message translates to:
  /// **'score {score}'**
  String scoreValue(int score);

  /// No description provided for @graphUnsolvedSemantics.
  ///
  /// In en, this message translates to:
  /// **'graph {level}, unsolved, play'**
  String graphUnsolvedSemantics(int level);

  /// No description provided for @graphSolvedSemantics.
  ///
  /// In en, this message translates to:
  /// **'graph {level}, solved in {moves} moves, score {score}, replay'**
  String graphSolvedSemantics(int level, int moves, int score);

  /// No description provided for @graphBlockedSemantics.
  ///
  /// In en, this message translates to:
  /// **'graph {level}, blocked'**
  String graphBlockedSemantics(int level);

  /// No description provided for @graphReplayInProgressSemantics.
  ///
  /// In en, this message translates to:
  /// **'graph {level}, replay in progress, continue'**
  String graphReplayInProgressSemantics(int level);

  /// No description provided for @replay.
  ///
  /// In en, this message translates to:
  /// **'replay'**
  String get replay;

  /// No description provided for @replayGraphQuestion.
  ///
  /// In en, this message translates to:
  /// **'replay graph {level}'**
  String replayGraphQuestion(int level);

  /// No description provided for @replayWarning.
  ///
  /// In en, this message translates to:
  /// **'until solved - score will reset to 0 and higher graphs will be locked'**
  String get replayWarning;

  /// No description provided for @resetAndReplay.
  ///
  /// In en, this message translates to:
  /// **'reset and replay'**
  String get resetAndReplay;

  /// No description provided for @unableSaveProgress.
  ///
  /// In en, this message translates to:
  /// **'unable to save progress right now'**
  String get unableSaveProgress;

  /// No description provided for @saveYourProgress.
  ///
  /// In en, this message translates to:
  /// **'save your progress'**
  String get saveYourProgress;

  /// No description provided for @saveProgressDescription.
  ///
  /// In en, this message translates to:
  /// **'sign up for free to keep today\'s graphs and achievements across devices.'**
  String get saveProgressDescription;

  /// No description provided for @achievements.
  ///
  /// In en, this message translates to:
  /// **'achievements'**
  String get achievements;

  /// No description provided for @achievementFirstStepTitle.
  ///
  /// In en, this message translates to:
  /// **'first step'**
  String get achievementFirstStepTitle;

  /// No description provided for @achievementFirstStepDescription.
  ///
  /// In en, this message translates to:
  /// **'solve your first graph'**
  String get achievementFirstStepDescription;

  /// No description provided for @achievementPracticeTitle.
  ///
  /// In en, this message translates to:
  /// **'practice'**
  String get achievementPracticeTitle;

  /// No description provided for @achievementPracticeDescription.
  ///
  /// In en, this message translates to:
  /// **'solve 8 graphs'**
  String get achievementPracticeDescription;

  /// No description provided for @achievementPersistenceTitle.
  ///
  /// In en, this message translates to:
  /// **'persistence'**
  String get achievementPersistenceTitle;

  /// No description provided for @achievementPersistenceDescription.
  ///
  /// In en, this message translates to:
  /// **'solve 16 graphs'**
  String get achievementPersistenceDescription;

  /// No description provided for @achievementDedicationTitle.
  ///
  /// In en, this message translates to:
  /// **'dedication'**
  String get achievementDedicationTitle;

  /// No description provided for @achievementDedicationDescription.
  ///
  /// In en, this message translates to:
  /// **'solve 32 graphs'**
  String get achievementDedicationDescription;

  /// No description provided for @achievementPlanarityTitle.
  ///
  /// In en, this message translates to:
  /// **'planarity'**
  String get achievementPlanarityTitle;

  /// No description provided for @achievementPlanarityDescription.
  ///
  /// In en, this message translates to:
  /// **'solve 64 graphs'**
  String get achievementPlanarityDescription;

  /// No description provided for @achievementEfficientTitle.
  ///
  /// In en, this message translates to:
  /// **'efficient'**
  String get achievementEfficientTitle;

  /// No description provided for @achievementEfficientDescription.
  ///
  /// In en, this message translates to:
  /// **'solve a graph with at least 2 moves remaining'**
  String get achievementEfficientDescription;

  /// No description provided for @achievementPreciseTitle.
  ///
  /// In en, this message translates to:
  /// **'precise'**
  String get achievementPreciseTitle;

  /// No description provided for @achievementPreciseDescription.
  ///
  /// In en, this message translates to:
  /// **'solve a graph with at least 4 moves remaining'**
  String get achievementPreciseDescription;

  /// No description provided for @achievementOptimalTitle.
  ///
  /// In en, this message translates to:
  /// **'optimal'**
  String get achievementOptimalTitle;

  /// No description provided for @achievementOptimalDescription.
  ///
  /// In en, this message translates to:
  /// **'solve a graph with the maximum possible moves remaining'**
  String get achievementOptimalDescription;

  /// No description provided for @achievementCloseCallTitle.
  ///
  /// In en, this message translates to:
  /// **'close call'**
  String get achievementCloseCallTitle;

  /// No description provided for @achievementCloseCallDescription.
  ///
  /// In en, this message translates to:
  /// **'solve a graph with no moves remaining'**
  String get achievementCloseCallDescription;

  /// No description provided for @achievementSecondAttemptTitle.
  ///
  /// In en, this message translates to:
  /// **'second attempt'**
  String get achievementSecondAttemptTitle;

  /// No description provided for @achievementSecondAttemptDescription.
  ///
  /// In en, this message translates to:
  /// **'replay a solved graph'**
  String get achievementSecondAttemptDescription;

  /// No description provided for @achievementImprovementTitle.
  ///
  /// In en, this message translates to:
  /// **'improvement'**
  String get achievementImprovementTitle;

  /// No description provided for @achievementImprovementDescription.
  ///
  /// In en, this message translates to:
  /// **'beat your previous score on a replay'**
  String get achievementImprovementDescription;

  /// No description provided for @achievementRedemptionTitle.
  ///
  /// In en, this message translates to:
  /// **'redemption'**
  String get achievementRedemptionTitle;

  /// No description provided for @achievementRedemptionDescription.
  ///
  /// In en, this message translates to:
  /// **'earn a nonzero score on a replay of a graph previously scored 0'**
  String get achievementRedemptionDescription;

  /// No description provided for @achievementPerfectedTitle.
  ///
  /// In en, this message translates to:
  /// **'perfected'**
  String get achievementPerfectedTitle;

  /// No description provided for @achievementPerfectedDescription.
  ///
  /// In en, this message translates to:
  /// **'improve a solved graph to its maximum possible score on a replay'**
  String get achievementPerfectedDescription;

  /// No description provided for @unableLoadProfile.
  ///
  /// In en, this message translates to:
  /// **'unable to load your profile right now'**
  String get unableLoadProfile;

  /// No description provided for @unableShareRightNow.
  ///
  /// In en, this message translates to:
  /// **'unable to share right now'**
  String get unableShareRightNow;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'restart'**
  String get restart;

  /// No description provided for @tutorialNodeInstruction.
  ///
  /// In en, this message translates to:
  /// **'this is a node drag it anywhere'**
  String get tutorialNodeInstruction;

  /// No description provided for @tutorialEdgesInstruction.
  ///
  /// In en, this message translates to:
  /// **'nodes are connected by edges edges stay attached'**
  String get tutorialEdgesInstruction;

  /// No description provided for @tutorialSolvedInstruction.
  ///
  /// In en, this message translates to:
  /// **'a graph is solved when no edges cross this one is already solved'**
  String get tutorialSolvedInstruction;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'pt',
    'ru',
    'tr',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
