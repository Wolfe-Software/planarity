import 'dart:async';
import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:http/http.dart' as http;
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';

import '../theme/app_theme.dart';

enum PaywallEntry { plus, themes }

enum PlusBillingState { unknown, renews, ends, billingIssue }

typedef PlusBillingDetails = ({
  bool appStoreManaged,
  PlusBillingState state,
  DateTime? periodEnd,
});

class Membership extends ChangeNotifier {
  static const _plus = 'plus';
  static const _appStoreKey = 'appl_cowyQcMXUMSkvCjqnZZwqqmYtpW';
  static const _testStoreKey = 'test_XQEybYQOCUYNCGzpuinKCJYSMNr';
  static const _endpointOverride = String.fromEnvironment(
    'PLANARITY_ENTITLEMENTS_URL',
  );
  static const _refreshInterval = Duration(minutes: 5);

  User? _user;
  int _session = 0;
  bool _disposed = false;
  bool _signedInToStore = false;
  bool _presentingPaywall = false;
  bool _verified = true;
  bool _hasPlus = false;
  DateTime? _plusExpires;
  Uri? _plusManagementUri;
  PlusBillingDetails? _plusBilling;
  Set<String> _ownedThemes = const {};
  Timer? _refreshTimer;
  Future<void> _operations = Future<void>.value();

  bool get supportsPurchases =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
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
  bool get suppressAds => !_verified || plusActive;

  bool isSignedInAs(String uid) => !_disposed && _user?.uid == uid;

