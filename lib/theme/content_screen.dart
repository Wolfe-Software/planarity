import 'package:flutter/material.dart';

import 'app_theme_tokens.dart';

class ContentScreen extends StatelessWidget {
  const ContentScreen({
    super.key,
    required this.maxWidth,
    required this.child,
    this.scrollable = true,
    this.title,
  });

  final double maxWidth;
  final Widget child;
  final bool scrollable;
  final String? title;

  @override
  Widget build(BuildContext context) {
    const padding = EdgeInsets.all(18);
    final canGoBack = ModalRoute.canPopOf(context) ?? false;
    final title = this.title;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: AppThemeSurface(
        child: SafeArea(
          child: Column(
            children: [
              if (title != null)
                Row(
                  children: [
                    SizedBox(
                      width: 48,
                      height: 48,
                      child: canGoBack ? const BackButton() : null,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Semantics(
                          header: true,
                          child: Text(
                            title,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                )
              else if (canGoBack)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: const BackButton(),
                ),
              Expanded(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: SizedBox(
                    width: maxWidth,
                    child: scrollable
                        ? SingleChildScrollView(padding: padding, child: child)
                        : Padding(padding: padding, child: child),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
