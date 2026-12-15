# Milestone 1.4 implementation and release checks

## Features

- **#108:** Dynamic, Light, and Dark themes. Selection lives in the device-local
  `selected_theme` preference and survives sign-in/out. Only signed-in profiles
  expose the Themes section. New installs default to Dynamic.
- **#114:** Dynamic uses the native adaptive icon family; explicit Light/Dark
  request alternate icon families. OS tinting and launcher overrides can still
  affect presentation. Web and desktop theme selection has no native icon side
  effect.
- **#109:** Blueprint uses a blue board, white graph artwork, hatched nodes,
  checkbox move indicators, and a matching iOS and Android launcher icon.
  Players can use it through Planarity+ or own it permanently. A saved Blueprint
  selection falls back to Dynamic whenever the signed-in account lacks access.
- **#119:** `users/{uid}.app_version` records the runtime marketing version on
  creation, sign-in, startup, and resume. Recording is best effort, retries on
  subsequent reconciliations, and may record an older version if an older client
  is the last one observed. No bulk migration or index is required.

## Adding a theme

1. Register an `AppThemeDefinition` in `lib/theme/app_theme.dart` with a stable ID,
   localized label, brightness policy, palette builder, preview assets, and
   bundled icon identifier.
2. Supply `AppThemeTokens` in its `ThemeData.extensions` for graph edges, nodes,
   animated logo colors, and optional surface/board textures. Use Material theme
   properties for controls, fields, menus, and standard surfaces.
3. Add preview assets and native icon sets/aliases and extend the native adapters'
   supported IDs. Existing selection IDs and the Dynamic fallback must remain
   stable. An unknown stored ID falls back to Dynamic.

Appearance is independent from graph generation, progress, navigation, and input.
Use `AppThemeDialog`, `AppThemeSurface`, and `showThemedDialog` for new UI surfaces
so decoration and open dialogs follow the selected theme.

## Purchase setup

Publish the RevenueCat paywalls `plus`, `themes`, and `themes_plus` on offerings
with the same identifiers. The **shop themes** tile always opens a hosted
paywall: `themes` for non-subscribers and `themes_plus` for active subscribers.
The app refreshes the signed-in account's entitlements before choosing the
offering. Attach the three Planarity+ products to the `plus` entitlement. Add the
Test Store and App Store products to the corresponding packages before TestFlight:

| Offering | Package | Product |
| --- | --- | --- |
| `plus` | Monthly | `plus_monthly` |
| `plus` | Annual | `plus_yearly` |
| `plus` | Lifetime | `plus_lifetime` |

Both theme offerings must have these package identifiers. For each row, attach
the standard and discounted non-consumable products to the same entitlement:

| Package | Permanent entitlement | Paywall boolean |
| --- | --- | --- |
| `blueprint` | `theme_blueprint` | `theme_blueprint_owned` |
| `constellation` | `theme_constellation` | `theme_constellation_owned` |
| `knot` | `theme_knot` | `theme_knot_owned` |

The app hides **shop themes** once the account owns every paid theme. Plus
access to themes does not count as ownership.

Use standard RevenueCat package types for Monthly, Annual, and Lifetime. Configure
RevenueCat's Sandbox Testing Access for dedicated test accounts, including the
account used for App Review if access is restricted. Debug iOS builds use the
Test Store; TestFlight and App Store builds use the App Store SDK key.
Set the project's restore behavior to **Keep with original App User ID** to
require the same Planarity account when restoring.

### Hosted theme ownership rules

In the Paywall Editor for **both** `themes` and `themes_plus`:

1. Add the three booleans above as custom variables, each with default `false`.
   Older app builds do not send the flags and can keep using their existing
   purchase flow.
2. In **Paywall logic → Custom variables**, create a [visibility rule][rc-rules]
   per theme. In the `true` case, hide the entire corresponding package layer
   or its containing stack. Leave it visible in the `false` case. Keep restore
   purchases, terms, and privacy controls outside those stacks.
3. Preview each rule, then use the iOS build with the Test Store to try each
   offering with no themes owned, one owned (including the default package),
   and only one left to buy. Confirm that **buy theme** purchases a visible,
   unowned package even when the default package is hidden. The purchase button
   uses the selected package and cannot itself be hidden with a visibility
   rule. Adjust package selection and retest if the button still targets a
   hidden package.
4. Verify that restore updates ownership and that the shop tile disappears on
   acquiring the last paid theme. Confirm the equivalent App Store mappings in
   TestFlight and check that a purchased theme remains usable after Plus ends.
   Publish both verified paywalls before releasing the app that removes the
   local picker.

[rc-rules]: https://www.revenuecat.com/docs/tools/paywalls/creating-paywalls/rules

### Hosted copy and styling

