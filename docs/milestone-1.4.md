# Milestone 1.4 implementation and release checks

## Features

- **#108:** Dynamic, Light, and Dark themes. Selection lives in the device-local
  `selected_theme` preference and survives sign-in/out. Only signed-in profiles
  expose the Themes section. New installs default to Dynamic.
- **#114:** Dynamic uses the native adaptive icon family; explicit Light/Dark
  request alternate icon families. OS tinting and launcher overrides can still
  affect presentation. Web and desktop theme selection has no native icon side
  effect.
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

- Switch Light/Dark/Dynamic in Profile → Themes; verify selected state, previews,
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
