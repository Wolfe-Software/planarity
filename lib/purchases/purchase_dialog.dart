import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../theme/action_tile_grid.dart';
import '../theme/app_theme.dart';
import '../theme/content_screen.dart';
import 'membership.dart';

class PlusScreen extends StatefulWidget {
  const PlusScreen({
    super.key,
    required this.membership,
    required this.uid,
    this.onBrowseThemes,
  });

  final Membership membership;
  final String uid;
  final VoidCallback? onBrowseThemes;

  @override
  State<PlusScreen> createState() => _PlusScreenState();
}

class _PlusScreenState extends State<PlusScreen> {
  static final _appStoreSubscriptions = Uri.https(
    'apps.apple.com',
    '/account/subscriptions',
  );
  bool _openingManagement = false;
  bool _managementUnavailable = false;

  bool get _active =>
      widget.membership.isSignedInAs(widget.uid) &&
      widget.membership.plusActive;
  bool get _canManage =>
      _active && widget.membership.plusBilling?.appStoreManaged != false;

  Future<bool> _launchManagement(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }

  Future<void> _openManagement() async {
    if (_openingManagement || !_canManage) return;
    setState(() {
      _openingManagement = true;
      _managementUnavailable = false;
    });
    final uri = widget.membership.plusManagementUri ?? _appStoreSubscriptions;
    var opened = await _launchManagement(uri);
    if (!opened && uri != _appStoreSubscriptions && mounted && _canManage) {
      opened = await _launchManagement(_appStoreSubscriptions);
    }
    if (!mounted) return;
    setState(() {
      _openingManagement = false;
      _managementUnavailable = !opened && _canManage;
    });
  }

  String _billingLabel(BuildContext context, PlusBillingDetails? billing) {
    final l10n = context.l10n;
    if (billing?.state == PlusBillingState.billingIssue) {
      return l10n.plusBillingIssue;
    }
    final periodEnd = billing?.periodEnd;
    if (periodEnd == null || !periodEnd.isAfter(DateTime.now())) {
      return l10n.plusBillingDetails;
    }
    final date = DateFormat.yMMMd(
      Localizations.localeOf(context).toString(),
    ).format(periodEnd.toLocal());
    return switch (billing?.state) {
      PlusBillingState.renews => l10n.plusRenewsOn(date),
      PlusBillingState.ends => l10n.plusAccessEndsOn(date),
      _ => l10n.plusBillingDetails,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final typography = Theme.of(context).textTheme;
    return ContentScreen(
      title: l10n.plusTitle,
      maxWidth: 460,
      child: FocusTraversalGroup(
        policy: WidgetOrderTraversalPolicy(),
        child: ListenableBuilder(
          listenable: widget.membership,
          builder: (context, _) {
            final active = _active;
            final billing = active ? widget.membership.plusBilling : null;
            final canManage = _canManage;
            final browseThemes = active ? widget.onBrowseThemes : null;
            final brightness = MediaQuery.platformBrightnessOf(context);
            return Column(
              spacing: 24,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 224),
                      child: ActionTileGrid(
                        columnOptions: const [1],
                        tiles: [
                          TileAction(
                            id: 'plus-status',
                            label: l10n.plusStatus,
                            detail: active
                                ? l10n.plusActive
                                : l10n.plusInactive,
                            icon: Icon(active ? Icons.check : Icons.block),
                            onPressed: null,
                            informational: true,
                          ),
                        ],
                      ),
                    ),
                    if (canManage) Text(_billingLabel(context, billing)),
                  ],
                ),
                if (active)
                  Column(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          l10n.plusIncluded,
                          style: typography.titleMedium,
                        ),
                      ),
                      ActionTileGrid(
                        key: const ValueKey('plus-benefits-grid'),
                        columnOptions: const [4, 3, 2],
                        tiles: [
                          TileAction(
                            id: 'plus-benefit-ad-free',
                            label: l10n.plusAdFree,
                            icon: const Icon(Icons.block),
                            onPressed: null,
                            informational: true,
                          ),
                          for (final theme in AppThemes.available)
                            if (AppThemes.paidEntitlements.containsKey(
                              theme.id,
                            ))
                              TileAction.artwork(
                                id: 'plus-benefit-${theme.id}',
                                label: theme.label(l10n),
                                image: AssetImage(theme.preview(brightness)),
                                brightness: theme.resolveBrightness(brightness),
                                onPressed: null,
                                informational: true,
                              ),
                          if (browseThemes != null)
                            TileAction(
                              id: 'plus-action-themes',
                              label: l10n.plusBrowseThemes,
                              icon: const Icon(Icons.palette_outlined),
                              onPressed: browseThemes,
                            ),
                        ],
                      ),
                    ],
                  ),
                if (canManage)
                  Column(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          l10n.plusAfterCancel,
                          style: typography.titleMedium,
                        ),
                      ),
                      Text(l10n.plusAfterCancelDescription),
                      if (_managementUnavailable)
                        Semantics(
                          liveRegion: true,
                          child: Text(l10n.plusManagementUnavailable),
                        ),
                      ActionTileGrid(
                        columnOptions: const [2],
                        tiles: [
                          TileAction(
                            id: 'plus-action-manage',
                            label: billing?.state == PlusBillingState.ends
                                ? l10n.plusManage
                                : l10n.plusCancel,
                            detail: l10n.plusAppStore,
                            icon: const Icon(Icons.open_in_new),
                            onPressed: _openingManagement
                                ? null
                                : _openManagement,
                          ),
                        ],
                      ),
                    ],
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
