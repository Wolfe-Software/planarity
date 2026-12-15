import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show Locale, TextDirection;
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';

import '../theme/app_theme.dart';
import 'web_revenuecat_stub.dart'
    if (dart.library.js_interop) 'web_revenuecat_js.dart'
    as web_store;

enum PaywallEntry { plus, themes }

enum PlusBillingState { unknown, renews, ends, billingIssue }

enum PlusBillingStore { appStore, web }

enum MembershipStatus { checking, verified, unavailable }

enum WebPurchaseResult { cancelled, completed, pending, catalogChanged }

enum WebPaywallResult { dismissed, purchased, pending, eligibilityChanged }

typedef WebPurchaseOption = ({Package package, String? regularPrice});

typedef PlusBillingDetails = ({
  PlusBillingStore store,
  PlusBillingState state,
  DateTime? periodEnd,
});

class Membership extends ChangeNotifier {
  static const _plus = 'plus';
  static const _appStoreKey = 'appl_cowyQcMXUMSkvCjqnZZwqqmYtpW';
  static const _testStoreKey = 'test_XQEybYQOCUYNCGzpuinKCJYSMNr';
  static const _webKey = String.fromEnvironment('REVENUECAT_WEB_SDK_KEY');
  static const _androidKey = String.fromEnvironment(
    'REVENUECAT_ANDROID_SDK_KEY',
  );
  static const _refreshInterval = Duration(minutes: 5);

  User? _user;
  int _session = 0;
  bool _disposed = false;
  bool _signedInToStore = false;
  bool _presentingPaywall = false;
  MembershipStatus _status = MembershipStatus.verified;
  bool _hasPlus = false;
  DateTime? _plusExpires;
  Uri? _plusManagementUri;
  PlusBillingDetails? _plusBilling;
  Set<String> _ownedThemes = const {};
  final _pendingWebPurchases = <String>{};
  Timer? _refreshTimer;
  Future<void> _operations = Future<void>.value();

  static String get _sdkKey {
    if (kIsWeb) return _webKey.startsWith('rcb_') ? _webKey : '';
    return switch (defaultTargetPlatform) {
      TargetPlatform.iOS => kDebugMode ? _testStoreKey : _appStoreKey,
      TargetPlatform.android when kDebugMode => _testStoreKey,
      TargetPlatform.android when _androidKey.startsWith('goog_') =>
        _androidKey,
      _ => '',
    };
  }

  bool get supportsPurchases =>
      _sdkKey.isNotEmpty &&
      (kIsWeb || defaultTargetPlatform == TargetPlatform.iOS);
  MembershipStatus get status => _status;
  bool get presentingPaywall => _presentingPaywall;
  bool get plusActive =>
      _hasPlus && (_plusExpires?.isAfter(DateTime.now()) ?? true);
  Uri? get plusManagementUri => plusActive ? _plusManagementUri : null;
  PlusBillingDetails? get plusBilling => plusActive ? _plusBilling : null;
  bool ownsTheme(String id) => _ownedThemes.contains(id);
  bool get ownsAllThemes =>
      _ownedThemes.containsAll(AppThemes.paidEntitlements.keys);
  Set<String> get paidThemeAccess => plusActive
      ? AppThemes.paidEntitlements.keys.toSet()
      : Set.of(_ownedThemes);
  bool get suppressAds => _status == MembershipStatus.checking || plusActive;

  bool isSignedInAs(String uid) => !_disposed && _user?.uid == uid;

  void setUser(User? user) {
    if (_disposed || _user?.uid == user?.uid) return;
    _user = user;
    _session++;
    if (kIsWeb) web_store.close();
    _refreshTimer?.cancel();
    _status = user == null
        ? MembershipStatus.verified
        : _sdkKey.isEmpty
        ? MembershipStatus.unavailable
        : MembershipStatus.checking;
    _hasPlus = false;
    _plusExpires = null;
    _plusManagementUri = null;
    _plusBilling = null;
    _ownedThemes = const {};
    _pendingWebPurchases.clear();
    notifyListeners();

    if (user != null) {
      unawaited(refresh());
    } else if (!kIsWeb && _sdkKey.isNotEmpty) {
      unawaited(_serialize(_signOutOfStore));
    }
  }

