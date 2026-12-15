import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../purchases/membership.dart';
import 'app_theme.dart';
import 'app_theme_controller.dart';
import 'action_tile_grid.dart';
import 'content_screen.dart';

class ThemesScreen extends StatefulWidget {
  const ThemesScreen({
    super.key,
    required this.controller,
    this.membership,
    this.uid,
  });

  final AppThemeController controller;
  final Membership? membership;
  final String? uid;

  @override
  State<ThemesScreen> createState() => _ThemesScreenState();
}

class _ThemesScreenState extends State<ThemesScreen> {
  bool _shopUnavailable = false;

  AppThemeController get controller => widget.controller;
  bool get _canPurchase =>
      widget.membership?.supportsPurchases == true &&
      widget.membership!.ownsAllThemes == false &&
      widget.uid != null &&
      widget.membership!.isSignedInAs(widget.uid!);

  Future<void> _shopThemes() async {
    if (!_canPurchase) return;
    final membership = widget.membership!;
    final uid = widget.uid!;
    final locale = Localizations.localeOf(context);
    setState(() => _shopUnavailable = false);
    try {
      await membership.presentPaywall(uid, PaywallEntry.themes, locale);
    } catch (_) {
      if (mounted && widget.uid == uid && membership.isSignedInAs(uid)) {
        setState(() => _shopUnavailable = true);
      }
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([controller, widget.membership]),
    builder: (context, _) {
      final l10n = context.l10n;
      final brightness = MediaQuery.platformBrightnessOf(context);
      return ContentScreen(
        maxWidth: 640,
        title: l10n.themes,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ActionTileGrid(
              tiles: [
                for (final definition in controller.availableThemes)
                  if (controller.canUse(definition.id))
                    _themeTile(definition, brightness),
                if (_canPurchase)
                  TileAction(
                    id: 'theme-shop',
                    label: l10n.shopThemes,
                    icon: const Icon(Icons.storefront_outlined),
                    onPressed: widget.membership!.presentingPaywall
                        ? null
                        : _shopThemes,
                  ),
              ],
            ),
            if (_canPurchase) ...[
              const SizedBox(height: 8),
              if (widget.membership!.presentingPaywall)
                const LinearProgressIndicator(),
              if (_shopUnavailable)
                Semantics(
                  liveRegion: true,
                  child: Text(l10n.purchaseUnavailable),
                ),
            ],
          ],
        ),
      );
    },
  );

  TileAction _themeTile(AppThemeDefinition definition, Brightness brightness) {
    final l10n = context.l10n;
    final membership = widget.membership;
    final selected = controller.selected.id == definition.id;
    final detail = !AppThemes.paidEntitlements.containsKey(definition.id)
        ? null
        : membership?.ownsTheme(definition.id) == true
        ? l10n.blueprintOwned
        : membership?.plusActive == true
        ? l10n.blueprintIncluded
        : null;
    return TileAction.artwork(
      id: 'theme-${definition.id}',
      selected: selected,
      label: definition.label(l10n),
      detail: detail,
      image: AssetImage(definition.preview(brightness)),
      brightness: definition.resolveBrightness(brightness),
      onPressed: () => controller.select(definition.id),
    );
  }
}
