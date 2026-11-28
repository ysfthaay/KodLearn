import 'dart:async';

import 'package:flutter/material.dart';

import '../data/lessons.dart';
import '../l10n/languages.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import 'c_syntax.dart';
import 'lesson_memory.dart';
import 'lesson_text.dart' show inlineSpans;

const _codeBg = Color(0xFF1A1A1A);
const _mono = TextStyle(fontFamily: 'monospace', fontSize: 13.5, height: 1.6, color: Colors.white);

/// Step-through visualizer (docs/lessons-plan.md, Phase 6): the code with
/// the line that just ran highlighted, the variables of every function on
/// the call stack (a changed value is marked gently), the output so far and
/// a note. The learner moves; nothing advances on its own unless they press
/// Play, which reduced motion hides.
class LessonTrace extends StatefulWidget {
  final TraceBlock block;

  /// Called when the last step is reached (lesson completion).
  final VoidCallback? onTried;
  const LessonTrace(this.block, {super.key, this.onTried});

  @override
  State<LessonTrace> createState() => _LessonTraceState();
}

class _LessonTraceState extends State<LessonTrace> {
  /// -1 = not started; otherwise the index of the step being shown.
  int _i = -1;
  Timer? _play;

  List<TraceStep> get _steps => widget.block.steps;

  @override
  void didUpdateWidget(LessonTrace old) {
    super.didUpdateWidget(old);
    // Another trace in the same place starts from the beginning.
    if (!identical(old.block, widget.block)) {
      _play?.cancel();
      _play = null;
      _i = -1;
    }
  }

  @override
  void dispose() {
    _play?.cancel();
    super.dispose();
  }

  void _go(int i) {
    setState(() => _i = i.clamp(-1, _steps.length - 1));
    _reportEnd();
  }

  void _reportEnd() {
    if (_i == _steps.length - 1) widget.onTried?.call();
  }

