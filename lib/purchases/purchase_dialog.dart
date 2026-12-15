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
  Future<bool> _launchManagement(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }

  Future<void> _openManagement() async {
    final store = _active ? widget.membership.plusBilling?.store : null;
    final isApple = store == PlusBillingStore.appStore;
    final uri =
        widget.membership.plusManagementUri ??
        (isApple ? _appStoreSubscriptions : null);
    if (_openingManagement || store == null || uri == null) return;
    setState(() {
      _openingManagement = true;
      _managementUnavailable = false;
    });
    var opened = await _launchManagement(uri);
    if (!opened &&
        isApple &&
        uri != _appStoreSubscriptions &&
        mounted &&
        _active &&
        widget.membership.plusBilling?.store == store) {
      opened = await _launchManagement(_appStoreSubscriptions);
    }
    if (!mounted) return;
    setState(() {
      _openingManagement = false;
      _managementUnavailable =
          !opened && _active && widget.membership.plusBilling?.store == store;
    });
  }

  String _billingLabel(BuildContext context, PlusBillingDetails billing) {
    final l10n = context.l10n;
    final web = billing.store == PlusBillingStore.web;
    final details = web ? l10n.plusWebBillingDetails : l10n.plusBillingDetails;
    if (billing.state == PlusBillingState.billingIssue) {
      return web ? l10n.plusWebBillingIssue : l10n.plusBillingIssue;
    }
    final periodEnd = billing.periodEnd;
    if (periodEnd == null || !periodEnd.isAfter(DateTime.now())) {
      return details;
    }
    final date = DateFormat.yMMMd(
      Localizations.localeOf(context).toString(),
    ).format(periodEnd.toLocal());
    return switch (billing.state) {
      PlusBillingState.renews => l10n.plusRenewsOn(date),
      PlusBillingState.ends => l10n.plusAccessEndsOn(date),
      _ => details,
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
            final webBilling = billing?.store == PlusBillingStore.web;
            final canOpenManagement =
                billing != null &&
                (!webBilling || widget.membership.plusManagementUri != null);
            final status = widget.membership.isSignedInAs(widget.uid)
                ? widget.membership.status
                : MembershipStatus.verified;
            final statusLabel = active
                ? l10n.plusActive
                : switch (status) {
                    MembershipStatus.checking => l10n.membershipChecking,
                    MembershipStatus.unavailable => l10n.membershipUnavailable,
                    MembershipStatus.verified => l10n.plusInactive,
                  };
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
                            detail: statusLabel,
                            icon: Icon(
                              active
                                  ? Icons.check
                                  : status == MembershipStatus.verified
                                  ? Icons.block
                                  : Icons.info_outline,
                            ),
                            onPressed: null,
                            informational: true,
                          ),
                        ],
                      ),
                    ),
                    if (billing != null &&
                        (canOpenManagement ||
                            billing.state != PlusBillingState.unknown))
                      Text(_billingLabel(context, billing)),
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
                if (billing != null)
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
                          child: Text(
                            webBilling
                                ? l10n.plusWebPortalEmail
                                : l10n.plusManagementUnavailable,
                          ),
                        ),
                      if (webBilling &&
                          !canOpenManagement &&
                          !_managementUnavailable)
                        Text(l10n.plusWebPortalEmail),
                      if (canOpenManagement)
                        ActionTileGrid(
                          columnOptions: const [2],
                          tiles: [
                            TileAction(
                              id: 'plus-action-manage',
                              label:
                                  webBilling ||
                                      billing.state == PlusBillingState.ends
                                  ? l10n.plusManage
                                  : l10n.plusCancel,
                              detail: webBilling
                                  ? l10n.plusWebPortal
                                  : l10n.plusAppStore,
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
