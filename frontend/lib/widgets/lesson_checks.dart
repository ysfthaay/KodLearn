import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/lessons.dart';
import '../l10n/languages.dart';
import '../logic/output_diff.dart';
import '../services/code_runner.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import 'c_syntax.dart';
import 'lesson_text.dart' show inlineSpans;
import 'lesson_player.dart' show LessonCode;
import 'tap_target.dart';
import '../services/insights.dart';

// Checks inside lessons (docs/lessons-plan.md, Phase 2). They give gentle,
// specific feedback (amber, never red) and never block: the learner can
// always try again, show the answer, or move on.

const _codeBg = Color(0xFF1A1A1A);
const _mono = TextStyle(fontFamily: 'monospace', fontSize: 13.5, height: 1.55, color: Colors.white);
Color get _good => kod.success;
Color get _gentle => kod.gentle;

/// The frame every check shares: an icon, a title, then the content.
class _CheckPanel extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<Widget> children;
  const _CheckPanel({required this.icon, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: kod.accent.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kod.accent.withValues(alpha: 0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: kod.accent),
              const SizedBox(width: 6),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: TextStyle(color: kod.accent, fontWeight: FontWeight.w800, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

/// A short, calm feedback line: green when right, amber otherwise.
class _Feedback extends StatelessWidget {
  final bool good;
  final String text;
  const _Feedback({required this.good, required this.text});

  @override
  Widget build(BuildContext context) {
    final color = good ? _good : _gentle;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(good ? Icons.check_circle_rounded : Icons.info_outline_rounded, size: 18, color: color),
            const SizedBox(width: 8),
            Expanded(
              // Inline `code` in explanations looks the same as in lesson text.
              child: Text.rich(inlineSpans(
                text,
                TextStyle(
                  color: color,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  height: PreferencesScope.readingHeight(context, 1.45),
                ),
              )),
            ),
          ],
        ),
      ),
    );
  }
}

