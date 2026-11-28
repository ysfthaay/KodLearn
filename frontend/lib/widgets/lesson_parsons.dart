import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/lessons.dart';
import '../l10n/languages.dart';
import '../services/code_runner.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import 'c_syntax.dart';
import 'lesson_text.dart' show inlineSpans;

class _Line {
  final int id;
  final String text;

  /// The indentation it should have (in steps of 4 spaces).
  final int want;
  final bool extra;
  int indent;
  _Line(this.id, this.text, this.want, this.extra, this.indent);
}

int _indentOf(String line) => (line.length - line.trimLeft().length) ~/ 4;

/// Put the lines in order (docs/lessons-plan.md, Phase 9): a Parsons
/// problem. The lines start shuffled (the same way every time); the learner
/// drags them, moves them with buttons or the keyboard (Space picks a line
/// up, ↑ ↓ move it, Space puts it down; ← → indent), sets aside the lines
/// that don't belong, and checks. A check gives one gentle hint at a time;
/// the assembled program can always be run.
class LessonParsons extends StatefulWidget {
  final ParsonsBlock block;

  /// Called on the first check (lesson completion).
  final VoidCallback? onTried;
  const LessonParsons(this.block, {super.key, this.onTried});

  @override
  State<LessonParsons> createState() => _LessonParsonsState();
}

class _LessonParsonsState extends State<LessonParsons> {
  late final List<_Line> _used;
  final List<_Line> _aside = [];
  final Map<int, FocusNode> _focus = {};
  int? _picked;
  String? _feedback;
  bool _right = false;

