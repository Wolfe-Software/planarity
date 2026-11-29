import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_icon_service.dart';
import 'app_theme.dart';

class AppThemeController extends ChangeNotifier with WidgetsBindingObserver {
  AppThemeController({AppIconService? iconService})
    : _icons = iconService ?? AppIconService();
  static const preferenceKey = 'selected_theme';
  final AppIconService _icons;
  SharedPreferences? _prefs;
  Future<void>? _initialization;
  Future<void> _saves = Future<void>.value();
  bool _disposed = false;
  bool ready = false;
  AppThemeDefinition selected = AppThemes.available.first;

  Future<void> initialize() => _initialization ??= _initialize();

  Future<void> _initialize() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      selected = AppThemes.byId(_prefs!.getString(preferenceKey));
    } catch (error) {
      debugPrint('Unable to load theme preference: $error');
    }
    if (_disposed) return;
    ready = true;
    WidgetsBinding.instance.addObserver(this);
    notifyListeners();
    unawaited(_icons.synchronize(selected.iconId));
  }

  Future<void> select(String id) async {
    await initialize();
    if (_disposed) return;
    selected = AppThemes.byId(id);
    final selection = selected;
    notifyListeners();
    _saves = _saves.then((_) async {
      try {
        final prefs = _prefs ??= await SharedPreferences.getInstance();
        if (!await prefs.setString(preferenceKey, selection.id)) {
          throw StateError('Unable to save theme preference');
        }
      } catch (error) {
        debugPrint('Unable to save theme preference: $error');
      }
    });
    unawaited(_icons.synchronize(selection.iconId));
    await _saves;
  }

  @override
  void didChangePlatformBrightness() {
    if (!_disposed && selected.mode == ThemeMode.system) notifyListeners();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && ready) {
      unawaited(_icons.synchronize(selected.iconId, force: true));
    }
  }

  @override
  void dispose() {
    _disposed = true;
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}

class AppThemeScope extends InheritedNotifier<AppThemeController> {
  const AppThemeScope({
    super.key,
    required AppThemeController controller,
    required super.child,
  }) : super(notifier: controller);
  static AppThemeController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppThemeScope>()?.notifier;
}

/// Standard dialogs capture Theme at opening time. Resolve it again on each
/// selection/system change so an already-open modal follows the whole app.
Future<T?> showThemedDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  final controller = AppThemeScope.maybeOf(context);
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (dialogContext) {
      if (controller == null) return builder(dialogContext);
      return ListenableBuilder(
        listenable: controller,
        builder: (context, _) => Theme(
          data: controller.selected.resolve(
            MediaQuery.platformBrightnessOf(context),
          ),
          child: Builder(builder: builder),
        ),
      );
    },
  );
}
