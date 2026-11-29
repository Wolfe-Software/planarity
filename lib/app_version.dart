import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Best-effort metadata, kept independent from profile and gameplay writes.
class AppVersionRecorder {
  AppVersionRecorder({Future<String> Function()? readVersion})
    : _readVersion = readVersion ?? _runtimeVersion;

  final Future<String> Function() _readVersion;
  Future<String>? _version;

  static Future<String> _runtimeVersion() async =>
      (await PackageInfo.fromPlatform()).version;

  Future<Map<String, Object>> metadata() async {
    try {
      final version = await (_version ??= _readVersion());
      if (version.trim().isEmpty || version.length > 64) {
        throw StateError('Invalid runtime app version');
      }
      return {'app_version': version};
    } catch (error) {
      _version = null;
      debugPrint('Unable to read app version: $error');
      return {};
    }
  }

  Future<bool> record({
    required String userId,
    required bool Function() isCurrentUser,
    required Future<void> Function(String uid, Map<String, Object> fields)
    write,
  }) async {
    final fields = await metadata();
    if (fields.isEmpty || !isCurrentUser()) return false;
    try {
      await write(userId, fields);
      return true;
    } catch (error) {
      debugPrint('Unable to record last-seen app version: $error');
      return false;
    }
  }
}
