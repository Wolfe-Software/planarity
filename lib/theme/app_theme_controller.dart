import 'dart:async';

import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_icon_service.dart';
import 'app_theme.dart';

class AppThemeController extends ChangeNotifier with WidgetsBindingObserver {
  AppThemeController({AppIconService? iconService, DateTime Function()? now})
    : _icons = iconService ?? AppIconService(),
      _now = now ?? DateTime.now;
  static const preferenceKey = 'selected_theme';
  static const _devAllThemes = bool.fromEnvironment('PLANARITY_DEV_ALL_THEMES');
  final AppIconService _icons;
  final DateTime Function() _now;
  SharedPreferences? _prefs;
  Future<void>? _initialization;
  Future<void> _saves = Future<void>.value();
  Timer? _midnightTimer;
  String? _explicitId;
  bool _inDecember = false;
  bool _disposed = false;
  Set<String> _paidThemeAccess = const {};
  bool ready = false;
  AppThemeDefinition selected = AppThemes.available.first;

  Iterable<AppThemeDefinition> get availableThemes => AppThemes.available.where(
    (theme) => _isAvailable(theme.id, inDecember: _inDecember),
  );

  Future<void> initialize() => _initialization ??= _initialize();

  bool _isAvailable(String id, {required bool inDecember}) =>
      _devAllThemes || inDecember || id != AppThemes.christmasTreeId;

  bool canUse(String id) =>
      _devAllThemes ||
      !AppThemes.paidEntitlements.containsKey(id) ||
      _paidThemeAccess.contains(id);

  void setPaidThemeAccess(Set<String> allowed) {
    if (setEquals(_paidThemeAccess, allowed)) return;
    _paidThemeAccess = Set.unmodifiable(allowed);
    if (ready) _refresh(_now().toLocal(), accessChanged: true);
  }

  Future<void> _initialize() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      final savedId = _prefs!.getString(preferenceKey);
      final saved = AppThemes.byId(savedId);
      if (saved.id == savedId) _explicitId = savedId;
    } catch (error) {
      debugPrint('Unable to load theme preference: $error');
    }
    if (_disposed) return;
    ready = true;
    WidgetsBinding.instance.addObserver(this);
    _refresh(_now().toLocal(), initial: true);
  }

  Future<void> select(String id) async {
    await initialize();
    if (_disposed) return;
    final today = _now().toLocal();
    final selection = AppThemes.byId(id);
    if (!canUse(selection.id)) return;
    if (!_isAvailable(
      selection.id,
      inDecember: today.month == DateTime.december,
    )) {
      _refresh(today);
      return;
    }
    _explicitId = selection.id;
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
    _refresh(today);
    await _saves;
  }

  void _refresh(
    DateTime today, {
    bool initial = false,
    bool forceIcon = false,
    bool accessChanged = false,
  }) {
    final december = today.month == DateTime.december;
    final availabilityChanged = december != _inDecember;
    _inDecember = december;
    var activeId = _explicitId;
    if (activeId != null && !_isAvailable(activeId, inDecember: december)) {
      activeId = null;
    }
    if (activeId == null && december && today.day == 25) {
      activeId = AppThemes.christmasTreeId;
    }
    final next = AppThemes.byId(
      activeId != null && canUse(activeId) ? activeId : null,
    );
    final themeChanged = next != selected;
    selected = next;

    // Construct the next calendar midnight rather than adding 24 hours.
    final midnight = DateTime(today.year, today.month, today.day + 1);
    _midnightTimer?.cancel();
    _midnightTimer = Timer(midnight.difference(today), () {
      _refresh(_now().toLocal());
    });
    if (initial || themeChanged || forceIcon) {
      unawaited(_icons.synchronize(next.iconId, force: forceIcon));
    }
    if (initial || themeChanged || availabilityChanged || accessChanged) {
      notifyListeners();
    }
  }

  @override
  void didChangePlatformBrightness() {
    if (!_disposed && selected.mode == ThemeMode.system) notifyListeners();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_disposed && state == AppLifecycleState.resumed && ready) {
      _refresh(_now().toLocal(), forceIcon: true);
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _midnightTimer?.cancel();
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
