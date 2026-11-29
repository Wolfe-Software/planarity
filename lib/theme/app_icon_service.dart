import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Native adapters check actual state, so resume repairs a stale launcher icon.
class AppIconService {
  AppIconService({Future<void> Function(String)? apply})
    : _apply = apply ?? _applyNative;
  static const channel = MethodChannel('dev.wxlfe.planarity/app_icon');
  final Future<void> Function(String) _apply;
  Future<void> _tail = Future<void>.value();
  String? _applied;

  static Future<void> _applyNative(String id) async {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.iOS &&
            defaultTargetPlatform != TargetPlatform.android)) {
      return;
    }
    await channel.invokeMethod<void>('setIcon', {'id': id});
  }

  Future<bool> synchronize(String id, {bool force = false}) {
    final operation = _tail.then((_) async {
      if (!force && id == _applied) return true;
      try {
        await _apply(id);
        _applied = id;
        return true;
      } catch (error) {
        debugPrint('Unable to update launcher icon: $error');
        return false;
      }
    });
    _tail = operation.then((_) {});
    return operation;
  }
}
