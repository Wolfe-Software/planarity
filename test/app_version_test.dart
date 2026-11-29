import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:planarity/app_version.dart';

void main() {
  test(
    'new documents use runtime version and metadata lookup retries',
    () async {
      var attempts = 0;
      final recorder = AppVersionRecorder(
        readVersion: () async {
          if (++attempts == 1) throw StateError('not available yet');
          return '1.4.0';
        },
      );
      expect(await recorder.metadata(), isEmpty);
      final newDocument = {
        'score': 0,
        'app_version': 'old guest value',
        ...await recorder.metadata(),
      };
      expect(newDocument['app_version'], '1.4.0');
      await recorder.metadata();
      expect(attempts, 2);
    },
  );
  test('version recording retries errors and records older versions', () async {
    var version = '1.4.0';
    var fail = true;
    final document = <String, Object>{'score': 42, 'app_version': '2.0.0'};
    final recorder = AppVersionRecorder(readVersion: () async => version);
    Future<void> write(String uid, Map<String, Object> fields) async {
      if (fail) throw StateError('offline');
      document.addAll(fields);
    }

    expect(
      await recorder.record(
        userId: 'ada',
        isCurrentUser: () => true,
        write: write,
      ),
      isFalse,
    );
    fail = false;
    expect(
      await recorder.record(
        userId: 'ada',
        isCurrentUser: () => true,
        write: write,
      ),
      isTrue,
    );
    expect(document, {'score': 42, 'app_version': '1.4.0'});
    version = '1.3.0';
    final olderClient = AppVersionRecorder(readVersion: () async => version);
    await olderClient.record(
      userId: 'ada',
      isCurrentUser: () => true,
      write: write,
    );
    expect(document['app_version'], '1.3.0');
  });

  test(
    'account switch while version loads never writes the stale account',
    () async {
      final version = Completer<String>();
      final recorder = AppVersionRecorder(readVersion: () => version.future);
      var current = 'ada';
      final writes = <String>[];
      final recording = recorder.record(
        userId: 'ada',
        isCurrentUser: () => current == 'ada',
        write: (uid, fields) async => writes.add(uid),
      );
      current = 'grace';
      version.complete('1.4.0');
      expect(await recording, isFalse);
      expect(writes, isEmpty);
      await recorder.record(
        userId: 'grace',
        isCurrentUser: () => current == 'grace',
        write: (uid, fields) async => writes.add(uid),
      );
      expect(writes, ['grace']);
    },
  );
}