Manage the hosted copy in RevenueCat's [Paywall Editor](https://www.revenuecat.com/docs/tools/paywalls/creating-paywalls/localization).
Use the [app's ARB files](../lib/l10n/) for established wording, including theme
names and restore controls. Use the same translations in `themes` and
`themes_plus` except for member pricing and eligibility copy. English reference
copy for the dashboard:

- Plus benefits: “play without ads, use all premium themes, and buy themes at a discount to keep them.”
- Monthly and yearly options: show the localized store price and billing period.
  Label lifetime as a one-time purchase. For recurring plans: “subscriptions
  renew automatically unless canceled. manage or cancel in your app store account
  settings.”
- Theme shop: “buy a theme once and keep it”
- Plus theme shop: “buy themes at your planarity+ price and keep them even without planarity+”
- Theme shop button: “buy theme”. Keep individual theme names on product cards.
- Footer labels: “restore purchases”, “terms of use”, and “privacy policy”.

Configure `ar_SA`, `de_DE`, `en_US`, `es_419`, `fr_FR`, `hi`, `id`, `it`, `ja`,
`ko`, `pt_BR`, `ru`, `tr`, `vi`, and `zh_Hans` on all three paywalls, with
`en_US` as their default. RevenueCat stores some translations under language-only
codes and matches the app's regional locale to the same language. Bengali and
Urdu use the hosted default; Planarity's surrounding UI remains localized.

Use the same package identifier in `themes` and `themes_plus` for each theme,
using lowercase letters, digits, and underscores.
The app sends `theme_<package>_regular_price` and `theme_<package>_has_savings`
when the same-currency standard price is higher. The hosted card should keep
its regular-price comparison hidden until that flag is true and always show
the member price as `{{ product.price }}`.

Use the project's uploaded Geist Mono font, which matches the [bundled app font](../assets/fonts/GeistMono-VariableFont_wght.ttf).
Check glyph fallback,
type hierarchy, square buttons, and contrast in both appearances: Planarity's
base light palette is black on white, and dark inverts it. Hosted paywalls do
not inherit the selected Flutter theme. Review the localized store names and
descriptions in App Store Connect as well.

In TestFlight, check the Plus plan choices, standard and discounted theme
prices, cancellation, and restoring on the same Planarity account. Compare a
theme owner with a Plus-only user after Plus expires. Spot-check all app locales
across the three paywalls, including currency and billing periods, Arabic RTL,
Bengali and Urdu fallback, large text, and VoiceOver on iPhone and iPad.

### Cross-platform purchases and access

`Membership` reads RevenueCat CustomerInfo directly using the signed-in Firebase
UID as the RevenueCat App User ID. Keep the existing UIDs, RevenueCat project,
offerings, and entitlement IDs so existing purchases continue to unlock access.

- **iOS:** hosted paywalls and StoreKit checkout/restore. Debug uses the Test
  Store; TestFlight and App Store builds use the existing App Store SDK key.
- **Web:** a web-only bridge uses the pinned `@revenuecat/purchases-js` SDK to
  present the published `plus`, `themes`, and `themes_plus` paywalls inside
  Planarity. The same SDK session supplies CustomerInfo and handles checkout
  through RevenueCat Billing and the existing Stripe connection. Confirm the
  web products map to the same entitlements as iOS and configure the support,
  terms, and privacy links in RevenueCat Billing checkout. Build the bridge once
  locally with Node.js 24 and use the **public SDK key for the RevenueCat
  Billing web app**:

  ```sh
  npm ci --prefix web_paywalls
  npm run build --prefix web_paywalls
  flutter run -d chrome --dart-define=REVENUECAT_WEB_SDK_KEY=<sandbox-public-key>
  ```

  Run the bridge build again after editing its JavaScript. The generated
  `web/revenuecat_bridge.js` is served from the same origin and lazy-loaded.
  In debug, both hosted flows are enabled by default. Set
  `--dart-define=REVENUECAT_WEB_HOSTED_PLUS=false` or
  `--dart-define=REVENUECAT_WEB_HOSTED_THEMES=false` to use the Flutter picker
  for that entry point, backed by the same JS SDK session.

  In GitHub Actions, set repository variable `REVENUECAT_WEB_SANDBOX_SDK_KEY`
  for purchase-enabled previews and `REVENUECAT_WEB_SDK_KEY` for production.
  A preview without its key can run the game with purchases unavailable.
  Production deploys require their own key. The public SDK keys are embedded
  in the client; never use a REST, developer, or Stripe secret key here.
  The deploy workflow shows hosted Plus on previews by default and uses the
  Flutter picker in production until explicitly enabled. The published Plus
  paywall currently refers to App Store settings for cancellation; update its
  copy in RevenueCat so it also applies to web subscribers before setting
  `REVENUECAT_WEB_HOSTED_PLUS=true`. Set `REVENUECAT_WEB_HOSTED_THEMES=true`
  after verifying both theme paywalls in Chrome and Safari. Set either flag to
  `false` to roll that entry point back to the picker independently.
- **Android:** entitlement reads only. Use `flutter run` or
  `flutter build apk --debug` with the existing Test Store key while Google
  Play is unavailable. Once the matching Google Play app has a RevenueCat SDK
  key, supply `--dart-define=REVENUECAT_ANDROID_SDK_KEY=<google-play-public-key>`
  to non-debug builds. Until then those builds have no entitlement lookup.
  Google Play checkout is a separate release task.

Before production, test purchase, cancellation, expiry/grace, lifetime,
management, and account switching with sandbox accounts. Check iOS-to-web
and web-to-iOS access with the same account, and Test Store access on Android.
RevenueCat Billing management links may fall back to the customer's
subscription email. Verify Apple never opens the web portal, and vice versa.
Review the published privacy policy for RevenueCat and Stripe before enabling
web checkout.

The theme paywalls receive typed ownership and price-comparison variables on
web. In addition, the bridge removes owned and pending packages from both the
offering's package list and its checkout lookup. In sandbox, verify both theme
offerings with the default card owned and with only one theme left. Verify that
the checkout amount and package agree with the visible card, that the receipt
unlocks the expected permanent entitlement, and that savings are hidden for
missing, equal, or mismatched-currency prices. Do not enable hosted themes in
deployed builds until those checks pass in Chrome and Safari.

The automated tests use mock RevenueCat responses and do not charge a card:

```sh
npm test --prefix web_paywalls
flutter test --platform chrome \
  --dart-define=REVENUECAT_WEB_SDK_KEY=rcb_sb_widget_test \
  --dart-define=REVENUECAT_WEB_HOSTED_THEMES=true \
  test/web_hosted_paywall_test.dart
```

Firebase UIDs are visible in friend invites. Review the customer data available
to the public SDK with controlled test accounts before rollout; a UID is not
an authentication credential. Confirm whether RevenueCat enforces member-only
prices at checkout. The app filters membership pricing in the picker, but
client-side filtering is not a payment authorization rule.

For a staged cutover, first exercise the SDK-backed preview while the current
production deployment is still available for rollback. Verify no supported old
client still needs `/api/entitlements` before promoting the new build. The new
deployment no longer serves the route. After the rollback window, remove
endpoint-only Vercel environment variables and revoke the old REST key if it
was dedicated to the endpoint.

## Asset generation

The source artwork is `assets/app_icon*.png`. Regenerate all platforms and then
the adaptive/alternate theme assets in this order:

```sh
dart run flutter_launcher_icons
dart run tool/generate_theme_icons.dart
```

The second command generates Flutter previews, iOS Any/Dark/Tinted asset sets,
and Android normal/night adaptive and legacy icons. The iOS alternate sets are
included through Xcode's `ASSETCATALOG_COMPILER_ALTERNATE_APPICON_NAMES` setting.

## Automated verification

```sh
flutter gen-l10n
flutter analyze
flutter test
flutter build web
flutter build apk --debug
flutter build ios --simulator --debug
flutter test integration_test/theme_icon_test.dart -d <simulator-or-emulator-id>

npm ci --prefix test/firestore
npx -y firebase-tools@latest emulators:exec --config firebase.emulators.json \
  --only firestore --project demo-planarity 'npm --prefix test/firestore test'
```

The Firestore emulator requires Java 21+. The rules tests use a demo project and
cover legacy documents, new metadata, downgrade recording, invalid types and
lengths, non-owner writes, reciprocal friend updates, and schema validation.

On iOS, the unattended integration run skips native icon changes because UIKit
shows a system confirmation outside Flutter's widget tree. To verify switching,
run the integration command with `--dart-define=RUN_NATIVE_ICON_TESTS=true` and
acknowledge each native icon-change dialog. Android runs native switching without
this opt-in; the picker/persistence test runs on both platforms.

## Release sequence

1. Deploy `firestore.rules` to the existing `planarity-xyz` `(default)` Standard
   database **before** distributing 1.4 clients. `app_version` is optional to
   preserve compatibility with older clients.
2. Verify the platform checks below on installed release candidates.
3. Publish the 1.4.0 builds and web release. Build-name overrides are reflected in
   metadata automatically by `package_info_plus`.

## Installed-device acceptance checks

- Switch Light/Dark/Dynamic/Blueprint in Profile → Themes; verify selected state, previews,
  fields, modals, leaderboard, animated logo, gameplay, and share cards.
- Cold restart and sign out/in; retain selection. Confirm guests have no picker.
- With Dynamic selected, change OS light/dark mode while running and while the
  app is closed. The adaptive launcher icon should update on supported launchers.
- On iPhone and iPad, test Automatic/Light/Dark/Tinted Home Screen presentation,
  explicit alternate icons, switching back to Dynamic, and the system icon-change
  notification. Global OS overrides take precedence over app artwork.
- On Android, test pre-33 and 33+ launchers, themed icons, restart/update after
  switching, and existing launcher shortcuts. Exactly one launcher alias should
  be enabled. Test `https://planarity.xyz/?invite=<uid>` deep links after switching.
- Check narrow/wide profiles, all localized tile labels, RTL, and enlarged text.
- Confirm theme changes preserve an active game's graph, score, and used moves.
- Check new/existing authenticated documents and offline/reconnect/resume for
  `app_version`. Version recording failures must not prevent gameplay.

Build and emulator checks do not replace the launcher/device acceptance checks.