/// A choice the learner can pick: a quiz option or a predicted output.
class _OptionTile extends StatelessWidget {
  final String label;
  final String semanticsLabel;
  final bool selected;
  final bool? correct; // null until revealed
  final bool monospace;
  final VoidCallback onTap;
  const _OptionTile({
    required this.label,
    required this.semanticsLabel,
    required this.selected,
    required this.correct,
    required this.onTap,
    this.monospace = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = correct == null ? kod.accent : (correct! ? _good : _gentle);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Semantics(
        selected: selected,
        child: KodTapTarget(
          label: semanticsLabel,
          onTap: onTap,
          child: ExcludeSemantics(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: selected ? color.withValues(alpha: 0.10) : kod.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: selected ? color : kod.ink.withValues(alpha: 0.14), width: selected ? 1.8 : 1),
              ),
              child: Row(
                children: [
                  Icon(
                    selected
                        ? (correct == false ? Icons.radio_button_checked : Icons.check_circle_rounded)
                        : Icons.radio_button_unchecked,
                    size: 18,
                    color: selected ? color : kod.inkMuted,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    // Predicted outputs are shown as they are; quiz options may
                    // contain `inline code`.
                    child: monospace
                        ? Text(label, style: TextStyle(fontFamily: 'monospace', fontSize: 13.5, color: kod.ink, height: 1.45))
                        : Text.rich(inlineSpans(label, TextStyle(fontSize: 14, color: kod.ink, height: 1.4))),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Monospace output, newlines kept, on the code background.
class _OutputBox extends StatelessWidget {
  final String title;
  final String text;
  final Color accent;
  const _OutputBox({required this.title, required this.text, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 180),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _codeBg,
        borderRadius: BorderRadius.circular(10),
        border: Border(left: BorderSide(color: accent, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1),
          ),
          const SizedBox(height: 4),
          SelectableText(text.isEmpty ? ' ' : text.trimRight(), style: _mono.copyWith(fontSize: 13)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Predict the output
// ─────────────────────────────────────────────────────────────────────────────

class LessonPredict extends StatefulWidget {
  final PredictBlock block;
  /// Called once the learner has tried it (lesson completion, see LessonPlayer).
  final VoidCallback? onTried;
  /// Whether the answer was right, each time one is given (the review deck).
  final ValueChanged<bool>? onResult;
  const LessonPredict(this.block, {super.key, this.onTried, this.onResult});

  @override
  State<LessonPredict> createState() => _LessonPredictState();
}

class _LessonPredictState extends State<LessonPredict> {
  final _typed = TextEditingController();
  int? _picked;
  bool _running = false;
  String? _actual;
  CodeRunner? _runner;
  StreamSubscription<RunEvent>? _sub;

  String get _guess => widget.block.options == null ? _typed.text : (_picked == null ? '' : widget.block.options![_picked!]);
  bool get _hasGuess => _guess.trim().isNotEmpty;

  @override
  void dispose() {
    _sub?.cancel();
    _runner?.dispose();
    _typed.dispose();
    super.dispose();
  }

  void _reveal() {
    _runner ??= CodeRunnerScope.createFor(context);
    var out = '';
    var started = false;
    setState(() => _running = true);
    _sub?.cancel();
    _sub = _runner!.run(widget.block.code).listen((e) {
      switch (e) {
        case RunStarted():
          started = true;
        case RunOutput(:final text):
          out += text;
        case RunError() || RunWarning() || RunHelp():
          break;
        case RunDone():
          if (!mounted) return;
          // Without a runner the stored output (checked by a test) stands in.
          setState(() {
            _running = false;
            _actual = started ? out : widget.block.output;
          });
          widget.onTried?.call();
          widget.onResult?.call(!OutputDiff.compare(_actual!, _guess).hasDifferences);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final options = widget.block.options;
    final revealed = _actual != null;
    final right = revealed && !OutputDiff.compare(_actual!, _guess).hasDifferences;
    return _CheckPanel(
      icon: Icons.psychology_alt_rounded,
      title: l.predictTitle,
      children: [
        Text(
          l.predictPrompt,
          style: TextStyle(fontSize: 14, color: kod.ink, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        LessonCode(widget.block.code),
        const SizedBox(height: 10),
        if (options != null)
          for (final (i, o) in options.indexed)
            _OptionTile(
              label: o,
              semanticsLabel: l.quizOptionLabel(String.fromCharCode(65 + i), i + 1),
              monospace: true,
              selected: _picked == i,
              correct: revealed && _picked == i ? right : null,
              onTap: () => setState(() {
                _picked = i;
                _actual = null;
              }),
            )
        else
          TextField(
            controller: _typed,
            maxLines: null,
            minLines: 1,
            onChanged: (_) => setState(() => _actual = null),
            style: TextStyle(fontFamily: 'monospace', fontSize: 13.5, color: kod.ink),
            decoration: InputDecoration(
              labelText: l.predictTypeHint,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              isDense: true,
            ),
          ),
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerLeft,
          child: FilledButton.icon(
            onPressed: _hasGuess && !_running ? _reveal : null,
            icon: _running
                ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : const Icon(Icons.play_arrow_rounded, size: 18),
            label: Text(l.predictReveal),
            style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
          ),
        ),
        if (revealed) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _OutputBox(title: l.predictYourGuess, text: _guess, accent: right ? _good : _gentle),
              _OutputBox(title: l.predictActual, text: _actual!, accent: _good),
            ],
          ),
          _Feedback(good: right, text: right ? l.predictRight : l.predictDifferent),
        ],
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Quiz
// ─────────────────────────────────────────────────────────────────────────────

class LessonQuiz extends StatefulWidget {
  final QuizBlock block;
  /// Called once the learner has tried it (lesson completion, see LessonPlayer).
  final VoidCallback? onTried;
  /// Whether the answer was right, each time one is given (the review deck).
  final ValueChanged<bool>? onResult;
  const LessonQuiz(this.block, {super.key, this.onTried, this.onResult});

  @override
  State<LessonQuiz> createState() => _LessonQuizState();
}

class _LessonQuizState extends State<LessonQuiz> {
  int? _picked;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final picked = _picked == null ? null : widget.block.options[_picked!];
    return _CheckPanel(
      icon: Icons.quiz_rounded,
      title: l.quizTitle,
      children: [
        Text.rich(inlineSpans(
          widget.block.question,
          TextStyle(
            fontSize: 14.5,
            color: kod.ink,
            fontWeight: FontWeight.w600,
            height: PreferencesScope.readingHeight(context, 1.4),
          ),
        )),
        const SizedBox(height: 10),
        for (final (i, o) in widget.block.options.indexed)
          _OptionTile(
            label: o.text,
            semanticsLabel: '${l.quizOptionLabel(String.fromCharCode(65 + i), i + 1)}: ${o.text}',
            selected: _picked == i,
            correct: _picked == i ? o.correct : null,
            onTap: () {
              setState(() => _picked = i);
              widget.onTried?.call();
              widget.onResult?.call(o.correct);
            },
          ),
        if (picked != null)
          _Feedback(good: picked.correct, text: '${picked.correct ? l.quizRight : l.quizNotQuite} ${picked.why}'),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Hints shared by fill-the-gap: one at a time with "Hints one at a time",
// otherwise all at once.
// ─────────────────────────────────────────────────────────────────────────────

class _Hints extends StatefulWidget {
  final List<String> hints;
  const _Hints(this.hints);

  @override
  State<_Hints> createState() => _HintsState();
}

class _HintsState extends State<_Hints> {
  int _shown = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.hints.isEmpty) return const SizedBox.shrink();
    final l = context.l10n;
    final oneByOne = PreferencesScope.of(context).progressiveHints;
    final more = _shown < widget.hints.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final h in widget.hints.take(_shown))
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lightbulb_outline_rounded, size: 16, color: kod.accent),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(h, style: TextStyle(fontSize: 13, color: kod.ink, height: 1.4)),
                ),
              ],
            ),
          ),
        if (more)
          TextButton.icon(
            onPressed: () {
              CardInsights.note(context, 'hint');
              setState(() => _shown = oneByOne ? _shown + 1 : widget.hints.length);
            },
            icon: const Icon(Icons.lightbulb_outline_rounded, size: 16),
            label: Text(_shown == 0 ? l.lessonHint : l.lessonNextHint),
            style: TextButton.styleFrom(foregroundColor: kod.accent, visualDensity: VisualDensity.compact),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Fill the gap
// ─────────────────────────────────────────────────────────────────────────────

class LessonFillGap extends StatefulWidget {
  final FillGapBlock block;
  /// Called once the learner has tried it (lesson completion, see LessonPlayer).
  final VoidCallback? onTried;
  /// Whether the answer was right, each time one is given (the review deck).
  final ValueChanged<bool>? onResult;
  const LessonFillGap(this.block, {super.key, this.onTried, this.onResult});

  @override
  State<LessonFillGap> createState() => _LessonFillGapState();
}

class _LessonFillGapState extends State<LessonFillGap> {
  late final List<TextEditingController> _fields = [for (final _ in widget.block.answers) TextEditingController()];
  List<bool>? _results;

  static String _norm(String s) => s.replaceAll(RegExp(r'\s+'), '');

  @override
  void dispose() {
    for (final f in _fields) {
      f.dispose();
    }
    super.dispose();
  }

  void _check() {
    setState(() {
      _results = [for (var i = 0; i < _fields.length; i++) widget.block.answers[i].any((a) => _norm(a) == _norm(_fields[i].text))];
    });
    widget.onTried?.call();
    widget.onResult?.call(_results!.every((r) => r));
  }

  void _showAnswer() {
    setState(() {
      for (var i = 0; i < _fields.length; i++) {
        _fields[i].text = widget.block.answers[i].first;
      }
      _results = List.filled(_fields.length, true);
    });
    widget.onTried?.call();
    widget.onResult?.call(false); // shown, not found
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final results = _results;
    final right = results?.where((r) => r).length ?? 0;
    var blank = 0;
    final lines = widget.block.code.split('\n');
    return _CheckPanel(
      icon: Icons.edit_note_rounded,
      title: l.fillGapTitle,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: _codeBg, borderRadius: BorderRadius.circular(12)),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final line in lines)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final (k, part) in line.split('___').indexed) ...[
                        if (k > 0) _blankField(context, blank++),
                        Text.rich(highlightC(part, _mono)),
                      ],
                    ],
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilledButton.icon(
              onPressed: _check,
              icon: const Icon(Icons.check_rounded, size: 18),
              label: Text(l.checkAnswer),
              style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
            ),
            if (results != null && right < results.length)
              TextButton(
                onPressed: _showAnswer,
                style: TextButton.styleFrom(foregroundColor: kod.accent),
                child: Text(l.showAnswer),
              ),
          ],
        ),
        _Hints(widget.block.hints),
        if (results != null)
          _Feedback(
            good: right == results.length,
            text: right == results.length ? l.fillGapAllRight : l.fillGapSomeRight(right, results.length),
          ),
      ],
    );
  }

  Widget _blankField(BuildContext context, int i) {
    final l = context.l10n;
    final result = _results?[i];
    final longest = widget.block.answers[i].map((a) => a.length).reduce((a, b) => a > b ? a : b);
    final color = result == null ? Colors.white38 : (result ? const Color(0xFF6EE7B7) : const Color(0xFFFDBA74));
    return Container(
      width: (longest + 3) * 8.6 * MediaQuery.textScalerOf(context).scale(1),
      margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
      child: TextField(
        controller: _fields[i],
        onChanged: (_) => setState(() => _results = null),
        onSubmitted: (_) => _check(),
        style: _mono.copyWith(color: const Color(0xFFFFD580)),
        cursorColor: Colors.white,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          hintText: '___',
          hintStyle: _mono.copyWith(color: Colors.white24),
          semanticCounterText: '',
          labelText: null,
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: color, width: result == null ? 1 : 2),
          ),
          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: result == false ? color : Colors.white, width: 2)),
        ),
      ).withSemanticsLabel(l.fillGapBlank(i + 1)),
    );
  }
}

extension on Widget {
  Widget withSemanticsLabel(String label) => Semantics(label: label, textField: true, child: this);
}

// ─────────────────────────────────────────────────────────────────────────────
// Spot the bug
// ─────────────────────────────────────────────────────────────────────────────

class LessonSpotBug extends StatefulWidget {
  final SpotBugBlock block;
  /// Called once the learner has tried it (lesson completion, see LessonPlayer).
  final VoidCallback? onTried;

