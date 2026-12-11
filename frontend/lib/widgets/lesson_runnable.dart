import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/error_help.dart';
import '../l10n/languages.dart';
import '../logic/output_diff.dart';
import '../services/code_runner.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import 'c_syntax.dart';
import 'error_help_panel.dart';

/// Edits made to lesson code, kept while the lesson is open so leaving a
/// card and coming back doesn't lose them. Keyed by "card:block".
typedef LessonEdits = Map<String, String>;

/// A "change one thing" goal (docs/lessons-plan.md, Phase 1): what to do,
/// and the output that shows it's done.
class LessonGoal {
  final String goal;
  final String expectedOutput;
  const LessonGoal({required this.goal, required this.expectedOutput});
}

enum _Status { idle, running, done, compileError, unavailable }

/// Editable C code with its own Run button and a small terminal. Runs on the
/// backend's runner without grading or recording anything. With a [goal],
/// the output is compared with the expected output, gently and line by
/// line, like the editor's comparison.
class LessonRunnable extends StatefulWidget {
  final String code;
  final String editKey;
  final LessonEdits edits;
  final LessonGoal? goal;

  /// Called after a run finishes: the learner tried it (lesson completion).
  final VoidCallback? onTried;

  /// For a challenge: whether each finished run printed the expected output.
  final ValueChanged<bool>? onChallengeRun;

  /// The compiler help of a run (Phase 1), for the mistakes notebook.
  final ValueChanged<List<ErrorHelp>>? onHelp;

  const LessonRunnable({
    super.key,
    required this.code,
    required this.editKey,
    required this.edits,
    this.goal,
    this.onTried,
    this.onChallengeRun,
    this.onHelp,
  });

  @override
  State<LessonRunnable> createState() => _LessonRunnableState();
}

class _LessonRunnableState extends State<LessonRunnable> {
  late final CSyntaxController _code = CSyntaxController(text: widget.edits[widget.editKey] ?? widget.code);
  final _codeFocus = FocusNode();
  final _input = TextEditingController();
  final _inputFocus = FocusNode();
  CodeRunner? _runner;
  StreamSubscription<RunEvent>? _sub;

  _Status _status = _Status.idle;
  String _output = '';
  String _errors = '';
  String? _warnings;
  List<ErrorHelp> _help = const [];
  bool _sawOutput = false;

  bool get _edited => _code.text != widget.code;

  static String get _modifier =>
      defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.iOS ? '⌘' : 'Ctrl';

