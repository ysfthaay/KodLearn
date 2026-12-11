// C in the browser (docs/next-steps-plan.md, Phase 5): lesson and practice
// code compiles and runs on the learner's own device, with xcc in a Web
// Worker (web/wcc/). The server is the fallback: for compile errors (so gcc's
// messages and KodLearn's error help still show), for code xcc handles
// differently (sizeof, long, goto), and when there's no browser compiler.
// Points are never given for these runs: grading always runs on the server.

import 'dart:async';

import 'browser_c_stub.dart' if (dart.library.js_interop) 'browser_c_web.dart' as impl;
import 'code_runner.dart';

/// The browser compiler's events, as plain maps from the worker:
/// started · output {data} · waiting · done {exitCode, error?} ·
/// fallback {reason} · timeout.
abstract class BrowserC {
  Stream<Map<String, Object?>> start(String code);
  void input(String line);
  void stop();
  void dispose();
}

/// The browser compiler, or null where there is none (tests, old browsers).
BrowserC? createBrowserC() => impl.createBrowserC();

/// Texts for the browser's own run problems, in the app's language.
typedef RunMessages = ({String timeout, String outputTooLong});

/// Runs in the browser when it can, on the server otherwise.
class HybridCodeRunner implements CodeRunner {
  final BrowserC? browser;
  final CodeRunner Function() server;
  final RunMessages messages;
  HybridCodeRunner({required this.browser, required this.server, required this.messages});

  StreamController<RunEvent>? _events;
  StreamSubscription<Object?>? _sub;
  CodeRunner? _serverRunner;

  /// Where the current run happens, for tests and debugging.
  bool get onServer => _serverRunner != null;

  @override
  Stream<RunEvent> run(String code) {
    _cleanup();
    final events = StreamController<RunEvent>();
    _events = events;
    final b = browser;
    if (b == null) {
      _toServer(code, events);
      return events.stream;
    }
    _sub = b.start(code).listen((m) {
      switch (m['type']) {
        case 'started':
          events.add(const RunStarted());
        case 'output':
          events.add(RunOutput('${m['data']}'));
        case 'waiting':
          break; // the terminal's input box is already open
        case 'done':
          final error = m['error'];
          if (error == 'outputTooLong') {
            events.add(RunError(messages.outputTooLong));
          } else if (error is String && error.isNotEmpty) {
            events.add(RunError(error));
          }
          events.add(RunDone((m['exitCode'] as num?)?.toInt()));
          _finish(events);
        case 'timeout':
          events.add(RunError(messages.timeout));
          events.add(const RunDone(null));
          _finish(events);
        case 'fallback':
          _sub?.cancel();
          _sub = null;
          _toServer(code, events);
      }
    });
    return events.stream;
  }

  void _toServer(String code, StreamController<RunEvent> events) {
    final runner = server();
    _serverRunner = runner;
    _sub = runner.run(code).listen(
      (e) {
        if (!events.isClosed) events.add(e);
        if (e is RunDone) _finish(events);
      },
      onDone: () => _finish(events),
    );
  }

  void _finish(StreamController<RunEvent> events) {
    if (!events.isClosed) events.close();
  }

  @override
  void sendInput(String line) {
    final s = _serverRunner;
    if (s != null) {
      s.sendInput(line);
    } else {
      browser?.input(line);
    }
  }

  @override
  void stop() {
    final s = _serverRunner;
    if (s != null) {
      s.stop();
    } else {
      browser?.stop();
      final events = _events;
      if (events != null && !events.isClosed) {
        events.add(const RunDone(null));
        events.close();
      }
    }
  }

  void _cleanup() {
    _sub?.cancel();
    _sub = null;
    _serverRunner?.dispose();
    _serverRunner = null;
    final events = _events;
    if (events != null && !events.isClosed) events.close();
    _events = null;
  }

  @override
  void dispose() {
    _cleanup();
    browser?.dispose();
  }
}
