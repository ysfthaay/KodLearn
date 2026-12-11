// C in the browser (docs/next-steps-plan.md, Phase 5): the runner that tries
// the browser compiler first and hands over to the server.
import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/services/browser_c.dart';
import 'package:frontend/services/code_runner.dart';

class FakeBrowser implements BrowserC {
  StreamController<Map<String, Object?>>? ctrl;
  final inputs = <String>[];
  var stopped = 0;

  @override
  Stream<Map<String, Object?>> start(String code) {
    ctrl = StreamController<Map<String, Object?>>();
    return ctrl!.stream;
  }

  void send(Map<String, Object?> m) => ctrl!.add(m);

  @override
  void input(String line) => inputs.add(line);
  @override
  void stop() => stopped++;
  @override
  void dispose() {}
}

class FakeServer implements CodeRunner {
  final runs = <String>[];
  final inputs = <String>[];
  @override
  Stream<RunEvent> run(String code) {
    runs.add(code);
    return Stream.fromIterable(const [RunError('main.c:1:1: error: gcc says'), RunDone(1)]);
  }

  @override
  void sendInput(String line) => inputs.add(line);
  @override
  void stop() {}
  @override
  void dispose() {}
}

const _messages = (timeout: 'too slow', outputTooLong: 'too much');

String show(RunEvent e) => switch (e) {
      RunStarted() => 'started',
      RunOutput(:final text) => 'out:$text',
      RunError(:final text) => 'err:$text',
      RunDone(:final exitCode) => 'done:$exitCode',
      RunWarning() => 'warning',
      RunHelp() => 'help',
    };

void main() {
  test('runs in the browser, with input going to the browser', () async {
    final browser = FakeBrowser();
    final server = FakeServer();
    final runner = HybridCodeRunner(browser: browser, server: () => server, messages: _messages);
    final seen = <String>[];
    final done = Completer<void>();
    runner.run('code').listen((e) => seen.add(show(e)), onDone: done.complete);
    browser
      ..send({'type': 'started'})
      ..send({'type': 'output', 'data': 'Sayi: '})
      ..send({'type': 'waiting'});
    await Future<void>.delayed(Duration.zero);
    runner.sendInput('21');
    expect(browser.inputs, ['21']);
    browser
      ..send({'type': 'output', 'data': '42\n'})
      ..send({'type': 'done', 'exitCode': 0, 'error': null});
    await done.future;
    expect(seen, ['started', 'out:Sayi: ', 'out:42\n', 'done:0']);
    expect(server.runs, isEmpty);
  });

  test('a fallback (compile error, sizeof…) runs the same code on the server', () async {
    final browser = FakeBrowser();
    final server = FakeServer();
    final runner = HybridCodeRunner(browser: browser, server: () => server, messages: _messages);
    final seen = <String>[];
    final done = Completer<void>();
    runner.run('broken code').listen((e) => seen.add(show(e)), onDone: done.complete);
    browser.send({'type': 'fallback', 'reason': 'compile'});
    await done.future;
    expect(server.runs, ['broken code']);
    expect(seen, ['err:main.c:1:1: error: gcc says', 'done:1']);
    expect(runner.onServer, isTrue);
    runner.sendInput('x');
    expect(server.inputs, ['x'], reason: 'input follows the run to the server');
  });

  test('without a browser compiler everything goes to the server', () async {
    final server = FakeServer();
    final runner = HybridCodeRunner(browser: null, server: () => server, messages: _messages);
    final seen = await runner.run('code').map(show).toList();
    expect(seen, ['err:main.c:1:1: error: gcc says', 'done:1']);
  });

  test('time limit and endless output show the app\'s own messages', () async {
    final browser = FakeBrowser();
    final runner = HybridCodeRunner(browser: browser, server: FakeServer.new, messages: _messages);
    final slow = runner.run('a').map(show).toList();
    browser.send({'type': 'timeout'});
    expect(await slow, ['err:too slow', 'done:null']);
    final loud = runner.run('b').map(show).toList();
    browser.send({'type': 'done', 'exitCode': 0, 'error': 'outputTooLong'});
    expect(await loud, ['err:too much', 'done:0']);
  });

  test('stop ends the browser run', () async {
    final browser = FakeBrowser();
    final runner = HybridCodeRunner(browser: browser, server: FakeServer.new, messages: _messages);
    final seen = runner.run('a').map(show).toList();
    browser.send({'type': 'started'});
    await Future<void>.delayed(Duration.zero);
    runner.stop();
    expect(await seen, ['started', 'done:null']);
    expect(browser.stopped, 1);
  });
}
