@TestOn('browser')
library;

import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:planarity/l10n/app_localizations.dart';
import 'package:planarity/main.dart';
import 'package:planarity/purchases/membership.dart';
import 'package:planarity/purchases/purchase_dialog.dart';
import 'package:planarity/purchases/web_hosted_paywall_screen.dart';
import 'package:planarity/purchases/web_purchase_screen.dart';
import 'package:planarity/theme/app_theme_controller.dart';
import 'package:planarity/theme/themes_screen.dart';

class _User extends Fake implements User {
  _User(this.uid);
  @override
  final String uid;
}

class _WebStore {
  _WebStore() {
    final api = JSObject();
    api.setProperty(
      'configure'.toJS,
      ((JSString _, JSString account) {
        if (uid != account.toDart) {
          uid = account.toDart;
          configured.add(uid!);
        }
      }).toJS,
    );
    api.setProperty(
      'close'.toJS,
      (() {
        uid = null;
        _dismiss();
      }).toJS,
    );
    api.setProperty('dismiss'.toJS, ((JSNumber _) => _dismiss()).toJS);
    api.setProperty('invalidate'.toJS, ((JSNumber _) => _dismiss()).toJS);
    api.setProperty(
      'customerInfo'.toJS,
      (() => Future.value(jsonEncode(info()).toJS).toJS).toJS,
    );
    api.setProperty(
      'present'.toJS,
      ((JSAny request) {
        presentations.add(Map<String, Object?>.from(request.dartify() as Map));
        checkout = Completer<JSString>();
        return checkout!.future.toJS;
      }).toJS,
    );
    api.setProperty(
      'offerings'.toJS,
      (() => Future.value(jsonEncode(catalog).toJS).toJS).toJS,
    );
    api.setProperty(
      'purchase'.toJS,
      ((JSAny selection) {
        purchases.add(Map<String, Object?>.from(selection.dartify() as Map));
        return Future.value(jsonEncode({'status': 'pending'}).toJS).toJS;
      }).toJS,
    );
    globalContext.setProperty('planarityRevenueCat'.toJS, api);
    addTearDown(
      () => globalContext.setProperty('planarityRevenueCat'.toJS, null),
    );
  }

  String? uid;
  final configured = <String>[];
  final presentations = <Map<String, Object?>>[];
  final purchases = <Map<String, Object?>>[];
  final catalog = <String, Object>{};
  final entitlementIds = <String, Set<String>>{};
  Completer<JSString>? checkout;

  void _dismiss() => complete({'status': 'dismissed'});

  void complete(Map<String, Object> result) {
    final current = checkout;
    if (current != null && !current.isCompleted) {
      current.complete(jsonEncode(result).toJS);
    }
  }

  Map<String, Object> info() {
    final entitlements = {
      for (final id in entitlementIds[uid] ?? <String>{})
        id: {
          'identifier': id,
          'isActive': true,
          'willRenew': false,
          'latestPurchaseDate': '2026-01-01',
          'originalPurchaseDate': '2026-01-01',
          'productIdentifier': id,
          'isSandbox': true,
        },
    };
    return {
      'entitlements': {'all': entitlements, 'active': entitlements},
      'allPurchaseDates': {},
      'activeSubscriptions': [],
      'allPurchasedProductIdentifiers': [],
      'nonSubscriptionTransactions': [],
      'firstSeen': '2026-01-01',
      'originalAppUserId': uid!,
      'allExpirationDates': {},
      'requestDate': '2026-01-01',
    };
  }
}

Widget _app(Widget home) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: home,
);

const _hasWebKey = bool.hasEnvironment('REVENUECAT_WEB_SDK_KEY');
const _hostedThemes = bool.fromEnvironment(
  'REVENUECAT_WEB_HOSTED_THEMES',
  defaultValue: true,
);

Future<void> _until(
  WidgetTester tester,
  bool Function() ready,
  String reason,
) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 100));
    // JS promise callbacks use the real browser microtask queue, outside FakeAsync.
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    if (ready()) return;
  }
  fail(reason);
}