  @override
  void initState() {
    super.initState();
    _code.addListener(() {
      widget.edits[widget.editKey] = _code.text;
      setState(() {}); // the "edited" mark and the reset button
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    _runner?.dispose();
    _code.dispose();
    _codeFocus.dispose();
    _input.dispose();
    _inputFocus.dispose();
    super.dispose();
  }

  void _run() {
    if (_status == _Status.running) return;
    _sub?.cancel();
    _runner ??= CodeRunnerScope.createFor(context);
    setState(() {
      _status = _Status.running;
      _output = '';
      _errors = '';
      _warnings = null;
      _help = const [];
      _sawOutput = false;
    });
    _sub = _runner!.run(_code.text).listen((event) {
      if (!mounted) return;
      setState(() {
        switch (event) {
          case RunStarted():
            _sawOutput = true;
          case RunOutput(:final text):
            _output += text;
          case RunError(:final text):
            _errors += text;
          case RunWarning(:final text):
            _warnings = text;
          case RunHelp(:final items):
            _help = items;
          case RunDone():
            // No "started" means it never ran: a compile error, or no server.
            _status = _sawOutput ? _Status.done : (_errors.isEmpty ? _Status.unavailable : _Status.compileError);
        }
      });
      if (event is RunHelp) widget.onHelp?.call(event.items);
      if (event is RunDone) {
        widget.onTried?.call();
        final goal = widget.goal;
        if (goal != null && _status != _Status.unavailable) {
          widget.onChallengeRun?.call(
            _status == _Status.done && !OutputDiff.compare(goal.expectedOutput, _output).hasDifferences,
          );
        }
      }
    });
  }

  void _sendInput() {
    final line = _input.text;
    _runner?.sendInput(line);
    setState(() => _output += '$line\n');
    _input.clear();
    _inputFocus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final goal = widget.goal;
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (goal != null) _goal(context, goal),
          _codeField(context),
          _toolbar(context),
          if (_status != _Status.idle) _terminal(context),
          if (goal != null && _status != _Status.idle && _status != _Status.running) _verdict(context, goal),
        ],
      ),
    );
  }

  Widget _goal(BuildContext context, LessonGoal goal) {
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      decoration: BoxDecoration(
        color: kod.accent.withValues(alpha: 0.16),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(Icons.flag_rounded, size: 16, color: kod.accentLight),
            const SizedBox(width: 6),
            Text(l.lessonChallengeTitle,
                style: TextStyle(color: kod.accentLight, fontWeight: FontWeight.w800, fontSize: 13)),
          ]),
          const SizedBox(height: 6),
          Text(goal.goal,
              style: TextStyle(color: Colors.white, fontSize: 14, height: PreferencesScope.readingHeight(context, 1.5))),
          const SizedBox(height: 8),
          Text(l.expectedOutput.toUpperCase(),
              style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1)),
          const SizedBox(height: 2),
          SelectableText(goal.expectedOutput.trimRight(),
              style: const TextStyle(fontFamily: 'monospace', fontSize: 13, color: Color(0xFF98C379))),
        ],
      ),
    );
  }

  Widget _codeField(BuildContext context) {
    final l = context.l10n;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.enter, control: true): _run,
        const SingleActivator(LogicalKeyboardKey.enter, meta: true): _run,
        // No keyboard trap: Esc leaves the code field.
        const SingleActivator(LogicalKeyboardKey.escape): () => FocusScope.of(context).nextFocus(),
      },
      child: Semantics(
        label: l.lessonEditableCode(_modifier),
        textField: true,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
          child: TextField(
            controller: _code,
            focusNode: _codeFocus,
            maxLines: null,
            minLines: 3,
            keyboardType: TextInputType.multiline,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 13.5, height: 1.55, color: Colors.white),
            cursorColor: Colors.white,
            decoration: const InputDecoration(border: InputBorder.none, isCollapsed: true),
          ),
        ),
      ),
    );
  }

  Widget _toolbar(BuildContext context) {
    final l = context.l10n;
    final running = _status == _Status.running;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
      child: Wrap(
        spacing: 8,
        runSpacing: 6,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          FilledButton.icon(
            onPressed: running ? null : _run,
            icon: running
                ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : const Icon(Icons.play_arrow_rounded, size: 18),
            label: Text(running ? l.running : l.run),
            style: FilledButton.styleFrom(
              backgroundColor: kod.accent,
              foregroundColor: Colors.white,
              disabledBackgroundColor: kod.accent.withValues(alpha: 0.5),
              disabledForegroundColor: Colors.white,
              visualDensity: VisualDensity.compact,
            ),
          ),
          if (running)
            TextButton.icon(
              onPressed: () => _runner?.stop(),
              icon: const Icon(Icons.stop_rounded, size: 18),
              label: Text(l.lessonStop),
              style: TextButton.styleFrom(foregroundColor: Colors.white70, visualDensity: VisualDensity.compact),
            ),
          if (_edited) ...[
            TextButton.icon(
              onPressed: () => _code.text = widget.code,
              icon: const Icon(Icons.restart_alt_rounded, size: 18),
              label: Text(l.lessonResetCode),
              style: TextButton.styleFrom(foregroundColor: Colors.white70, visualDensity: VisualDensity.compact),
            ),
            Text(l.lessonEdited, style: const TextStyle(color: Colors.white38, fontSize: 11)),
          ],
        ],
      ),
    );
  }

  Widget _terminal(BuildContext context) {
    final l = context.l10n;
    final running = _status == _Status.running;
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.45), borderRadius: BorderRadius.circular(10)),
      child: Semantics(
        liveRegion: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.lessonOutput.toUpperCase(),
                style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1)),
            const SizedBox(height: 6),
            if (_status == _Status.unavailable)
              Text(l.lessonRunUnavailable, style: const TextStyle(color: Color(0xFFFDBA74), fontSize: 13))
            else ...[
              if (_output.isNotEmpty)
                SelectableText(_output, style: const TextStyle(fontFamily: 'monospace', fontSize: 13, color: Colors.white, height: 1.5))
              else if (!running && _status == _Status.done)
                Text(l.lessonNoOutput, style: const TextStyle(color: Colors.white38, fontSize: 12, fontStyle: FontStyle.italic)),
              if (_errors.isNotEmpty)
                SelectableText(_errors, style: const TextStyle(fontFamily: 'monospace', fontSize: 12, color: Color(0xFFFDBA74), height: 1.45)),
              if (!running && (_help.isNotEmpty || _warnings != null)) ErrorHelpPanel(items: _help, warnings: _warnings),
            ],
            if (running) ...[
              const SizedBox(height: 6),
              TextField(
                controller: _input,
                focusNode: _inputFocus,
                onSubmitted: (_) => _sendInput(),
                style: const TextStyle(fontFamily: 'monospace', fontSize: 13, color: Colors.white),
                cursorColor: Colors.white,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: l.lessonInputHint,
                  hintStyle: const TextStyle(color: Colors.white38, fontSize: 12),
                  border: InputBorder.none,
                  prefixText: '› ',
                  prefixStyle: const TextStyle(color: Color(0xFF6EE7B7)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _verdict(BuildContext context, LessonGoal goal) {
    final l = context.l10n;
    final (IconData icon, Color color, String text) = switch (_status) {
      _Status.compileError => (Icons.build_circle_outlined, const Color(0xFFFDBA74), l.lessonCompileProblem),
      _Status.unavailable => (Icons.cloud_off_rounded, const Color(0xFFFDBA74), l.lessonRunUnavailable),
      _ => () {
          final diff = OutputDiff.compare(goal.expectedOutput, _output);
          if (!diff.hasDifferences) return (Icons.check_circle_rounded, const Color(0xFF6EE7B7), l.lessonChallengePass);
          final detail = diff.detail(l);
          return (
            Icons.compare_arrows_rounded,
            const Color(0xFFFDBA74),
            detail == null ? diff.summary(l) : '${diff.summary(l)} $detail',
          );
        }(),
    };
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 8),
            Expanded(child: Text(text, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w600, height: 1.4))),
          ],
        ),
      ),
    );
  }
}