  void setUser(User? user) {
    if (_user?.uid == user?.uid) return;
    _user = user;
    _session++;
    _refreshTimer?.cancel();
    _verified = user == null;
    _hasPlus = false;
    _plusExpires = null;
    _plusManagementUri = null;
    _plusBilling = null;
    _ownedThemes = const {};
    notifyListeners();

    if (user != null) {
      unawaited(refresh());
    } else if (supportsPurchases) {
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
    if (!await Purchases.isConfigured) {
      await Purchases.configure(
        PurchasesConfiguration(kDebugMode ? _testStoreKey : _appStoreKey)
          ..appUserID = uid,
      );
    } else if (await Purchases.appUserID != uid) {
      await Purchases.logIn(uid);
    }
    _signedInToStore = true;
  }

  Future<void> refresh() {
    final user = _user;
    if (user == null || _disposed) return Future<void>.value();
    final session = _session;
    return _serialize(() async {
      if (_disposed || _session != session) return;
      try {
        if (supportsPurchases) {
          await _identifyStoreUser(user.uid);
          await Purchases.invalidateCustomerInfoCache();
          final info = await Purchases.getCustomerInfo();
          _checkSession(user.uid, session);
          _applyCustomerInfo(info);
        } else {
          final access = await _fetchAccess(user);
          _checkSession(user.uid, session);
          _applyAccess(
            plus: access['plus'] == true,
            plusExpires: _date(access['plusExpires']),
            plusBilling: _billingFromAccess(access['plusBilling']),
            ownedThemes: {
              for (final id in AppThemes.paidEntitlements.keys)
                if (access[id] == true) id,
            },
          );
        }
      } catch (error) {
        if (_disposed || _session != session) return;
        debugPrint('Unable to refresh purchases: $error');
        if (_plusBilling case final billing?) {
          _plusBilling = (
            appStoreManaged: billing.appStoreManaged,
            state: PlusBillingState.unknown,
            periodEnd: null,
          );
        }
        _verified = true;
        _scheduleRefresh();
        notifyListeners();
      }
    });
  }

  static Future<Map<String, dynamic>> _fetchAccess(User user) async {
    final token = await user.getIdToken();
    if (token == null) throw StateError('No Firebase ID token');
    final endpoint = _endpointOverride.isNotEmpty
        ? Uri.parse(_endpointOverride)
        : kIsWeb
        ? Uri.base.resolve('/api/entitlements')
        : Uri.https('play.planarity.xyz', '/api/entitlements');
    final response = await http
        .get(endpoint, headers: {'Authorization': 'Bearer $token'})
        .timeout(const Duration(seconds: 12));
    if (response.statusCode != 200) {
      throw StateError('Entitlement lookup returned ${response.statusCode}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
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
        await Purchases.invalidateCustomerInfoCache();
        final current = await Purchases.getCustomerInfo();
        _checkSession(uid, session);
        _applyCustomerInfo(current);
        final alreadyOwned = switch (entry) {
          PaywallEntry.plus => plusActive,
          PaywallEntry.themes => ownsAllThemes,
        };
        if (alreadyOwned) return;

        final offerings = await Purchases.getOfferings();
        _checkSession(uid, session);
        final id = switch (entry) {
          PaywallEntry.plus => 'plus',
          PaywallEntry.themes => plusActive ? 'themes_plus' : 'themes',
        };
        final offering = offerings.getOffering(id);
        if (offering == null || offering.availablePackages.isEmpty) {
          throw StateError('Paywall offering $id is unavailable');
        }
        if (entry == PaywallEntry.themes &&
            !offering.availablePackages.any(
              (package) =>
                  AppThemes.paidEntitlements.containsKey(package.identifier) &&
                  !ownsTheme(package.identifier),
            )) {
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

  static PlusBillingDetails? _billingFromAccess(Object? raw) {
    if (raw is! Map<String, dynamic> || raw['appStoreManaged'] is! bool) {
      return null;
    }
    return (
      appStoreManaged: raw['appStoreManaged'] as bool,
      state: switch (raw['state']) {
        'renews' => PlusBillingState.renews,
        'ends' => PlusBillingState.ends,
        'billingIssue' => PlusBillingState.billingIssue,
        _ => PlusBillingState.unknown,
      },
      periodEnd: _date(raw['periodEnd']),
    );
  }

  static PlusBillingDetails? _billingFromStore(EntitlementInfo? plus) {
    if (plus == null || plus.store == Store.unknownStore) return null;
    final appStoreManaged =
        (plus.store == Store.appStore || plus.store == Store.macAppStore) &&
        plus.ownershipType != OwnershipType.familyShared &&
        plus.expirationDate != null;
    final periodEnd = _date(plus.expirationDate);
    final state = switch (plus) {
      _ when !appStoreManaged => PlusBillingState.unknown,
      _ when plus.billingIssueDetectedAt != null =>
        PlusBillingState.billingIssue,
      _ when periodEnd == null || !periodEnd.isAfter(DateTime.now()) =>
        PlusBillingState.unknown,
      _
          when plus.periodType == PeriodType.prepaid ||
              plus.periodType == PeriodType.unknown =>
        PlusBillingState.unknown,
      _ when plus.willRenew && plus.unsubscribeDetectedAt != null =>
        PlusBillingState.unknown,
      _ when plus.willRenew => PlusBillingState.renews,
      _ => PlusBillingState.ends,
    };
    return (
      appStoreManaged: appStoreManaged,
      state: state,
      periodEnd: periodEnd,
    );
  }

  void _applyCustomerInfo(CustomerInfo info) {
    final plus = info.entitlements.active[_plus];
    final managementUri = Uri.tryParse(info.managementURL ?? '');
    _plusManagementUri =
        plus != null &&
            managementUri != null &&
            managementUri.scheme == 'https' &&
            managementUri.host.isNotEmpty
        ? managementUri
        : null;
    var expiry = _date(plus?.expirationDate);
    final now = DateTime.now();
    if (expiry != null &&
        !expiry.isAfter(now) &&
        plus?.billingIssueDetectedAt != null) {
      // The SDK still considers Plus active in a billing grace period.
      expiry = now.add(_refreshInterval);
    }
    _applyAccess(
      plus: plus != null,
      plusExpires: expiry,
      plusBilling: _billingFromStore(plus),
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
    _verified = true;
    _hasPlus = plus;
    _plusExpires = plusExpires;
    _plusBilling = plus ? plusBilling : null;
    _ownedThemes = ownedThemes;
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
      await refresh();
    });
  }

  @override
  void dispose() {
    _disposed = true;
    _refreshTimer?.cancel();
    super.dispose();
  }
}
