Future<void> configure(String apiKey, String uid) =>
    throw UnsupportedError('Web only');

void close() {}

void dismiss(int id) {}

void invalidate(int id) {}

Future<Map<String, dynamic>> customerInfo() =>
    throw UnsupportedError('Web only');

Future<Map<String, dynamic>> offerings() => throw UnsupportedError('Web only');

Future<Map<String, dynamic>> purchase(Map<String, Object> selection) =>
    throw UnsupportedError('Web only');

Future<Map<String, dynamic>> present(Map<String, Object> request) =>
    throw UnsupportedError('Web only');
