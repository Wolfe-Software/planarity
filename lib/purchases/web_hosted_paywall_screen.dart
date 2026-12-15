import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../theme/content_screen.dart';
import 'membership.dart';

class WebHostedPaywallScreen extends StatefulWidget {
  const WebHostedPaywallScreen({
    super.key,
    required this.membership,
    required this.uid,
    required this.entry,
  });

  final Membership membership;
  final String uid;
  final PaywallEntry entry;

  @override
  State<WebHostedPaywallScreen> createState() => _WebHostedPaywallScreenState();
}

class _WebHostedPaywallScreenState extends State<WebHostedPaywallScreen> {
  static int _nextId = 0;
  int _id = _nextId++;
  bool? _pending;
  bool _leaving = false;

  @override
  void initState() {
    super.initState();
    widget.membership.addListener(_checkAccount);
    _schedulePresentation();
  }

  void _checkAccount() {
    if (widget.membership.isSignedInAs(widget.uid)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && ModalRoute.isCurrentOf(context) == true) {
        Navigator.of(context).pop();
      }
    });
  }

  void _schedulePresentation() {
    final id = _id;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_leaving && id == _id) _present(id);
    });
  }

  String _title(BuildContext context) => widget.entry == PaywallEntry.plus
      ? context.l10n.plusTitle
      : context.l10n.shopThemes;

  Future<void> _present(int id) async {
    try {
      final result = await widget.membership.presentWebPaywall(
        uid: widget.uid,
        entry: widget.entry,
        locale: Localizations.localeOf(context),
        id: id,
        title: _title(context),
        closeLabel: MaterialLocalizations.of(context).closeButtonLabel,
        direction: Directionality.of(context),
        isOpen: () => mounted && !_leaving && id == _id,
      );
      if (!mounted || _leaving || id != _id) return;
      switch (result) {
        case WebPaywallResult.purchased:
        case WebPaywallResult.dismissed:
          if (ModalRoute.isCurrentOf(context) == true) {
            Navigator.of(context).pop();
          }
        case WebPaywallResult.pending:
          setState(() => _pending = true);
        case WebPaywallResult.eligibilityChanged:
          _retry();
      }
    } catch (error) {
      debugPrint(
        'Unable to open RevenueCat web paywall (${error.runtimeType})',
      );
      if (!mounted || _leaving || id != _id) return;
      if (!widget.membership.isSignedInAs(widget.uid)) {
        if (ModalRoute.isCurrentOf(context) == true) {
          Navigator.of(context).pop();
        }
        return;
      }
      setState(() => _pending = false);
    }
  }

  void _retry() {
    widget.membership.dismissWebPaywall(_id);
    setState(() {
      _pending = null;
      _id = _nextId++;
    });
    _schedulePresentation();
  }

  @override
  void dispose() {
    widget.membership.removeListener(_checkAccount);
    widget.membership.dismissWebPaywall(_id);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope<void>(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) {
          _leaving = true;
          widget.membership.dismissWebPaywall(_id);
        }
      },
      child: ContentScreen(
        title: _title(context),
        maxWidth: 1024,
        scrollable: false,
        child: _pending == null
            ? Align(
                alignment: Alignment.topCenter,
                child: LinearProgressIndicator(
                  semanticsLabel: l10n.membershipChecking,
                ),
              )
            : ListView(
                children: [
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      _pending!
                          ? l10n.purchasePending
                          : l10n.purchaseUnavailable,
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton(
                      onPressed: _retry,
                      child: Text(l10n.purchaseRetry),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
