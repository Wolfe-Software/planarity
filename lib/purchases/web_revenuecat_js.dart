import 'dart:convert';
import 'dart:js_interop';

@JS('loadPlanarityRevenueCat')
external JSPromise<JSAny?> _load();

@JS('planarityRevenueCat')
external _Bridge? get _global;

extension type _Bridge(JSObject _) implements JSObject {
  external void configure(JSString apiKey, JSString uid);
  external void close();
  external void dismiss(JSNumber id);
  external void invalidate(JSNumber id);
  external JSPromise<JSString> customerInfo();
  external JSPromise<JSString> offerings();
  external JSPromise<JSString> purchase(JSAny selection);
  external JSPromise<JSString> present(JSAny request);
}

int _session = 0;

Future<void> configure(String apiKey, String uid) async {
  final session = _session;
  if (_global == null) {
    try {
      await _load().toDart;
    } catch (_) {
      throw StateError('RevenueCat web module did not load');
    }
  }
  if (_session != session) throw StateError('RevenueCat web account changed');
  _bridge.configure(apiKey.toJS, uid.toJS);
}

_Bridge get _bridge =>
    _global ?? (throw StateError('RevenueCat web module is unavailable'));

void close() {
  _session++;
  _global?.close();
}

void dismiss(int id) => _global?.dismiss(id.toJS);

void invalidate(int id) => _global?.invalidate(id.toJS);

Future<Map<String, dynamic>> _decode(JSPromise<JSString> result) async =>
    jsonDecode((await result.toDart).toDart) as Map<String, dynamic>;

Future<Map<String, dynamic>> customerInfo() => _decode(_bridge.customerInfo());

Future<Map<String, dynamic>> offerings() => _decode(_bridge.offerings());

Future<Map<String, dynamic>> purchase(Map<String, Object> selection) =>
    _decode(_bridge.purchase(selection.jsify()!));

Future<Map<String, dynamic>> present(Map<String, Object> request) =>
    _decode(_bridge.present(request.jsify()!));
