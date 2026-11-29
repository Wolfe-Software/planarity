import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'app_theme.dart';
import 'app_theme_controller.dart';
import 'app_theme_tokens.dart';

class ThemesDialog extends StatelessWidget {
  const ThemesDialog({super.key, required this.controller});
  final AppThemeController controller;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: controller,
    builder: (context, _) {
      final l10n = context.l10n;
      final theme = Theme.of(context);
      final brightness = MediaQuery.platformBrightnessOf(context);
      return AppThemeDialog(
        backgroundColor: theme.colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide(
            color: theme.colorScheme.onSurface.withValues(alpha: .35),
          ),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.themes,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.currentTheme(controller.selected.label(l10n)),
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 18),
                for (final definition in AppThemes.available) ...[
                  Semantics(
                    key: ValueKey('theme-${definition.id}-semantics'),
                    selected: controller.selected.id == definition.id,
                    child: OutlinedButton(
                      key: ValueKey('theme-${definition.id}'),
                      onPressed: () => controller.select(definition.id),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.all(12),
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            definition.preview(brightness),
                            width: 44,
                            height: 44,
                            excludeFromSemantics: true,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              definition.label(l10n),
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          if (controller.selected.id == definition.id)
                            Icon(
                              Icons.check,
                              semanticLabel: l10n.selectedTheme,
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(l10n.back),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