  void _togglePlay() {
    if (_play != null) {
      _play!.cancel();
      setState(() => _play = null);
      return;
    }
    if (_i >= _steps.length - 1) _i = -1;
    setState(() {
      _play = Timer.periodic(const Duration(milliseconds: 1300), (t) {
        if (!mounted || _i >= _steps.length - 1) {
          t.cancel();
          if (mounted) setState(() => _play = null);
          return;
        }
        setState(() => _i++);
        _reportEnd();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final step = _i < 0 ? null : _steps[_i];
    final prev = _i <= 0 ? null : _steps[_i - 1];
    final output = _steps.take(_i + 1).map((s) => s.out).join();

    // With memory boxes (Phase 7), they take the variables' place, full width
    // under the code.
    final memory = _steps.any((s) => s.hasMemory);
    final code = _code(step?.line);
    final side = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _stateLine(context, step),
        const SizedBox(height: 10),
        if (!memory) ...[_variables(context, step, prev), const SizedBox(height: 10)],
        _output(context, output),
        if (_steps.any((s) => s.files.isNotEmpty)) ...[const SizedBox(height: 10), _files(context, step, prev)],
      ],
    );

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
              Icon(Icons.slow_motion_video_rounded, size: 16, color: kod.accent),
              const SizedBox(width: 6),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l.traceTitle,
                    style: TextStyle(color: kod.accent, fontWeight: FontWeight.w800, fontSize: 13),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Shares the row with the title, so long labels (German) wrap
              // instead of pushing past the edge on a narrow phone.
              Flexible(
                child: Text(
                  l.traceStepOf(_i + 1, _steps.length),
                  textAlign: TextAlign.end,
                  style: TextStyle(fontSize: 12, color: kod.inkMuted),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth >= 640 * MediaQuery.textScalerOf(context).scale(1);
              return wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: code),
                        const SizedBox(width: 12),
                        Expanded(flex: 2, child: side),
                      ],
                    )
                  : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [code, const SizedBox(height: 10), side]);
            },
          ),
          if (memory) ...[
            const SizedBox(height: 10),
            LessonMemory(step: step, prev: prev, isFirst: _i == 0, showAreas: _steps.any((s) => s.heap.isNotEmpty)),
          ],
          const SizedBox(height: 12),
          _controls(context),
        ],
      ),
    );
  }

  Widget _code(int? line) {
    final lines = widget.block.code.split('\n');
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: _codeBg, borderRadius: BorderRadius.circular(12)),
      // The highlight spans the whole panel, even past a short line.
      child: LayoutBuilder(
        builder: (context, c) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: c.maxWidth),
            child: IntrinsicWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (k, text) in lines.indexed)
                    Container(
                      decoration: BoxDecoration(
                        color: k + 1 == line ? const Color(0xFFF59E0B).withValues(alpha: 0.22) : Colors.transparent,
                        border: Border(left: BorderSide(color: k + 1 == line ? const Color(0xFFFDBA74) : Colors.transparent, width: 3)),
                      ),
                      padding: const EdgeInsets.only(right: 16),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 34,
                            child: Text(
                              '${k + 1}',
                              textAlign: TextAlign.right,
                              style: _mono.copyWith(color: Colors.white38, fontSize: 12),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text.rich(highlightC(text.isEmpty ? ' ' : text, _mono)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _stateLine(BuildContext context, TraceStep? step) {
    final l = context.l10n;
    final text = step == null
        ? l.traceIntro
        : [l.traceStepLabel(_i + 1, _steps.length, step.line), if (step.note != null) step.note!].join(' ');
    return Semantics(
      liveRegion: true,
      child: Text.rich(inlineSpans(text, TextStyle(fontSize: 13.5, color: kod.ink, height: PreferencesScope.readingHeight(context, 1.45)))),
    );
  }

  Widget _variables(BuildContext context, TraceStep? step, TraceStep? prev) {
    final l = context.l10n;
    final frames = step?.frames ?? const <TraceFrame>[];
    final empty = frames.every((f) => f.vars.isEmpty);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kod.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kod.ink.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.traceVariables.toUpperCase(),
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1, color: kod.inkMuted),
          ),
          const SizedBox(height: 6),
          if (empty)
            Text(l.traceNoVars, style: TextStyle(fontSize: 13, color: kod.inkMuted))
          else
            for (final (f, frame) in frames.indexed)
              Padding(
                padding: EdgeInsets.only(left: f * 14.0, bottom: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // The function's name when there's a call stack.
                    if (frames.length > 1)
                      Text(
                        '${frame.fn}()',
                        style: TextStyle(fontFamily: 'monospace', fontSize: 12, fontWeight: FontWeight.w700, color: kod.accent),
                      ),
                    for (final MapEntry(key: name, value: value) in frame.vars.entries)
                      _variable(context, name, value, _changed(prev, f, frame, name, value)),
                  ],
                ),
              ),
        ],
      ),
    );
  }

  bool _changed(TraceStep? prev, int f, TraceFrame frame, String name, String value) {
    if (prev == null) return _i == 0;
    if (f >= prev.frames.length || prev.frames[f].fn != frame.fn) return true;
    return prev.frames[f].vars[name] != value;
  }

  Widget _variable(BuildContext context, String name, String value, bool changed) {
    final l = context.l10n;
    return Semantics(
      label: '$name = $value${changed ? ', ${l.traceChanged}' : ''}',
      excludeSemantics: true,
      child: Container(
        margin: const EdgeInsets.only(bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: changed ? kod.accent.withValues(alpha: 0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                name,
                style: TextStyle(fontFamily: 'monospace', fontSize: 13.5, color: kod.ink),
              ),
            ),
            Text(
              value,
              style: TextStyle(fontFamily: 'monospace', fontSize: 13.5, fontWeight: FontWeight.w700, color: kod.ink),
            ),
            if (changed) ...[
              const SizedBox(width: 6),
              Text(
                l.traceChanged,
                style: TextStyle(fontSize: 10.5, color: kod.accent, fontWeight: FontWeight.w700),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// The files the program has written so far (Phase 8's file pane).
  Widget _files(BuildContext context, TraceStep? step, TraceStep? prev) {
    final l = context.l10n;
    final names = {for (final s in _steps) ...s.files.keys}.toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.traceFiles.toUpperCase(),
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1, color: kod.inkMuted),
        ),
        const SizedBox(height: 4),
        for (final name in names)
          if (step?.files[name] case final text?)
            Builder(
              builder: (context) {
                final changed = _i == 0 || prev?.files[name] != text;
                return Semantics(
                  label: '$name: ${text.isEmpty ? l.traceFileEmpty : text}${changed ? ', ${l.traceChanged}' : ''}',
                  excludeSemantics: true,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 6),
                    decoration: BoxDecoration(
                      color: kod.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: changed ? kod.accent : kod.ink.withValues(alpha: 0.15), width: changed ? 1.6 : 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          color: kod.ink.withValues(alpha: 0.05),
                          child: Row(
                            children: [
                              Icon(Icons.description_outlined, size: 14, color: kod.inkMuted),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  name,
                                  style: TextStyle(fontFamily: 'monospace', fontSize: 12.5, fontWeight: FontWeight.w700, color: kod.ink),
                                ),
                              ),
                              if (changed)
                                Text(
                                  l.traceChanged,
                                  style: TextStyle(fontSize: 10.5, color: kod.accent, fontWeight: FontWeight.w700),
                                ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            text.isEmpty ? l.traceFileEmpty : text.trimRight(),
                            style: TextStyle(fontFamily: 'monospace', fontSize: 13, color: text.isEmpty ? kod.inkMuted : kod.ink),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      ],
    );
  }

  Widget _output(BuildContext context, String output) {
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: _codeBg, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.lessonOutput.toUpperCase(),
            style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1),
          ),
          const SizedBox(height: 4),
          Text(output.isEmpty ? ' ' : output.trimRight(), style: _mono.copyWith(fontSize: 13)),
        ],
      ),
    );
  }

  Widget _controls(BuildContext context) {
    final l = context.l10n;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final last = _steps.length - 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            OutlinedButton.icon(
              onPressed: _i >= 0 ? () => _go(-1) : null,
              icon: const Icon(Icons.restart_alt_rounded, size: 18),
              label: Text(l.traceRestart),
              style: _outlined(),
            ),
            OutlinedButton.icon(
              onPressed: _i >= 0 ? () => _go(_i - 1) : null,
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: Text(l.traceBack),
              style: _outlined(),
            ),
            FilledButton.icon(
              onPressed: _i < last ? () => _go(_i + 1) : null,
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: Text(l.traceNext),
              style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
            ),
            // Play moves on its own, so it's offered only without reduced motion.
            if (!reduceMotion)
              TextButton.icon(
                onPressed: _togglePlay,
                icon: Icon(_play == null ? Icons.play_arrow_rounded : Icons.pause_rounded, size: 18),
                label: Text(_play == null ? l.tracePlay : l.tracePause),
                style: TextButton.styleFrom(foregroundColor: kod.accent),
              ),
          ],
        ),
        Semantics(
          label: l.traceJump,
          child: Slider(
            value: (_i + 1).toDouble(),
            min: 0,
            max: _steps.length.toDouble(),
            divisions: _steps.length,
            label: l.traceStepOf(_i + 1, _steps.length),
            activeColor: kod.accent,
            onChanged: (v) => _go(v.round() - 1),
          ),
        ),
      ],
    );
  }

  ButtonStyle _outlined() => OutlinedButton.styleFrom(
    foregroundColor: kod.ink,
    side: BorderSide(color: kod.ink.withValues(alpha: 0.18)),
    visualDensity: VisualDensity.compact,
  );
}