  /// Each tap: whether it was the line with the bug.
  final ValueChanged<bool>? onResult;
  const LessonSpotBug(this.block, {super.key, this.onTried, this.onResult});

  @override
  State<LessonSpotBug> createState() => _LessonSpotBugState();
}

class _LessonSpotBugState extends State<LessonSpotBug> {
  late final List<String> _lines = widget.block.code.split('\n');
  late final List<FocusNode> _focus = [for (final _ in _lines) FocusNode()];
  final _wrong = <int>{};
  int? _lastTap;
  bool _found = false;

  @override
  void dispose() {
    for (final f in _focus) {
      f.dispose();
    }
    super.dispose();
  }

  void _tap(int line) {
    setState(() {
      _lastTap = line;
      if (line == widget.block.bugLine) {
        _found = true;
      } else {
        _wrong.add(line);
      }
    });
    widget.onTried?.call();
    widget.onResult?.call(line == widget.block.bugLine);
  }

  void _move(int delta) {
    final current = _focus.indexWhere((f) => f.hasFocus);
    final next = (current < 0 ? 0 : current + delta).clamp(0, _focus.length - 1);
    _focus[next].requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final last = _lastTap;
    final String? feedback = _found
        ? '${l.spotBugFound} ${widget.block.explanation}'
        : last == null
        ? null
        : widget.block.lineHints[last] ?? l.spotBugNotThis;
    return _CheckPanel(
      icon: Icons.bug_report_rounded,
      title: l.spotBugTitle,
      children: [
        Text(
          l.spotBugPrompt,
          style: TextStyle(fontSize: 13.5, color: kod.ink, height: PreferencesScope.readingHeight(context, 1.4)),
        ),
        const SizedBox(height: 8),
        CallbackShortcuts(
          bindings: {
            const SingleActivator(LogicalKeyboardKey.arrowDown): () => _move(1),
            const SingleActivator(LogicalKeyboardKey.arrowUp): () => _move(-1),
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(color: _codeBg, borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [for (final (i, text) in _lines.indexed) _line(context, i + 1, text)],
            ),
          ),
        ),
        if (!_found && _wrong.length >= 2)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () => _tap(widget.block.bugLine),
              style: TextButton.styleFrom(foregroundColor: kod.accent),
              child: Text(l.showAnswer),
            ),
          ),
        if (feedback != null) _Feedback(good: _found, text: feedback),
      ],
    );
  }

  Widget _line(BuildContext context, int number, String text) {
    final isBug = _found && number == widget.block.bugLine;
    final wasWrong = _wrong.contains(number);
    final bg = isBug
        ? const Color(0xFF6EE7B7).withValues(alpha: 0.18)
        : wasWrong
        ? const Color(0xFFFDBA74).withValues(alpha: 0.14)
        : Colors.transparent;
    return KodTapTarget(
      focusNode: _focus[number - 1],
      label: context.l10n.spotBugLineLabel(number, text.trim().isEmpty ? '—' : text.trim()),
      borderRadius: BorderRadius.circular(6),
      onTap: () => _tap(number),
      child: ExcludeSemantics(
        child: Container(
          color: bg,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
          child: Row(
            children: [
              SizedBox(
                width: 28,
                child: Text(
                  '$number',
                  textAlign: TextAlign.right,
                  style: _mono.copyWith(color: Colors.white38, fontSize: 12),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text.rich(highlightC(text.isEmpty ? ' ' : text, _mono))),
              if (isBug) const Icon(Icons.check_rounded, size: 16, color: Color(0xFF6EE7B7)),
            ],
          ),
        ),
      ),
    );
  }
}
