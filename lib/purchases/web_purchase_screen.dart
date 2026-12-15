import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';
import '../theme/content_screen.dart';
import 'membership.dart';
import 'web_hosted_paywall_screen.dart';

const _hostedPlus = bool.fromEnvironment(
  'REVENUECAT_WEB_HOSTED_PLUS',
  defaultValue: kDebugMode,
);
const _hostedThemes = bool.fromEnvironment(
  'REVENUECAT_WEB_HOSTED_THEMES',
  defaultValue: kDebugMode,
);

Future<void> openPurchase(
  BuildContext context,
  Membership membership,
  String uid,
  PaywallEntry entry,
) {
  if (!kIsWeb) {
    return membership.presentPaywall(
      uid,
      entry,
      Localizations.localeOf(context),
    );
  }
  final hosted = entry == PaywallEntry.plus ? _hostedPlus : _hostedThemes;
  return Navigator.of(context).push<void>(
    MaterialPageRoute(
      builder: (_) => hosted
          ? WebHostedPaywallScreen(
              membership: membership,
              uid: uid,
              entry: entry,
            )
          : WebPurchaseScreen(membership: membership, uid: uid, entry: entry),
    ),
  );
}

class WebPurchaseScreen extends StatefulWidget {
  const WebPurchaseScreen({
    super.key,
    required this.membership,
    required this.uid,
    required this.entry,
  });

  final Membership membership;
  final String uid;
  final PaywallEntry entry;

  @override
  State<WebPurchaseScreen> createState() => _WebPurchaseScreenState();
}

class _WebPurchaseScreenState extends State<WebPurchaseScreen> {
  List<WebPurchaseOption> _options = const [];
  bool _loading = true;
  bool _buying = false;
  bool _unavailable = false;

  Membership get _membership => widget.membership;
  bool get _signedIn => _membership.isSignedInAs(widget.uid);
  bool get _isPlus => widget.entry == PaywallEntry.plus;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _unavailable = false;
    });
    try {
      final options = await _membership.webPurchaseOptions(
        widget.uid,
        widget.entry,
      );
      if (!mounted || !_signedIn) return;
      if (options.isEmpty && ModalRoute.isCurrentOf(context) == true) {
        Navigator.maybePop(context);
      }
      setState(() => _options = options);
    } catch (_) {
      if (mounted) setState(() => _unavailable = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _buy(Package package) async {
    if (_buying || !_signedIn || _membership.presentingPaywall) return;
    setState(() {
      _buying = true;
      _unavailable = false;
    });
    try {
      final result = await _membership.purchaseWebPackage(
        widget.uid,
        widget.entry,
        package,
      );
      if (!mounted || !_signedIn) return;
      switch (result) {
        case WebPurchaseResult.completed:
          if (_isPlus && ModalRoute.isCurrentOf(context) == true) {
            Navigator.maybePop(context);
          } else {
            await _load();
          }
        case WebPurchaseResult.catalogChanged:
          await _load();
        case WebPurchaseResult.pending:
        case WebPurchaseResult.cancelled:
          break;
      }
    } catch (_) {
      if (mounted && _signedIn) setState(() => _unavailable = true);
    } finally {
      if (mounted) setState(() => _buying = false);
    }
  }

  String _label(BuildContext context, Package package) {
    final l10n = context.l10n;
    if (!_isPlus) return AppThemes.byId(package.identifier).label(l10n);
    return switch (package.packageType) {
      PackageType.monthly => l10n.purchaseMonthly,
      PackageType.annual => l10n.purchaseAnnual,
      PackageType.lifetime => l10n.purchaseLifetime,
      _ => package.storeProduct.title,
    };
  }

  Widget _option(
    BuildContext context,
    WebPurchaseOption option,
    bool disabled,
  ) {
    final typography = Theme.of(context).textTheme;
    final package = option.package;
    final price = package.storeProduct.priceString;
    final regularPrice = option.regularPrice;
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        alignment: AlignmentDirectional.centerStart,
        minimumSize: const Size.fromHeight(64),
        padding: const EdgeInsets.all(16),
        shape: const RoundedRectangleBorder(),
      ),
      onPressed: disabled ? null : () => _buy(package),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_label(context, package), style: typography.titleMedium),
          Wrap(
            spacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(price),
              if (regularPrice != null)
                Text(
                  regularPrice,
                  semanticsLabel: context.l10n.purchaseRegularPrice(
                    regularPrice,
                  ),
                  style: const TextStyle(
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ContentScreen(
      title: _isPlus ? l10n.plusTitle : l10n.shopThemes,
      maxWidth: 460,
      child: ListenableBuilder(
        listenable: _membership,
        builder: (context, _) {
          if (!_signedIn) return Text(l10n.purchaseUnavailable);
          final options = _options
              .where(
                (option) => _isPlus
                    ? !_membership.plusActive
                    : !_membership.ownsTheme(option.package.identifier),
              )
              .toList();
          final pending = options.any(
            (option) =>
                _membership.isWebPurchasePending(widget.entry, option.package),
          );
          return Column(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _isPlus
                    ? l10n.plusIncluded
                    : options.any(
                        (option) =>
                            option
                                .package
                                .presentedOfferingContext
                                .offeringIdentifier ==
                            'themes_plus',
                      )
                    ? l10n.purchaseWebMemberTheme
                    : l10n.purchaseWebTheme,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              if (_isPlus)
                Text(
                  [
                    l10n.plusAdFree,
                    for (final id in AppThemes.paidEntitlements.keys)
                      AppThemes.byId(id).label(l10n),
                  ].join(' · '),
                ),
              if (_loading || _buying) const LinearProgressIndicator(),
              for (final option in options)
                _option(
                  context,
                  option,
                  _loading ||
                      _buying ||
                      _membership.presentingPaywall ||
                      _membership.isWebPurchasePending(
                        widget.entry,
                        option.package,
                      ),
                ),
              if (pending || _unavailable) ...[
                Semantics(
                  liveRegion: true,
                  child: Text(
                    pending ? l10n.purchasePending : l10n.purchaseUnavailable,
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    onPressed: _loading || _buying ? null : _load,
                    child: Text(l10n.purchaseRetry),
                  ),
                ),
              ],
              if (_isPlus &&
                  options.any(
                    (option) =>
                        option.package.packageType != PackageType.lifetime,
                  ))
                Text(l10n.purchaseWebRecurring),
            ],
          );
        },
      ),
    );
  }
}
