import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:planarity/l10n/app_localizations.dart';
import 'package:planarity/main.dart';
import 'package:planarity/purchases/membership.dart';
import 'package:planarity/purchases/purchase_dialog.dart';
import 'package:planarity/theme/action_tile_grid.dart';
import 'package:planarity/theme/app_theme.dart';
import 'package:planarity/theme/app_theme_controller.dart';
import 'package:planarity/theme/themes_screen.dart';

class _User extends Fake implements User {
  _User([this.uid = 'paywall-account']);

  @override
  final String uid;
}

void main() {
  testWidgets(
    'Android debug reads SDK entitlements without enabling checkout',
    (tester) async {
      const channel = MethodChannel('purchases_flutter');
      final messenger = tester.binding.defaultBinaryMessenger;
      final membership = Membership();
      final user = _User();
      final configurations = <Map<Object?, Object?>>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        return switch (call.method) {
          'isConfigured' => configurations.isNotEmpty,
          'setupPurchases' => configurations.add(
            call.arguments as Map<Object?, Object?>,
          ),
          'getAppUserID' => user.uid,
          'logOut' => _customerInfo('anonymous', {}),
          'getCustomerInfo' => _customerInfo(user.uid, {
            'plus': _entitlement('plus', 'plus_lifetime'),
            'theme_blueprint': _entitlement('theme_blueprint', 'blueprint'),
          }),
          _ => null,
        };
      });
      addTearDown(() {
        membership.dispose();
        messenger.setMockMethodCallHandler(channel, null);
      });

      membership.setUser(user);
      await membership.refresh();

      expect(membership.plusActive, isTrue);
      expect(membership.ownsTheme('blueprint'), isTrue);
      expect(membership.supportsPurchases, isFalse);
      expect(configurations.single['apiKey'], startsWith('test_'));
      expect(configurations.single['appUserId'], user.uid);
      membership.setUser(null);
      await tester.pump();
    },
    variant: const TargetPlatformVariant({TargetPlatform.android}),
  );

  testWidgets(
    'SDK grace period preserves web-billed Plus after nominal expiry',
    (tester) async {
      final membership = Membership();
      final user = _User();
      const channel = MethodChannel('purchases_flutter');
      final messenger = tester.binding.defaultBinaryMessenger;
      final expired = DateTime.now().toUtc().subtract(const Duration(hours: 1));
      final graceEnd = expired.add(const Duration(days: 2));
      messenger.setMockMethodCallHandler(channel, (call) async {
        return switch (call.method) {
          'isConfigured' => true,
          'getAppUserID' => user.uid,
          'logOut' => _customerInfo('anonymous', {}),
          'getCustomerInfo' => {
            ..._customerInfo(user.uid, {}),
            'entitlements': {
              'active': {},
              'all': {
                'plus': {
                  ..._entitlement('plus', 'web_monthly'),
                  'isActive': false,
                  'store': 'RC_BILLING',
                  'expirationDate': expired.toIso8601String(),
                },
              },
            },
            'subscriptionsByProductIdentifier': {
              'web_monthly': {
                'productIdentifier': 'web_monthly',
                'store': 'RC_BILLING',
                'expiresDate': expired.toIso8601String(),
                'gracePeriodExpiresDate': graceEnd.toIso8601String(),
                'purchaseDate': '2026-01-01',
                'isActive': false,
                'willRenew': false,
                'isSandbox': true,
                'managementURL': 'https://billing.revenuecat.com/portal',
              },
            },
            'managementURL': 'https://apps.apple.com/account/subscriptions',
          },
          _ => null,
        };
      });
      addTearDown(() {
        membership.dispose();
        messenger.setMockMethodCallHandler(channel, null);
      });
      membership.setUser(user);
      await membership.refresh();

      expect(membership.plusActive, isTrue);
      expect(membership.plusBilling?.state, PlusBillingState.billingIssue);
      expect(membership.plusManagementUri?.host, 'billing.revenuecat.com');
      membership.setUser(null);
      await tester.pump();
    },
    variant: const TargetPlatformVariant({TargetPlatform.iOS}),
  );

  const devAllThemes = bool.fromEnvironment('PLANARITY_DEV_ALL_THEMES');
  for (final (language, expectedLocale, offering, missing, standard, comparison)
      in [
        ('fr', 'fr-FR', 'plus', false, (2.0, 'EUR'), false),
        ('en', 'en-US', 'plus', false, (2.0, 'EUR'), false),
        ('ar', 'ar-SA', 'plus', false, (2.0, 'EUR'), false),
        ('bn', 'en-US', 'themes', false, (2.0, 'EUR'), false),
        ('ur', 'en-US', 'themes_plus', false, (2.0, 'EUR'), true),
        ('ja', 'ja-JP', 'themes_plus', true, (2.0, 'EUR'), false),
        ('en', 'en-US', 'themes_plus', false, (2.0, 'USD'), false),
        ('de', 'de-DE', 'themes_plus', false, (1.0, 'EUR'), false),
        ('es', 'es-419', 'themes_plus', false, null, false),
      ]) {
    testWidgets('$language routes to $offering (missing: $missing)', (
      tester,
    ) async {
      final membership = Membership();
      final themes = AppThemeController();
      membership.addListener(
        () => themes.setPaidThemeAccess(membership.paidThemeAccess),
      );
      final user = _User();
      var storeUserId = user.uid;
      final calls = <MethodCall>[];
      const purchases = MethodChannel('purchases_flutter');
      const paywalls = MethodChannel('purchases_ui_flutter');
      const urls = MethodChannel('plugins.flutter.io/url_launcher');
      final messenger = tester.binding.defaultBinaryMessenger;
      final fromProfile = offering == 'plus';
      final purchasePlus = fromProfile && language != 'fr';
      final narrowRtl = language == 'ur' || language == 'ar';
      const managementUrl =
          'https://apps.apple.com/account/subscriptions?source=store';
      const fallbackUrl = 'https://apps.apple.com/account/subscriptions';
      var ownsBlueprint = false;
      var themePackages = ['blueprint', 'constellation', 'knot'];
      var nextThemePaywallResult = 'PURCHASED';
      final hasPlus = offering == 'themes_plus';
      final active = {
        if (hasPlus) 'plus': _entitlement('plus', 'plus_lifetime'),
      };
      final periodEnd = DateTime.now().toUtc().add(const Duration(days: 30));
      Map<String, Object> plusSubscription({
        bool renews = true,
        bool billingIssue = false,
      }) => {
        ..._entitlement('plus', 'plus_monthly'),
        'store': 'APP_STORE',
        'ownershipType': 'PURCHASED',
        'periodType': 'NORMAL',
        'expirationDate': periodEnd.toIso8601String(),
        'willRenew': renews,
        if (billingIssue) 'billingIssueDetectedAt': '2026-01-01',
      };
      var failRefresh = false;
      var openFallback = true;
      Map<String, Object> info() => {
        'entitlements': {
          for (final key in ['all', 'active'])
            key: {
              ...active,
              if (ownsBlueprint)
                'theme_blueprint': _entitlement(
                  'theme_blueprint',
                  'theme_blueprint',
                ),
            },
        },
        'allPurchaseDates': {},
        'activeSubscriptions': [],
        'allPurchasedProductIdentifiers': [],
        'nonSubscriptionTransactions': [],
        'firstSeen': '2026-01-01',
        'originalAppUserId': storeUserId,
        'allExpirationDates': {},
        'requestDate': '2026-01-01',
        if (fromProfile) 'managementURL': managementUrl,
      };
      messenger.setMockMethodCallHandler(purchases, (call) async {
        calls.add(call);
        if (call.method == 'getCustomerInfo' && failRefresh) {
          throw PlatformException(code: 'offline');
        }
        if (call.method == 'logIn') {
          storeUserId = call.arguments['appUserID'] as String;
          return {'customerInfo': info(), 'created': false};
        }
        return switch (call.method) {
          'isConfigured' => true,
          'getAppUserID' => storeUserId,
          'getCustomerInfo' => info(),
          'restorePurchases' => info(),
          'logOut' => info(),
          'getOfferings' => {
            'all': {
              for (final id in ['plus', 'themes', 'themes_plus'])
                if ((!missing || id != offering) &&
                    (id != 'themes' || standard != null))
                  id: {
                    'identifier': id,
                    'serverDescription': '',
                    'metadata': {},
                    'availablePackages': [
                      for (final theme
                          in id == 'plus' ? ['plus'] : themePackages)
                        {
                          'identifier': theme,
                          'packageType': 'CUSTOM',
                          'product': {
                            'identifier': id,
                            'description': '',
                            'title': '',
                            'price': id == 'themes' ? standard!.$1 : 1.0,
                            'priceString': id == 'themes' ? '2,00 €' : '1,00 €',
                            'currencyCode': id == 'themes'
                                ? standard!.$2
                                : 'EUR',
                          },
                          'presentedOfferingContext': {
                            'offeringIdentifier': id,
                          },
                        },
                    ],
                  },
            },
          },
          _ => null,
        };
      });
      messenger.setMockMethodCallHandler(paywalls, (call) async {
        calls.add(call);
        if (purchasePlus) {
          active['plus'] = plusSubscription();
          return 'PURCHASED';
        }
        if (offering == 'plus') return 'CANCELLED';
        switch (nextThemePaywallResult) {
          case 'PURCHASED':
            if (!ownsBlueprint) {
              ownsBlueprint = true;
            } else {
              active['theme_knot'] = _entitlement('theme_knot', 'theme_knot');
            }
          case 'RESTORED':
            active['theme_constellation'] = _entitlement(
              'theme_constellation',
              'theme_constellation',
            );
        }
        return nextThemePaywallResult;
      });
      if (fromProfile) {
        messenger.setMockMethodCallHandler(urls, (call) async {
          calls.add(call);
          return openFallback && call.arguments['url'] == fallbackUrl;
        });
      }
      addTearDown(() {
        membership.dispose();
        themes.dispose();
        messenger.setMockMethodCallHandler(purchases, null);
        messenger.setMockMethodCallHandler(paywalls, null);
        if (fromProfile) messenger.setMockMethodCallHandler(urls, null);
      });
      membership.setUser(user);
      if (narrowRtl) {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(320, 700);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
      }
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(language),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          builder: (context, child) => narrowRtl
              ? MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: const TextScaler.linear(1.8)),
                  child: child!,
                )
              : child!,
          home: fromProfile
              ? Builder(
                  builder: (context) => Scaffold(
                    body: TextButton(
                      onPressed: () => ProfileScreen.show(
                        context: context,
                        displayName: 'Ada',
                        lifetimeScore: 0,
                        membership: membership,
                        uid: user.uid,
                        achievements: (_) => const SizedBox(),
                        friends: (_) => const SizedBox(),
                        accountSettings: (_, _, _) => const SizedBox(),
                        themes: (_) => ThemesScreen(
                          controller: themes,
                          membership: membership,
                          uid: user.uid,
                        ),
                      ),
                      child: const Text('open profile'),
                    ),
                  ),
                )
              : ThemesScreen(
                  controller: themes,
                  membership: membership,
                  uid: user.uid,
                ),
        ),
      );
      if (fromProfile) {
        await tester.tap(find.text('open profile'));
        await tester.pumpAndSettle();
      }
      final screen = find.byType(fromProfile ? ProfileScreen : ThemesScreen);
      final l10n = AppLocalizations.of(tester.element(screen));
      final entry = find.text(fromProfile ? l10n.plusTitle : l10n.shopThemes);
      final blueprint = find.byKey(const ValueKey('theme-blueprint'));
      final knot = find.byKey(const ValueKey('theme-knot'));
      if (offering != 'plus') {
        await tester.pumpAndSettle();
        expect(
          blueprint,
          hasPlus || devAllThemes ? findsOneWidget : findsNothing,
        );
        expect(knot, hasPlus || devAllThemes ? findsOneWidget : findsNothing);
        if (hasPlus) {
          expect(find.text(l10n.blueprintIncluded), findsNWidgets(3));
        }
        final shopRow = find.ancestor(
          of: entry,
          matching: find.byType(OutlinedButton),
        );
        final light = find.byKey(const ValueKey('theme-light'));
        expect(tester.getSize(shopRow).width, tester.getSize(light).width);
        expect(
          find.descendant(
            of: shopRow,
            matching: find.byIcon(Icons.storefront_outlined),
          ),
          findsOneWidget,
        );
      }
      await tester.ensureVisible(entry);
      await tester.tap(entry);
      await tester.pumpAndSettle();

      final presentations = calls.where(
        (call) => call.method == 'presentPaywall',
      );
      if (missing) {
        expect(presentations, isEmpty);
        expect(find.text(l10n.purchaseUnavailable), findsOneWidget);
        active.remove('plus');
        await membership.refresh();
        await tester.pump();
        expect(blueprint, devAllThemes ? findsOneWidget : findsNothing);
      } else {
        expect(presentations.single.arguments['offeringIdentifier'], offering);
        Map<String, Object> themeVariables({
          bool blueprintOwned = false,
          bool knotOwned = false,
        }) => {
          'theme_blueprint_owned': blueprintOwned,
          'theme_constellation_owned': false,
          'theme_knot_owned': knotOwned,
          if (comparison)
            for (final id in ['blueprint', 'constellation', 'knot']) ...{
              'theme_${id}_regular_price': '2,00 €',
              'theme_${id}_has_savings': true,
            },
        };
        expect(
          presentations.single.arguments['customVariables'],
          fromProfile ? null : themeVariables(),
        );
        expect(
          calls
              .singleWhere((call) => call.method == 'overridePreferredUILocale')
              .arguments['locale'],
          expectedLocale,
        );
        expect(membership.ownsTheme('blueprint'), offering != 'plus');
        if (purchasePlus) {
          expect(find.byType(PlusScreen), findsOneWidget);
          expect(find.text(l10n.plusActive), findsOneWidget);
          final statusTile = find.byKey(const ValueKey('plus-status'));
          expect(
            find.descendant(of: statusTile, matching: find.byIcon(Icons.check)),
            findsOneWidget,
          );
          expect(
            tester.getBottomLeft(find.text(l10n.plusStatus)).dy,
            lessThanOrEqualTo(tester.getTopLeft(find.text(l10n.plusActive)).dy),
          );
          expect(
            find.descendant(
              of: statusTile,
              matching: find.byType(OutlinedButton),
            ),
            findsNothing,
          );
          final date = DateFormat.yMMMd(language).format(periodEnd.toLocal());
          expect(find.text(l10n.plusRenewsOn(date)), findsOneWidget);
          expect(find.text(l10n.plusAdFree), findsOneWidget);
          expect(find.text(l10n.themeBlueprint), findsOneWidget);
          final browseThemes = find.text(l10n.plusBrowseThemes);
          final manageTile = find.byKey(const ValueKey('plus-action-manage'));
          final themesTile = find.byKey(const ValueKey('plus-action-themes'));
          final grid = find.byKey(const ValueKey('plus-benefits-grid'));
          final adFreeTile = find.byKey(const ValueKey('plus-benefit-ad-free'));
          expect(grid, findsOneWidget);
          final includedThemes = AppThemes.available
              .where(
                (theme) => AppThemes.paidEntitlements.containsKey(theme.id),
              )
              .toList();
          final benefits = tester.widget<ActionTileGrid>(grid).tiles;
          expect(benefits.map((tile) => tile.label), [
            l10n.plusAdFree,
            ...includedThemes.map((theme) => theme.label(l10n)),
            l10n.plusBrowseThemes,
          ]);
          for (final tile in benefits.take(benefits.length - 1)) {
            expect(
              find.descendant(
                of: find.byKey(ValueKey(tile.id)),
                matching: find.byType(OutlinedButton),
              ),
              findsNothing,
            );
          }
          final brightness = MediaQuery.platformBrightnessOf(
            tester.element(grid),
          );
          expect(
            benefits
                .skip(1)
                .take(includedThemes.length)
                .map((tile) => tile.artwork?.image.assetName),
            includedThemes.map((theme) => theme.preview(brightness)),
          );
          expect(
            find.descendant(of: adFreeTile, matching: find.byIcon(Icons.block)),
            findsOneWidget,
          );
          expect(
            find.descendant(
              of: themesTile,
              matching: find.byIcon(Icons.palette_outlined),
            ),
            findsOneWidget,
          );
          expect(
            tester.getBottomLeft(find.text(l10n.plusRenewsOn(date))).dy,
            lessThan(tester.getTopLeft(grid).dy),
          );
          expect(
            tester.getTopLeft(manageTile).dy,
            greaterThan(
              tester
                  .getBottomLeft(find.text(l10n.plusAfterCancelDescription))
                  .dy,
            ),
          );
          if (narrowRtl) {
            tester.view.physicalSize = const Size(215, 700);
            await tester.pumpAndSettle();
            expect(
              tester.getTopLeft(themesTile).dy,
              greaterThan(tester.getBottomLeft(adFreeTile).dy),
            );
            expect(tester.takeException(), isNull);
            tester.view.physicalSize = const Size(320, 700);
            await tester.pumpAndSettle();
          } else {
            expect(
              tester.getSize(statusTile).width,
              greaterThan(tester.getSize(adFreeTile).width),
            );
            expect(
              tester.getTopLeft(adFreeTile).dy,
              tester
                  .getTopLeft(
                    find.byKey(const ValueKey('plus-benefit-blueprint')),
                  )
                  .dy,
            );
          }

          FocusManager.instance.primaryFocus?.unfocus();
          await tester.sendKeyEvent(LogicalKeyboardKey.tab);
          await tester.pumpAndSettle();
          await tester.sendKeyEvent(LogicalKeyboardKey.tab);
          await tester.pumpAndSettle();
          expect(Focus.of(tester.element(browseThemes)).hasFocus, isTrue);
          await tester.sendKeyEvent(LogicalKeyboardKey.tab);
          await tester.pumpAndSettle();
          expect(
            Focus.of(tester.element(find.text(l10n.plusCancel))).hasFocus,
            isTrue,
          );
          await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
          await tester.sendKeyEvent(LogicalKeyboardKey.tab);
          await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
          await tester.pumpAndSettle();
          expect(Focus.of(tester.element(browseThemes)).hasFocus, isTrue);
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pumpAndSettle();
          expect(find.byType(ThemesScreen), findsOneWidget);
          await tester.tap(find.byType(BackButton));
          await tester.pumpAndSettle();
          expect(find.byType(PlusScreen), findsOneWidget);
          await tester.ensureVisible(find.text(l10n.plusCancel));
          await tester.tap(find.text(l10n.plusCancel));
          await tester.pumpAndSettle();
          expect(
            calls
                .where((call) => call.method == 'launch')
                .map((call) => call.arguments['url']),
            [managementUrl, fallbackUrl],
          );
          expect(membership.plusActive, isTrue);

          openFallback = false;
          await tester.tap(find.text(l10n.plusCancel));
          await tester.pumpAndSettle();
          expect(find.text(l10n.plusManagementUnavailable), findsOneWidget);
          expect(
            tester.getBottomLeft(find.text(l10n.plusManagementUnavailable)).dy,
            lessThan(tester.getTopLeft(manageTile).dy),
          );
          openFallback = true;

          active['plus'] = plusSubscription(renews: false);
          await membership.refresh();
          await tester.pumpAndSettle();
          expect(find.text(l10n.plusAccessEndsOn(date)), findsOneWidget);
          expect(find.text(l10n.plusManage), findsOneWidget);
          expect(find.text(l10n.plusCancel), findsNothing);

          active['plus'] = plusSubscription(renews: false, billingIssue: true);
          await membership.refresh();
          await tester.pumpAndSettle();
          expect(find.text(l10n.plusBillingIssue), findsOneWidget);
          expect(find.text(l10n.plusAccessEndsOn(date)), findsNothing);
          await tester.ensureVisible(manageTile);
          expect(find.text(l10n.plusCancel).hitTestable(), findsOneWidget);

          failRefresh = true;
          await membership.refresh();
          await tester.pumpAndSettle();
          expect(find.text(l10n.plusActive), findsOneWidget);
          expect(find.text(l10n.plusBillingDetails), findsOneWidget);
          failRefresh = false;

          active['plus'] = {...plusSubscription(), 'store': 'PROMOTIONAL'};
          await membership.refresh();
          await tester.pumpAndSettle();
          expect(find.text(l10n.plusActive), findsOneWidget);
          expect(
            tester.widget<ActionTileGrid>(grid).tiles,
            hasLength(benefits.length),
          );
          expect(manageTile, findsNothing);
          expect(themesTile, findsOneWidget);

          await tester.tap(find.byType(BackButton));
          await tester.pumpAndSettle();
          await tester.ensureVisible(entry);
          await tester.tap(entry);
          await tester.pumpAndSettle();
          expect(find.byType(PlusScreen), findsOneWidget);
          expect(presentations, hasLength(1));
          ownsBlueprint = true;
          active.remove('plus');
          await membership.refresh();
          await tester.pumpAndSettle();
          expect(find.text(l10n.plusInactive), findsOneWidget);
          expect(
            find.descendant(of: statusTile, matching: find.byIcon(Icons.block)),
            findsOneWidget,
          );
          expect(grid, findsNothing);
          expect(manageTile, findsNothing);
          expect(browseThemes, findsNothing);
          expect(membership.paidThemeAccess, {'blueprint'});

          active['plus'] = plusSubscription();
          await membership.refresh();
          await tester.pumpAndSettle();
          expect(find.text(l10n.plusRenewsOn(date)), findsOneWidget);
          membership.setUser(_User('other-account'));
          await tester.pumpAndSettle();
          expect(membership.plusActive, isTrue);
          expect(find.text(l10n.plusRenewsOn(date)), findsNothing);
          expect(find.text(l10n.plusCancel), findsNothing);
        } else if (fromProfile) {
          expect(find.byType(ProfileScreen), findsOneWidget);
          expect(find.byType(PlusScreen), findsNothing);
        }
        if (offering != 'plus') {
          expect(find.text(l10n.shopThemes), findsOneWidget);
          expect(blueprint, findsOneWidget);
          expect(find.text(l10n.blueprintOwned), findsOneWidget);
        }
        if (language == 'bn') {
          themePackages = ['blueprint'];
          await tester.ensureVisible(entry);
          await tester.tap(entry);
          await tester.pumpAndSettle();
          expect(presentations, hasLength(1));
          expect(find.text(l10n.purchaseUnavailable), findsOneWidget);
          themePackages = ['blueprint', 'constellation', 'knot'];
          nextThemePaywallResult = 'CANCELLED';
        }

        if (language == 'ur' || language == 'bn') {
          await tester.ensureVisible(entry);
          await tester.tap(entry);
          await tester.pumpAndSettle();
          expect(presentations, hasLength(2));
          expect(presentations.last.arguments['offeringIdentifier'], offering);
          expect(
            presentations.last.arguments['customVariables'],
            themeVariables(blueprintOwned: true),
          );
          expect(find.byType(Dialog), findsNothing);
          expect(membership.ownsTheme('knot'), language == 'ur');
          expect(membership.ownsAllThemes, isFalse);
        }

        if (language == 'ur') {
          nextThemePaywallResult = 'RESTORED';
          await tester.ensureVisible(entry);
          await tester.tap(entry);
          await tester.pumpAndSettle();
          expect(presentations, hasLength(3));
          expect(
            presentations.last.arguments['customVariables'],
            themeVariables(blueprintOwned: true, knotOwned: true),
          );
          expect(membership.ownsAllThemes, isTrue);
          expect(entry, findsNothing);
        }
        expect(
          calls.where(
            (call) =>
                ['purchasePackage', 'restorePurchases'].contains(call.method),
          ),
          isEmpty,
        );
        if (hasPlus) {
          active.remove('plus');
          await membership.refresh();
          expect(membership.plusActive, isFalse);
          expect(membership.paidThemeAccess, contains('blueprint'));
          expect(membership.paidThemeAccess.contains('knot'), language == 'ur');
          await tester.pump();
          expect(blueprint, findsOneWidget);
        }
      }
      membership.setUser(null);
      await tester.pumpAndSettle();
    }, variant: const TargetPlatformVariant({TargetPlatform.iOS}));
  }
}

Map<String, Object> _customerInfo(
  String userId,
  Map<String, Object> entitlements,
) => {
  'entitlements': {'all': entitlements, 'active': entitlements},
  'allPurchaseDates': {},
  'activeSubscriptions': [],
  'allPurchasedProductIdentifiers': [],
  'nonSubscriptionTransactions': [],
  'firstSeen': '2026-01-01',
  'originalAppUserId': userId,
  'allExpirationDates': {},
  'requestDate': '2026-01-01',
};

Map<String, Object> _entitlement(String id, String product) => {
  'identifier': id,
  'isActive': true,
  'willRenew': false,
  'latestPurchaseDate': '2026-01-01',
  'originalPurchaseDate': '2026-01-01',
  'productIdentifier': product,
  'isSandbox': true,
};