  Future<void> _signOutOfStore() async {
    if (!_signedInToStore) return;
    try {
      await Purchases.logOut();
      _signedInToStore = false;
    } catch (error) {
      debugPrint('Failed to clear RevenueCat session: $error');
    }
  }

  Future<T> _serialize<T>(Future<T> Function() operation) {
    final result = _operations.then((_) => operation());
    _operations = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  void _checkSession(String uid, int session) {
    if (!isSignedInAs(uid) || session != _session) {
      throw StateError('Purchase account changed');
    }
  }

  Future<void> _identifyStoreUser(String uid) async {
    if (kIsWeb) {
      await web_store.configure(_sdkKey, uid);
      return;
    }
    if (await Purchases.isConfigured) {
      if (await Purchases.appUserID != uid) await Purchases.logIn(uid);
    } else {
      await Purchases.configure(
        PurchasesConfiguration(_sdkKey)..appUserID = uid,
      );
    }
    _signedInToStore = true;
  }

  Future<void> refresh() {
    final user = _user;
    if (user == null || _disposed || _sdkKey.isEmpty) {
      return Future<void>.value();
    }
    final session = _session;
    return _serialize(() async {
      if (_disposed || _session != session) return;
      try {
        await _identifyStoreUser(user.uid);
        _checkSession(user.uid, session);
        await _refreshCustomerInfo(user.uid, session);
      } catch (error) {
        if (_disposed || _session != session) return;
        debugPrint(
          kIsWeb
              ? 'Unable to refresh RevenueCat web access (${error.runtimeType})'
              : 'Unable to refresh purchases: $error',
        );
        if (_plusBilling case final billing?) {
          _plusBilling = (
            store: billing.store,
            state: PlusBillingState.unknown,
            periodEnd: null,
          );
        }
        _status = MembershipStatus.unavailable;
        _scheduleRefresh();
        notifyListeners();
      }
    });
  }

  Future<void> _refreshCustomerInfo(String uid, int session) async {
    if (!kIsWeb) await Purchases.invalidateCustomerInfoCache();
    _checkSession(uid, session);
    final info = kIsWeb
        ? CustomerInfo.fromJson(await web_store.customerInfo())
        : await Purchases.getCustomerInfo();
    _checkSession(uid, session);
    _applyCustomerInfo(info);
  }

  Future<T> _withStore<T>(String uid, Future<T> Function(int session) action) {
    final session = _session;
    return _serialize(() async {
      if (!supportsPurchases) throw StateError('Store unavailable');
      _checkSession(uid, session);
      await _identifyStoreUser(uid);
      _checkSession(uid, session);
      return action(session);
    });
  }

  bool _entryOwned(PaywallEntry entry) => switch (entry) {
    PaywallEntry.plus => plusActive,
    PaywallEntry.themes => ownsAllThemes,
  };

  String _offeringId(PaywallEntry entry) => switch (entry) {
    PaywallEntry.plus => 'plus',
    PaywallEntry.themes => plusActive ? 'themes_plus' : 'themes',
  };

  bool _unownedTheme(Package package) =>
      AppThemes.paidEntitlements.containsKey(package.identifier) &&
      !ownsTheme(package.identifier);

  static String _purchaseKey(PaywallEntry entry, Package package) =>
      entry == PaywallEntry.plus ? _plus : package.identifier;

  bool isWebPurchasePending(PaywallEntry entry, Package package) =>
      _pendingWebPurchases.contains(_purchaseKey(entry, package));

  Future<WebPaywallResult> presentWebPaywall({
    required String uid,
    required PaywallEntry entry,
    required Locale locale,
    required int id,
    required String title,
    required String closeLabel,
    required TextDirection direction,
    required bool Function() isOpen,
  }) async {
    if (_presentingPaywall) return WebPaywallResult.dismissed;
    _presentingPaywall = true;
    notifyListeners();
    final session = _session;
    try {
      await _withStore(uid, (session) => _refreshCustomerInfo(uid, session));
      _checkSession(uid, session);
      if (!isOpen() || _entryOwned(entry)) return WebPaywallResult.dismissed;

      final themeIds = AppThemes.paidEntitlements.keys;
      final pending = entry == PaywallEntry.plus
          ? _pendingWebPurchases.contains(_plus)
          : themeIds.every(
              (id) => ownsTheme(id) || _pendingWebPurchases.contains(id),
            );
      if (pending) return WebPaywallResult.pending;

      final offeringId = _offeringId(entry);
      final ownedThemes = Set.of(_ownedThemes);
      final pendingThemes = Set.of(_pendingWebPurchases);
      var eligibilityChanged = false;
      void checkEligibility() {
        if (!isSignedInAs(uid) ||
            session != _session ||
            status != MembershipStatus.verified ||
            _entryOwned(entry) ||
            _offeringId(entry) != offeringId ||
            !setEquals(ownedThemes, _ownedThemes) ||
            !setEquals(pendingThemes, _pendingWebPurchases)) {
          eligibilityChanged = true;
          web_store.invalidate(id);
        }
      }

      final Map<String, dynamic> result;
      addListener(checkEligibility);
      try {
        result = await web_store.present({
          'id': id,
          'offeringId': offeringId,
          'locale': _paywallLocale(locale),
          'themeIds': themeIds.toList(),
          'ownedThemeIds': ownedThemes.toList(),
          'pendingThemeIds': pendingThemes.toList(),
          'title': title,
          'closeLabel': closeLabel,
          'direction': direction.name,
        });
      } finally {
        removeListener(checkEligibility);
      }
      _checkSession(uid, session);
      if (result['status'] == 'dismissed') {
        return eligibilityChanged
            ? WebPaywallResult.eligibilityChanged
            : WebPaywallResult.dismissed;
      }
      final key = entry == PaywallEntry.plus
          ? _plus
          : result['packageId'] as String;
      final confirmed = await _serialize(
        () => _reconcileWebPurchase(uid, session, key, result),
      );
      return confirmed ? WebPaywallResult.purchased : WebPaywallResult.pending;
    } finally {
      _presentingPaywall = false;
      if (!_disposed) notifyListeners();
    }
  }

  void dismissWebPaywall(int id) => web_store.dismiss(id);

  Future<bool> _reconcileWebPurchase(
    String uid,
    int session,
    String key,
    Map<String, dynamic> result,
  ) async {
    _checkSession(uid, session);
    _pendingWebPurchases.add(key);
    if (result['customerInfo'] case final Map<String, dynamic> info) {
      _applyCustomerInfo(CustomerInfo.fromJson(info));
    }
    if (_pendingWebPurchases.contains(key)) {
      try {
        await _refreshCustomerInfo(uid, session);
      } catch (_) {
        _checkSession(uid, session);
      }
    }
    return !_pendingWebPurchases.contains(key);
  }

  Future<List<WebPurchaseOption>> _webOptions(
    String uid,
    int session,
    PaywallEntry entry,
  ) async {
    await _refreshCustomerInfo(uid, session);
    _checkSession(uid, session);
    if (_entryOwned(entry)) return [];

    final offerings = Offerings.fromJson(await web_store.offerings());
    _checkSession(uid, session);
    final id = _offeringId(entry);
    final offering = offerings.getOffering(id);
    if (offering == null) throw StateError('Offering $id is unavailable');
    final packages = switch (entry) {
      PaywallEntry.plus => [
        ?offering.monthly,
        ?offering.annual,
        ?offering.lifetime,
      ],
      PaywallEntry.themes =>
        offering.availablePackages.where(_unownedTheme).toList(),
    };
    final standard = id == 'themes_plus'
        ? offerings.getOffering('themes')
        : null;
    final options = [
      for (final package in packages)
        if (package.storeProduct.priceString.trim().isNotEmpty)
          (package: package, regularPrice: _regularPrice(standard, package)),
    ];
    if (options.isEmpty) {
      throw StateError('Offering $id has no available packages');
    }
    return options;
  }

  Future<List<WebPurchaseOption>> webPurchaseOptions(
    String uid,
    PaywallEntry entry,
  ) => _withStore(uid, (session) => _webOptions(uid, session, entry));

  Future<WebPurchaseResult> purchaseWebPackage(
    String uid,
    PaywallEntry entry,
    Package selection,
  ) async {
    if (_presentingPaywall) return WebPurchaseResult.cancelled;
    _checkSession(uid, _session);
    _presentingPaywall = true;
    notifyListeners();
    try {
      return await _withStore(uid, (session) async {
        final options = await _webOptions(uid, session, entry);
        _checkSession(uid, session);
        final package = options.map((option) => option.package).where((
          package,
        ) {
          final product = package.storeProduct;
          final shown = selection.storeProduct;
          return package.identifier == selection.identifier &&
              package.presentedOfferingContext ==
                  selection.presentedOfferingContext &&
              product.identifier == shown.identifier &&
              product.price == shown.price &&
              product.currencyCode == shown.currencyCode &&
              product.priceString == shown.priceString;
        }).firstOrNull;
        if (package == null) return WebPurchaseResult.catalogChanged;
        if (isWebPurchasePending(entry, package)) {
          return WebPurchaseResult.pending;
        }

        final result = await web_store.purchase({
          'offeringId': package.presentedOfferingContext.offeringIdentifier,
          'packageId': package.identifier,
          'productId': package.storeProduct.identifier,
          'amountMicros': (package.storeProduct.price * 1e6).round(),
          'currency': package.storeProduct.currencyCode,
        });
        _checkSession(uid, session);
        return switch (result['status']) {
          'dismissed' => WebPurchaseResult.cancelled,
          'catalogChanged' => WebPurchaseResult.catalogChanged,
          _ =>
            await _reconcileWebPurchase(
                  uid,
                  session,
                  _purchaseKey(entry, package),
                  result,
                )
                ? WebPurchaseResult.completed
                : WebPurchaseResult.pending,
        };
      });
    } finally {
      _presentingPaywall = false;
      if (!_disposed) notifyListeners();
    }
  }

  Future<void> presentPaywall(
    String uid,
    PaywallEntry entry,
    Locale locale,
  ) async {
    if (_presentingPaywall) return;
    _presentingPaywall = true;
    notifyListeners();
    try {
      await _withStore(uid, (session) async {
        await _refreshCustomerInfo(uid, session);
        _checkSession(uid, session);
        if (_entryOwned(entry)) return;

        final offerings = await Purchases.getOfferings();
        _checkSession(uid, session);
        final id = _offeringId(entry);
        final offering = offerings.getOffering(id);
        if (offering == null || offering.availablePackages.isEmpty) {
          throw StateError('Paywall offering $id is unavailable');
        }
        if (entry == PaywallEntry.themes &&
            !offering.availablePackages.any(_unownedTheme)) {
          throw StateError('Paywall offering $id has no unowned themes');
        }
        final customVariables = entry == PaywallEntry.themes
            ? {
                for (final themeId in AppThemes.paidEntitlements.keys)
                  'theme_${themeId}_owned': CustomVariableValue.boolean(
                    ownsTheme(themeId),
                  ),
                if (id == 'themes_plus')
                  ...?_themeComparisonPrices(
                    offerings.getOffering('themes'),
                    offering,
                  ),
              }
            : null;

        await Purchases.overridePreferredUILocale(_paywallLocale(locale));
        _checkSession(uid, session);
        var receivedCustomerInfo = false;
        void updateAccess(CustomerInfo info) {
          if (isSignedInAs(uid) && session == _session) {
            receivedCustomerInfo = true;
            _applyCustomerInfo(info);
          }
        }

        final result = await RevenueCatUI.presentPaywall(
          offering: offering,
          displayCloseButton: true,
          customVariables: customVariables,
          onPurchaseCompleted: (info, _) => updateAccess(info),
          onRestoreCompleted: updateAccess,
        );
        _checkSession(uid, session);
        switch (result) {
          case PaywallResult.purchased:
          case PaywallResult.restored:
            // Reconcile even when the native SDK did not deliver a callback.
            if (!receivedCustomerInfo) {
              updateAccess(await Purchases.getCustomerInfo());
            }
          case PaywallResult.error:
          case PaywallResult.notPresented:
            throw StateError('Could not present paywall $id');
          case PaywallResult.cancelled:
            break;
        }
      });
    } finally {
      _presentingPaywall = false;
      if (!_disposed) notifyListeners();
    }
  }

  static String? _regularPrice(Offering? standard, Package discounted) {
    final regular = standard?.getPackage(discounted.identifier)?.storeProduct;
    final member = discounted.storeProduct;
    return regular != null &&
            regular.currencyCode.isNotEmpty &&
            regular.currencyCode == member.currencyCode &&
            regular.price > member.price &&
            regular.priceString.trim().isNotEmpty
        ? regular.priceString
        : null;
  }

  static Map<String, CustomVariableValue>? _themeComparisonPrices(
    Offering? standard,
    Offering discounted,
  ) {
    if (standard == null) return null;
    final variables = <String, CustomVariableValue>{};
    for (final package in discounted.availablePackages) {
      final id = package.identifier;
      if (!RegExp(r'^[a-z0-9_]+$').hasMatch(id)) continue;
      final regular = _regularPrice(standard, package);
      if (regular == null) continue;
      variables['theme_${id}_regular_price'] = CustomVariableValue.string(
        regular,
      );
      variables['theme_${id}_has_savings'] = const CustomVariableValue.boolean(
        true,
      );
    }
    return variables.isEmpty ? null : variables;
  }

  // RevenueCat tries secondary device languages before the paywall's default.
  // Use our configured dashboard default for Bengali and Urdu explicitly.
  static String _paywallLocale(Locale locale) => switch (locale.languageCode) {
    'ar' => 'ar-SA',
    'de' => 'de-DE',
    'bn' || 'en' || 'ur' => 'en-US',
    'es' => 'es-419',
    'fr' => 'fr-FR',
    'hi' => 'hi-IN',
    'id' => 'id-ID',
    'it' => 'it-IT',
    'ja' => 'ja-JP',
    'ko' => 'ko-KR',
    'pt' => 'pt-BR',
    'ru' => 'ru-RU',
    'tr' => 'tr-TR',
    'vi' => 'vi-VN',
    'zh' => 'zh-Hans',
    _ => locale.toLanguageTag(),
  };

  static DateTime? _date(Object? raw) =>
      raw is String ? DateTime.tryParse(raw) : null;

  static PlusBillingDetails? _billingFromStore(
    EntitlementInfo? plus,
    SubscriptionInfo? subscription,
    DateTime now,
  ) {
    final periodEnd = _date(plus?.expirationDate);
    if (plus == null ||
        periodEnd == null ||
        plus.ownershipType == OwnershipType.familyShared ||
        subscription?.ownershipType == OwnershipType.familyShared) {
      return null;
    }
    final store = switch (plus.store) {
      Store.appStore || Store.macAppStore => PlusBillingStore.appStore,
      Store.rcBilling => PlusBillingStore.web,
      _ => null,
    };
    if (store == null) return null;
    final state = switch (plus) {
      _
          when plus.billingIssueDetectedAt != null ||
              subscription?.billingIssuesDetectedAt != null ||
              (_date(subscription?.gracePeriodExpiresDate)?.isAfter(now) ??
                  false) =>
        PlusBillingState.billingIssue,
      _ when !periodEnd.isAfter(now) => PlusBillingState.unknown,
      _
          when plus.periodType == PeriodType.prepaid ||
              plus.periodType == PeriodType.unknown =>
        PlusBillingState.unknown,
      _ when plus.willRenew && plus.unsubscribeDetectedAt != null =>
        PlusBillingState.unknown,
      _ when plus.willRenew => PlusBillingState.renews,
      _ => PlusBillingState.ends,
    };
    return (store: store, state: state, periodEnd: periodEnd);
  }

  static SubscriptionInfo? _subscriptionFor(
    CustomerInfo info,
    EntitlementInfo? entitlement,
  ) {
    if (entitlement == null) return null;
    final subscription =
        info.subscriptionsByProductIdentifier[entitlement.productIdentifier];
    return subscription?.store == entitlement.store &&
            subscription?.productPlanIdentifier ==
                entitlement.productPlanIdentifier &&
            _date(subscription?.expiresDate) ==
                _date(entitlement.expirationDate)
        ? subscription
        : null;
  }

  static Uri? _managementUri(
    CustomerInfo info,
    SubscriptionInfo? subscription,
    PlusBillingStore? store,
  ) {
    if (store == null) return null;
    Uri? portal(String? value) {
      final uri = Uri.tryParse(value ?? '');
      return uri != null &&
              uri.scheme == 'https' &&
              uri.host.isNotEmpty &&
              uri.userInfo.isEmpty
          ? uri
          : null;
    }

    final matchingUri = portal(subscription?.managementURL);
    final accountUri = portal(info.managementURL);
    return switch (store) {
      PlusBillingStore.appStore =>
        matchingUri?.host == 'apps.apple.com'
            ? matchingUri
            : accountUri?.host == 'apps.apple.com'
            ? accountUri
            : null,
      PlusBillingStore.web =>
        matchingUri?.host == 'billing.revenuecat.com'
            ? matchingUri
            : info.activeSubscriptions.length == 1 &&
                  info.activeSubscriptions.single ==
                      subscription?.productIdentifier &&
                  accountUri?.host == 'billing.revenuecat.com'
            ? accountUri
            : null,
    };
  }

  void _applyCustomerInfo(CustomerInfo info) {
    final activePlus = info.entitlements.active[_plus];
    var plus = activePlus ?? info.entitlements.all[_plus];
    final subscription = _subscriptionFor(info, plus);
    var expiry = _date(plus?.expirationDate);
    final now = DateTime.now();
    final graceEnd = _date(subscription?.gracePeriodExpiresDate);
    if (expiry != null &&
        graceEnd != null &&
        graceEnd.isAfter(expiry) &&
        graceEnd.isAfter(now) &&
        subscription?.refundedAt == null) {
      // The web SDK's active entitlement map can omit subscriptions in grace.
      expiry = graceEnd;
    } else if (activePlus == null) {
      plus = null;
    } else if (expiry != null &&
        !expiry.isAfter(now) &&
        graceEnd == null &&
        plus?.billingIssueDetectedAt != null) {
      // The SDK still considers Plus active in a billing grace period.
      expiry = (_date(info.requestDate) ?? now).add(_refreshInterval);
    }
    final billing = _billingFromStore(plus, subscription, now);
    _plusManagementUri = _managementUri(info, subscription, billing?.store);
    _applyAccess(
      plus: plus != null,
      plusExpires: expiry,
      plusBilling: billing,
      ownedThemes: {
        for (final MapEntry(key: id, value: entitlement)
            in AppThemes.paidEntitlements.entries)
          if (info.entitlements.active.containsKey(entitlement)) id,
      },
    );
  }

  void _applyAccess({
    required bool plus,
    required DateTime? plusExpires,
    required PlusBillingDetails? plusBilling,
    required Set<String> ownedThemes,
  }) {
    _status = MembershipStatus.verified;
    _hasPlus = plus;
    _plusExpires = plusExpires;
    _plusBilling = plus ? plusBilling : null;
    _ownedThemes = ownedThemes;
    if (plusActive) _pendingWebPurchases.remove(_plus);
    _pendingWebPurchases.removeAll(ownedThemes);
    _scheduleRefresh();
    notifyListeners();
  }

  void _scheduleRefresh() {
    _refreshTimer?.cancel();
    final remaining = plusActive
        ? _plusExpires?.difference(DateTime.now())
        : null;
    final wait = remaining != null && remaining < _refreshInterval
        ? remaining
        : _refreshInterval;
    _refreshTimer = Timer(wait, () async {
      if (_hasPlus && !plusActive) notifyListeners();
      await refresh();
    });
  }

  @override
  void dispose() {
    _disposed = true;
    _refreshTimer?.cancel();
    if (kIsWeb) web_store.close();
    super.dispose();
  }
}