  CodeRunner? _runner;
  StreamSubscription<RunEvent>? _sub;
  bool _running = false;
  String? _output;
  String _errors = '';
  bool _ran = false;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    final b = widget.block;
    final lines = [
      for (final (i, l) in b.lines.indexed) _Line(i, l.trim(), _indentOf(l), false, b.indent ? 0 : _indentOf(l)),
      for (final (i, l) in b.distractors.indexed) _Line(b.lines.length + i, l.trim(), _indentOf(l), true, b.indent ? 0 : _indentOf(l)),
    ];
    // The same shuffle every time (a hash of the lines), never the answer.
    var seed = 0x811c9dc5;
    for (final c in b.lines.join('\n').codeUnits) {
      seed = ((seed ^ c) * 0x01000193) & 0x7fffffff;
    }
    lines.shuffle(Random(seed));
    if (_sameAsAnswer(lines)) lines.add(lines.removeAt(0));
    _used = lines;
  }

  bool _sameAsAnswer(List<_Line> lines) {
    final want = widget.block.lines.map((l) => l.trim()).toList();
    return lines.where((l) => !l.extra).map((l) => l.text).toList().join('\n') == want.join('\n') && lines.every((l) => !l.extra);
  }

  @override
  void dispose() {
    _sub?.cancel();
    _runner?.dispose();
    for (final f in _focus.values) {
      f.dispose();
    }
    super.dispose();
  }

  FocusNode _node(int id) => _focus.putIfAbsent(id, FocusNode.new);

  void _changed() {
    _feedback = null;
    _right = false;
  }

  void _move(int from, int to) {
    if (to < 0 || to >= _used.length) return;
    setState(() {
      _used.insert(to, _used.removeAt(from));
      _changed();
    });
  }

  void _indent(_Line line, int delta) {
    final v = (line.indent + delta).clamp(0, 4);
    if (v == line.indent) return;
    setState(() {
      line.indent = v;
      _changed();
    });
  }

  void _setAside(int i) => setState(() {
    _aside.add(_used.removeAt(i));
    if (_picked != null && !_used.any((l) => l.id == _picked)) _picked = null;
    _changed();
  });

  void _putBack(int i) => setState(() {
    _used.add(_aside.removeAt(i));
    _changed();
  });

  String _code() => _used.map((l) => '${'    ' * l.indent}${l.text}').join('\n');

  void _check() {
    final l = context.l10n;
    final want = [for (final x in widget.block.lines) (x.trim(), _indentOf(x))];
    String q(String s) => '`$s`';
    String? hint;
    // Missing lines first, then the order (distractors aside), then the
    // indentation, and only last a line that doesn't belong: naming it
    // first would give the puzzle away.
    final real = _used.where((x) => !x.extra).toList();
    if (_aside.any((x) => !x.extra)) {
      hint = l.parsonsMissing;
    } else {
      for (var i = 0; i < want.length && hint == null; i++) {
        if (real[i].text != want[i].$1) hint = l.parsonsBefore(q(want[i].$1), q(real[i].text));
      }
      if (hint == null && widget.block.indent) {
        for (var i = 0; i < want.length && hint == null; i++) {
          if (real[i].indent != want[i].$2) hint = l.parsonsIndentWrong(q(real[i].text));
        }
      }
      if (hint == null && _used.any((x) => x.extra)) hint = l.parsonsExtra(q(_used.firstWhere((x) => x.extra).text));
    }
    setState(() {
      _right = hint == null;
      _feedback = hint ?? l.parsonsRight;
    });
    widget.onTried?.call();
  }

  void _run() {
    _runner ??= CodeRunnerScope.createFor(context);
    _sub?.cancel();
    setState(() {
      _running = true;
      _output = '';
      _errors = '';
      _ran = true;
      _started = false;
    });
    _sub = _runner!.run(_code()).listen((e) {
      if (!mounted) return;
      setState(() {
        switch (e) {
          case RunStarted():
            _started = true;
          case RunOutput(:final text):
            _output = '${_output ?? ''}$text';
          case RunError(:final text):
            _errors += text;
          // The puzzle's own hints guide the learner here.
          case RunWarning() || RunHelp():
            break;
          case RunDone():
            _running = false;
        }
      });
    });
  }

  KeyEventResult _key(int index, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) return KeyEventResult.ignored;
    final line = _used[index];
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.space || key == LogicalKeyboardKey.enter) {
      setState(() => _picked = _picked == line.id ? null : line.id);
      return KeyEventResult.handled;
    }
    if (_picked == line.id && (key == LogicalKeyboardKey.arrowUp || key == LogicalKeyboardKey.arrowDown)) {
      _move(index, index + (key == LogicalKeyboardKey.arrowUp ? -1 : 1));
      WidgetsBinding.instance.addPostFrameCallback((_) => _node(line.id).requestFocus());
      return KeyEventResult.handled;
    }
    if (widget.block.indent && (key == LogicalKeyboardKey.arrowLeft || key == LogicalKeyboardKey.arrowRight)) {
      _indent(line, key == LogicalKeyboardKey.arrowRight ? 1 : -1);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Widget _row(BuildContext context, int index) {
    final l = context.l10n;
    final line = _used[index];
    final picked = _picked == line.id;
    final indentMode = widget.block.indent;
    final label = [
      l.parsonsRow(index + 1, line.text),
      if (indentMode) l.parsonsRowIndent(line.indent),
      if (picked) l.parsonsPicked,
    ].join(', ');
    IconButton button(IconData icon, String tip, VoidCallback? onPressed) => IconButton(
      tooltip: tip,
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      visualDensity: VisualDensity.compact,
      constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
      padding: EdgeInsets.zero,
    );
    return Padding(
      key: ValueKey(line.id),
      padding: const EdgeInsets.only(bottom: 4),
      child: Focus(
        focusNode: _node(line.id),
        onKeyEvent: (_, e) => _key(index, e),
        child: Builder(
          builder: (context) {
            final focused = Focus.of(context).hasFocus;
            return Container(
              decoration: BoxDecoration(
                color: picked ? kod.accent.withValues(alpha: 0.18) : const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: picked || focused ? kod.accent : Colors.transparent, width: 2),
              ),
              // On narrow screens the buttons go under the line.
              child: LayoutBuilder(
                builder: (context, c) {
                  final narrow = c.maxWidth < 460;
                  final buttons = Theme(
                    data: Theme.of(context).copyWith(iconTheme: const IconThemeData(color: Colors.white70)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (indentMode) ...[
                          button(
                            Icons.format_indent_decrease_rounded,
                            l.parsonsIndentOut,
                            line.indent > 0 ? () => _indent(line, -1) : null,
                          ),
                          button(Icons.format_indent_increase_rounded, l.parsonsIndentIn, line.indent < 4 ? () => _indent(line, 1) : null),
                        ],
                        button(Icons.arrow_upward_rounded, l.parsonsUp, index > 0 ? () => _move(index, index - 1) : null),
                        button(
                          Icons.arrow_downward_rounded,
                          l.parsonsDown,
                          index < _used.length - 1 ? () => _move(index, index + 1) : null,
                        ),
                        if (widget.block.distractors.isNotEmpty)
                          button(Icons.remove_circle_outline_rounded, l.parsonsSetAside, () => _setAside(index)),
                      ],
                    ),
                  );
                  final row = Row(
                    children: [
                      ReorderableDragStartListener(
                        index: index,
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                          child: Icon(Icons.drag_indicator_rounded, size: 18, color: Colors.white38),
                        ),
                      ),
                      SizedBox(width: line.indent * 18.0),
                      Expanded(
                        child: Semantics(
                          label: label,
                          excludeSemantics: true,
                          child: GestureDetector(
                            onTap: () {
                              _node(line.id).requestFocus();
                              setState(() => _picked = picked ? null : line.id);
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text.rich(
                                highlightC(line.text, const TextStyle(fontFamily: 'monospace', fontSize: 13.5, color: Colors.white)),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (!narrow) buttons,
                    ],
                  );
                  return narrow ? Column(crossAxisAlignment: CrossAxisAlignment.end, children: [row, buttons]) : row;
                },
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final b = widget.block;
    final intro = [l.parsonsIntro, if (b.distractors.isNotEmpty) l.parsonsIntroAside, if (b.indent) l.parsonsIntroIndent].join(' ');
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
              Icon(Icons.low_priority_rounded, size: 16, color: kod.accent),
              const SizedBox(width: 6),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l.parsonsTitle,
                    style: TextStyle(color: kod.accent, fontWeight: FontWeight.w800, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            intro,
            style: TextStyle(fontSize: 13.5, color: kod.ink, height: PreferencesScope.readingHeight(context, 1.45)),
          ),
          const SizedBox(height: 2),
          Text([l.parsonsKeys, if (b.indent) l.parsonsKeysIndent].join(' '), style: TextStyle(fontSize: 11.5, color: kod.inkMuted)),
          const SizedBox(height: 10),
          ReorderableListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            itemCount: _used.length,
            onReorder: (from, to) => _move(from, to > from ? to - 1 : to),
            itemBuilder: _row,
          ),
          if (_aside.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              l.parsonsAside.toUpperCase(),
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1, color: kod.inkMuted),
            ),
            const SizedBox(height: 4),
            for (final (i, line) in _aside.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        line.text,
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 13,
                          color: kod.inkMuted,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: l.parsonsPutBack,
                      onPressed: () => _putBack(i),
                      icon: const Icon(Icons.add_circle_outline_rounded, size: 18),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
              ),
          ],
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              FilledButton.icon(
                onPressed: _check,
                icon: const Icon(Icons.fact_check_rounded, size: 18),
                label: Text(l.parsonsCheck),
                style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
              ),
              OutlinedButton.icon(
                onPressed: _running ? null : _run,
                icon: _running
                    ? SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: kod.accent))
                    : const Icon(Icons.play_arrow_rounded, size: 18),
                label: Text(l.run),
                style: OutlinedButton.styleFrom(foregroundColor: kod.accent),
              ),
            ],
          ),
          if (_feedback != null)
            Semantics(
              liveRegion: true,
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      _right ? Icons.check_circle_rounded : Icons.lightbulb_outline_rounded,
                      size: 18,
                      color: _right ? kod.success : const Color(0xFFF59E0B),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text.rich(inlineSpans(_feedback!, TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: kod.ink))),
                    ),
                  ],
                ),
              ),
            ),
          if (_ran && !_running)
            Semantics(
              liveRegion: true,
              child: Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(10)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.lessonOutput.toUpperCase(),
                      style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1),
                    ),
                    const SizedBox(height: 4),
                    if (!_started && _errors.isEmpty)
                      Text(l.lessonRunUnavailable, style: const TextStyle(color: Color(0xFFFDBA74), fontSize: 13))
                    else if (!_started)
                      Text(
                        '${l.lessonCompileProblem}\n${_errors.trim()}',
                        style: const TextStyle(fontFamily: 'monospace', color: Color(0xFFFDBA74), fontSize: 12),
                      )
                    else
                      Text(
                        (_output ?? '').isEmpty ? l.lessonNoOutput : _output!.trimRight(),
                        style: const TextStyle(fontFamily: 'monospace', color: Colors.white, fontSize: 13),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
