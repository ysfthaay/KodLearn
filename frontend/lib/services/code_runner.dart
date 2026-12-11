import 'dart:async';
import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../data/content_translation.dart';
import '../data/error_help.dart';
import 'api.dart';
import 'browser_c.dart';
import '../l10n/app_localizations.dart';

/// What happens during a run, in order: maybe [RunWarning] and [RunHelp]
/// (from compiling), [RunStarted], any number of [RunOutput]/[RunError]
/// chunks, then exactly one [RunDone].
sealed class RunEvent {
  const RunEvent();
}

class RunStarted extends RunEvent {
  const RunStarted();
}

class RunOutput extends RunEvent {
  final String text;
  const RunOutput(this.text);
}

/// Compiler messages, runtime errors and server notices.
class RunError extends RunEvent {
  final String text;
  const RunError(this.text);
}

/// Compiler warnings for a program that still compiled and runs.
class RunWarning extends RunEvent {
  final String text;
  const RunWarning(this.text);
}

/// What the compile errors or warnings probably mean, with the lesson card
/// that helps (docs/next-steps-plan.md, Phase 1).
class RunHelp extends RunEvent {
  final List<ErrorHelp> items;
  const RunHelp(this.items);
}

class RunDone extends RunEvent {
  final int? exitCode;
  const RunDone(this.exitCode);
}

/// Runs C code without grading or recording it: lesson examples
/// (docs/lessons-plan.md, Phase 1). One run at a time; starting a new one
/// stops the old one.
abstract class CodeRunner {
  Stream<RunEvent> run(String code);
  void sendInput(String line);
  void stop();
  void dispose();
}

/// The backend's interactive WebSocket runner (same protocol as the editor).
class WebSocketCodeRunner implements CodeRunner {
  WebSocketChannel? _channel;
  StreamController<RunEvent>? _events;

  @override
  Stream<RunEvent> run(String code) {
    _close();
    final events = StreamController<RunEvent>();
    _events = events;
    () async {
      try {
        final channel = WebSocketChannel.connect(kRunSocketUri);
        _channel = channel;
        channel.stream.listen(
          (message) {
            final data = jsonDecode(message as String) as Map<String, dynamic>;
            switch (data['type']) {
              case 'started':
                events.add(const RunStarted());
              case 'output':
                events.add(RunOutput('${data['data']}'));
              case 'error':
                events.add(RunError('${data['data']}'));
              case 'warning':
                events.add(RunWarning('${data['data']}'));
              case 'help':
                final items = ErrorHelp.listFromJson(data['items']);
                if (items.isNotEmpty) events.add(RunHelp(items));
              case 'done':
                events.add(RunDone((data['exitCode'] as num?)?.toInt()));
                _close();
            }
          },
          onError: (Object e) {
            events.add(RunError('$e'));
            events.add(const RunDone(null));
            _close();
          },
          onDone: () {
            if (!events.isClosed) {
              events.add(const RunDone(null));
              _close();
            }
          },
        );
        final token = await FirebaseAuth.instance.currentUser?.getIdToken();
        channel.sink.add(jsonEncode({'type': 'run', 'code': code, 'token': token, 'lang': contentLanguage}));
      } catch (e) {
        if (!events.isClosed) {
          events.add(RunError('$e'));
          events.add(const RunDone(null));
          _close();
        }
      }
    }();
    return events.stream;
  }

  @override
  void sendInput(String line) {
    _channel?.sink.add(jsonEncode({'type': 'input', 'data': line.endsWith('\n') ? line : '$line\n'}));
  }

  @override
  void stop() => _channel?.sink.add(jsonEncode({'type': 'kill'}));

  void _close() {
    _channel?.sink.close();
    _channel = null;
    final events = _events;
    _events = null;
    if (events != null && !events.isClosed) events.close();
  }

  @override
  void dispose() => _close();
}

/// Lets tests (and later, other hosts) swap the runner lesson blocks use.
class CodeRunnerScope extends InheritedWidget {
  final CodeRunner Function() create;
  const CodeRunnerScope({super.key, required this.create, required super.child});

  /// The scope's runner, or by default the browser compiler with the server
  /// as fallback (docs/next-steps-plan.md, Phase 5).
  static CodeRunner createFor(BuildContext context) {
    final scoped = context.getInheritedWidgetOfExactType<CodeRunnerScope>()?.create();
    if (scoped != null) return scoped;
    final l = Localizations.of<AppLocalizations>(context, AppLocalizations);
    return HybridCodeRunner(
      browser: createBrowserC(),
      server: WebSocketCodeRunner.new,
      messages: (timeout: l?.runTimeout ?? 'Time limit reached (10s)', outputTooLong: l?.runOutputTooLong ?? 'Output too long (1 MB limit)'),
    );
  }

  @override
  bool updateShouldNotify(CodeRunnerScope oldWidget) => false;
}