void main() {
  final report = reportTestException;
  reportTestException = (details, description) {
    report(details, '$description\n${details.exceptionAsString()}');
  };
  testWidgets(
    'theme shop opens the member offering and applies checkout access',
    (tester) async {
      final store = _WebStore();
      final membership = Membership();
      final themes = AppThemeController();
      addTearDown(membership.dispose);
      addTearDown(themes.dispose);
      store.entitlementIds['member'] = {'plus', 'theme_blueprint'};
      membership.setUser(_User('member'));
      await tester.pumpWidget(
        _app(
          ThemesScreen(
            controller: themes,
            membership: membership,
            uid: 'member',
          ),
        ),
      );
      await _until(
        tester,
        () => membership.status == MembershipStatus.verified,
        'membership never loaded',
      );
      await tester.pumpAndSettle();
      final shop = find.text('shop themes').hitTestable();
      expect(shop, findsOneWidget);
      await tester.tap(shop);
      await tester.pump();
      expect(
        find.byType(WebHostedPaywallScreen, skipOffstage: false),
        findsOneWidget,
        reason:
            'fallback screens: ${find.byType(WebPurchaseScreen, skipOffstage: false).evaluate().length}',
      );
      await _until(
        tester,
        () => store.presentations.isNotEmpty,
        'theme paywall did not reach JavaScript',
      );

      expect(find.byType(WebHostedPaywallScreen), findsOneWidget);
      expect(store.presentations.single['offeringId'], 'themes_plus');
      expect(store.presentations.single['ownedThemeIds'], ['blueprint']);
      store.entitlementIds['member']!.add('theme_knot');
      store.complete({
        'status': 'purchased',
        'packageId': 'knot',
        'customerInfo': store.info(),
      });
      await _until(
        tester,
        () =>
            membership.ownsTheme('knot') &&
            find.byType(WebHostedPaywallScreen).evaluate().isEmpty,
        'theme checkout was not applied',
      );
      expect(membership.ownsTheme('knot'), isTrue);
      expect(find.byType(WebHostedPaywallScreen), findsNothing);
      membership.setUser(null);
      await tester.pumpAndSettle();
    },
    skip: !_hasWebKey || !_hostedThemes,
  );

  testWidgets(
    'Profile opens Plus and a switch dismisses the old account paywall',
    (tester) async {
      final store = _WebStore();
      final membership = Membership();
      addTearDown(membership.dispose);
      membership.setUser(_User('first'));
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => ProfileScreen.show(
                  context: context,
                  displayName: 'Ada',
                  lifetimeScore: 0,
                  membership: membership,
                  uid: 'first',
                  achievements: (_) => const SizedBox(),
                  friends: (_) => const SizedBox(),
                  accountSettings: (_, _, _) => const SizedBox(),
                ),
                child: const Text('profile'),
              ),
            ),
          ),
        ),
      );
      await _until(
        tester,
        () => membership.status == MembershipStatus.verified,
        'membership never loaded',
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('profile'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('planarity+'));
      await _until(
        tester,
        () => store.presentations.isNotEmpty,
        'Plus paywall did not reach JavaScript',
      );
      expect(store.presentations.single['offeringId'], 'plus');

      membership.setUser(_User('second'));
      await _until(
        tester,
        () =>
            membership.status == MembershipStatus.verified &&
            find.byType(WebHostedPaywallScreen).evaluate().isEmpty,
        'account switch did not close the paywall',
      );
      expect(store.configured, ['first', 'second']);
      expect(membership.plusActive, isFalse);
      expect(find.byType(WebHostedPaywallScreen), findsNothing);
      expect(find.byType(PlusScreen), findsNothing);
      membership.setUser(null);
      await tester.pumpAndSettle();
      expect(store.uid, isNull);
    },
    skip: !_hasWebKey,
  );

  testWidgets(
    'rollback picker uses the same bridge and blocks a pending theme',
    (tester) async {
      final store = _WebStore();
      final membership = Membership();
      addTearDown(membership.dispose);
      store.entitlementIds['member'] = {'plus', 'theme_blueprint'};
      store.catalog['all'] = {
        for (final (id, price) in [('themes', 3.0), ('themes_plus', 2.0)])
          id: {
            'identifier': id,
            'serverDescription': '',
            'metadata': {},
            'availablePackages': [
              for (final theme in ['blueprint', 'knot'])
                {
                  'identifier': theme,
                  'packageType': 'CUSTOM',
                  'product': {
                    'identifier': '${id}_$theme',
                    'description': '',
                    'title': '',
                    'price': price,
                    'priceString': '\$${price.toStringAsFixed(2)}',
                    'currencyCode': 'USD',
                  },
                  'presentedOfferingContext': {'offeringIdentifier': id},
                },
            ],
          },
      };
      membership.setUser(_User('member'));
      await tester.pumpWidget(
        _app(
          WebPurchaseScreen(
            membership: membership,
            uid: 'member',
            entry: PaywallEntry.themes,
          ),
        ),
      );
      await _until(
        tester,
        () => find.text('knot').evaluate().isNotEmpty,
        'rollback picker did not load',
      );
      expect(find.text('blueprint'), findsNothing);
      expect(find.text('\$3.00'), findsOneWidget);
      await tester.tap(find.text('knot'));
      await _until(
        tester,
        () => find
            .text('your purchase is being confirmed. check back shortly.')
            .evaluate()
            .isNotEmpty,
        'rollback checkout did not reach pending state',
      );
      expect(store.purchases.single['offeringId'], 'themes_plus');
      expect(store.purchases.single['amountMicros'], 2000000);
      final button = find.ancestor(
        of: find.text('knot'),
        matching: find.byType(OutlinedButton),
      );
      expect(tester.widget<OutlinedButton>(button).onPressed, isNull);
      membership.setUser(null);
      await tester.pumpAndSettle();
    },
    skip: !_hasWebKey,
  );
}
