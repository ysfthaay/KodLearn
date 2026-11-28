import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

import 'browser_c.dart';

/// The browser compiler in a Web Worker (web/wcc/wcc-worker.js). A run that
/// takes longer than [limit] is stopped by ending the worker; the next run
/// starts a fresh one.
class _WorkerC implements BrowserC {
  static const limit = Duration(seconds: 10);

  web.Worker? _worker;
  StreamController<Map<String, Object?>>? _events;
  Timer? _timer;

  web.Worker _ensure() => _worker ??= () {
        final w = web.Worker('wcc/wcc-worker.js'.toJS, web.WorkerOptions(type: 'module'));
        w.onmessage = (web.MessageEvent e) {
          final data = e.data.dartify();
          if (data is Map) _deliver(Map<String, Object?>.from(data));
        }.toJS;
        w.onerror = (web.Event _) {
          _deliver({'type': 'fallback', 'reason': 'worker error'});
        }.toJS;
        return w;
      }();

  void _deliver(Map<String, Object?> m) {
    final events = _events;
    if (events == null || events.isClosed) return;
    final type = m['type'];
    if (type == 'waiting') _timer?.cancel(); // the learner's turn: no clock
    events.add(m);
    if (type == 'done' || type == 'fallback') {
      _timer?.cancel();
      events.close();
    }
  }

  void _arm() {
    _timer?.cancel();
    _timer = Timer(limit, () {
      _end();
      final events = _events;
      if (events != null && !events.isClosed) {
        events.add({'type': 'timeout'});
        events.close();
      }
    });
  }

  void _end() {
    _timer?.cancel();
    _worker?.terminate();
    _worker = null;
  }

  @override
  Stream<Map<String, Object?>> start(String code) {
    _events?.close();
    final events = StreamController<Map<String, Object?>>();
    _events = events;
    _arm();
    _ensure().postMessage({'type': 'start', 'code': code}.jsify());
    return events.stream;
  }

  @override
  void input(String line) {
    _arm();
    _worker?.postMessage({'type': 'input', 'line': line}.jsify());
  }

  @override
  void stop() {
    _end();
    _events?.close();
  }

  @override
  void dispose() {
    _end();
    _events?.close();
  }
}

/// Only where module workers and WebAssembly exist.
BrowserC? createBrowserC() {
  final g = globalContext;
  if (!g.has('Worker') || !g.has('WebAssembly')) return null;
  return _WorkerC();
}
