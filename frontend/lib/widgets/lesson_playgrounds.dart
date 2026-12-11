import 'dart:async';

import 'package:flutter/material.dart';

import '../data/lessons.dart';
import '../l10n/languages.dart';
import '../logic/c_expr.dart';
import '../logic/c_format.dart';
import '../logic/struct_layout.dart';
import '../services/code_runner.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import 'c_syntax.dart';

// Topic playgrounds (docs/lessons-plan.md, Phase 8): small widgets to try
// one idea with no wrong answers. Everything works by keyboard and nothing
// moves on its own.

const _codeBg = Color(0xFF1A1A1A);
const _mono = TextStyle(fontFamily: 'monospace', fontSize: 13.5, height: 1.55, color: Colors.white);

/// The playground in words, for read-aloud and Koda.
String playgroundSummary(AppLocalizations l, LessonBlock b) => switch (b) {
  PrintfBenchBlock(:final formats) => '${l.pgPrintfTitle}: ${formats.join(' ')}',
  LoopSliderBlock(:final variable, :final start, :final end, :final op) =>
    '${l.pgLoopTitle}: for (int $variable = $start; $variable $op $end; …)',
  IfFlowBlock(:final variable, :final branches, :final otherwise) =>
    '${l.pgIfTitle}: ${branches.map((br) => '$variable ${br.cond} → ${br.then}').join(', ')}, else → $otherwise',
  PrecedenceBlock(:final expressions) => '${l.pgPrecTitle}: ${expressions.join(', ')}',
  StructLayoutBlock(:final name, :final fields) =>
    '${l.pgStructTitle}: struct $name { ${fields.map((f) => StructLayout.declaration(f.type, f.name)).join(' ')} }',
  _ => '',
};

class _Panel extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<Widget> children;
  const _Panel({required this.icon, required this.title, required this.children});

  @override
  Widget build(BuildContext context) => Container(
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

/// Dark code lines, one of them highlighted.
class _CodeLines extends StatelessWidget {
  final List<String> lines;
  final int? highlight;
  const _CodeLines(this.lines, {this.highlight});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 10),
    decoration: BoxDecoration(color: _codeBg, borderRadius: BorderRadius.circular(12)),
    child: LayoutBuilder(
      builder: (context, c) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: c.maxWidth),
          child: IntrinsicWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (k, line) in lines.indexed)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: k == highlight ? const Color(0xFFF59E0B).withValues(alpha: 0.22) : Colors.transparent,
                      border: Border(left: BorderSide(color: k == highlight ? const Color(0xFFFDBA74) : Colors.transparent, width: 3)),
                    ),
                    child: Text.rich(highlightC(line.isEmpty ? ' ' : line, _mono)),
                  ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

/// A labelled number with − and + buttons; arrow keys work on the buttons.
class _Stepper extends StatelessWidget {
  final String label;
  final int value, min, max;
  final ValueChanged<int> onChanged;
  final bool skipZero;
  const _Stepper({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.skipZero = false,
  });

  int _move(int delta) {
    var v = value + delta;
    if (skipZero && v == 0) v += delta;
    return v.clamp(min, max);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: kod.inkMuted),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: l.pgDecrease(label),
              onPressed: _move(-1) == value ? null : () => onChanged(_move(-1)),
              icon: const Icon(Icons.remove_rounded, size: 18),
              visualDensity: VisualDensity.compact,
            ),
            Semantics(
              label: '$label: $value',
              excludeSemantics: true,
              child: SizedBox(
                width: 38,
                child: Text(
                  '$value',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: 'monospace', fontSize: 15, fontWeight: FontWeight.w700, color: kod.ink),
                ),
              ),
            ),
            IconButton(
              tooltip: l.pgIncrease(label),
              onPressed: _move(1) == value ? null : () => onChanged(_move(1)),
              icon: const Icon(Icons.add_rounded, size: 18),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ],
    );
  }
}

/// Runs [code] once and reports its output (null: it couldn't run).
Future<String?> _realRun(BuildContext context, String code) {
  final runner = CodeRunnerScope.createFor(context);
  final done = Completer<String?>();
  var out = '';
  var started = false;
  late StreamSubscription<RunEvent> sub;
  sub = runner.run(code).listen((e) {
    switch (e) {
      case RunStarted():
        started = true;
      case RunOutput(:final text):
        out += text;
      case RunError() || RunWarning() || RunHelp():
        break;
      case RunDone():
        sub.cancel();
        runner.dispose();
        if (!done.isCompleted) done.complete(started ? out : null);
    }
  });
  return done.future;
}

Widget _verdict(String text, {required bool good}) => Semantics(
  liveRegion: true,
  child: Padding(
    padding: const EdgeInsets.only(top: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(good ? Icons.check_circle_rounded : Icons.info_outline_rounded, size: 18, color: good ? kod.success : const Color(0xFFF59E0B)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: kod.ink),
          ),
        ),
      ],
    ),
  ),
);

// ── printf bench ────────────────────────────────────────────────────────

class LessonPrintfBench extends StatefulWidget {
  final PrintfBenchBlock block;
  const LessonPrintfBench(this.block, {super.key});

  @override
  State<LessonPrintfBench> createState() => _LessonPrintfBenchState();
}

class _LessonPrintfBenchState extends State<LessonPrintfBench> {
  int _format = 0;
  final Map<CValueKind, TextEditingController> _values = {
    CValueKind.integer: TextEditingController(text: '42'),
    CValueKind.real: TextEditingController(text: '3.14159'),
    CValueKind.text: TextEditingController(text: 'Ali'),
    CValueKind.char: TextEditingController(text: 'K'),
  };
  bool _running = false;
  String? _real; // the real run's output; '' + null handled below
  bool _ranOk = true;

  CFormatSpec get _spec => CFormatSpec.parse(widget.block.formats[_format])!;

  @override
  void dispose() {
    for (final c in _values.values) {
      c.dispose();
    }
    super.dispose();
  }

  /// The value as C would get it, or null if the text isn't one.
  Object? _value(CValueKind kind) {
    final text = _values[kind]?.text ?? '';
    return switch (kind) {
      CValueKind.integer => int.tryParse(text.trim()),
      CValueKind.real => double.tryParse(text.trim()),
      CValueKind.char => text.isEmpty ? null : text.characters.first,
      CValueKind.text => text,
      CValueKind.none => '',
    };
  }

  String _literal(CValueKind kind, Object value) => switch (kind) {
    CValueKind.real => () {
      final s = '$value';
      return s.contains('.') || s.contains('e') ? s : '$s.0';
    }(),
    CValueKind.text => '"${'$value'.replaceAll(r'\', r'\\').replaceAll('"', r'\"')}"',
    CValueKind.char =>
      "'${value == "'"
          ? r"\'"
          : value == r'\'
          ? r'\\'
          : value}'",
    _ => '$value',
  };

  String? _codeLine(Object? value) {
    final kind = _spec.kind;
    final f = widget.block.formats[_format];
    if (kind == CValueKind.none) return 'printf("[$f]\\n");';
    if (value == null) return null;
    return 'printf("[$f]\\n", ${_literal(kind, value)});';
  }

  List<String> _explain(AppLocalizations l, CFormatSpec s) => [
    if (s.conversion == '%') l.pgPartPercent,
    if (s.width != null) ...[l.pgPartWidth(s.width!), s.left ? l.pgPartLeft : l.pgPartRight],
    if (s.zero && !s.left && s.width != null && s.kind != CValueKind.text && s.kind != CValueKind.char) l.pgPartZero,
    if (s.plus) l.pgPartPlus,
    if (s.precision != null && s.kind == CValueKind.real) l.pgPartDecimals(s.precision!),
    if (s.precision != null && s.kind == CValueKind.text) l.pgPartMaxChars(s.precision!),
    if (s.conversion == 'x' || s.conversion == 'X') l.pgPartHex,
    if (s.conversion == 'o') l.pgPartOctal,
    if (s.conversion == 'e' || s.conversion == 'E') l.pgPartExp,
  ];

  Future<void> _check(String line) async {
    setState(() {
      _running = true;
      _real = null;
    });
    final out = await _realRun(context, '#include <stdio.h>\n\nint main() {\n    $line\n    return 0;\n}');
    if (!mounted) return;
    setState(() {
      _running = false;
      _ranOk = out != null;
      _real = out;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final spec = _spec;
    final kind = spec.kind;
    final value = _value(kind);
    final output = value == null ? null : cFormat(spec, value);
    final line = _codeLine(value);
    final explain = _explain(l, spec);
    return _Panel(
      icon: Icons.tune_rounded,
      title: l.pgPrintfTitle,
      children: [
        Text(
          l.pgFormat,
          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: kod.inkMuted),
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final (i, f) in widget.block.formats.indexed)
              ChoiceChip(
                label: Text(
                  f,
                  style: const TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.w700),
                ),
                selected: i == _format,
                onSelected: (_) => setState(() {
                  _format = i;
                  _real = null;
                  _ranOk = true;
                }),
              ),
          ],
        ),
        if (kind != CValueKind.none) ...[
          const SizedBox(height: 10),
          TextField(
            controller: _values[kind],
            onChanged: (_) => setState(() => _real = null),
            maxLength: kind == CValueKind.char ? 1 : 40,
            style: TextStyle(fontFamily: 'monospace', fontSize: 14, color: kod.ink),
            decoration: InputDecoration(
              labelText: l.pgValue,
              isDense: true,
              counterText: '',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              errorText: value != null
                  ? null
                  : switch (kind) {
                      CValueKind.integer => l.pgNeedInt,
                      CValueKind.real => l.pgNeedReal,
                      _ => l.pgNeedChar,
                    },
            ),
          ),
        ],
        const SizedBox(height: 10),
        if (line != null) _CodeLines([line]),
        if (output != null) ...[
          const SizedBox(height: 10),
          Semantics(
            label: '${l.lessonOutput}: [$output]',
            excludeSemantics: true,
            child: Wrap(
              children: [
                for (final ch in ['[', ...output.characters, ']'])
                  Container(
                    width: 20,
                    height: 28,
                    margin: const EdgeInsets.only(right: 2, bottom: 2),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: ch == '[' || ch == ']' ? Colors.transparent : kod.ink.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      ch == ' ' ? '·' : ch,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: ch == ' ' || ch == '[' || ch == ']' ? kod.inkMuted : kod.ink,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(l.pgSpaces, style: TextStyle(fontSize: 11.5, color: kod.inkMuted)),
          if (explain.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                '${widget.block.formats[_format]}: ${explain.join(', ')}',
                style: TextStyle(fontSize: 13, color: kod.ink, height: PreferencesScope.readingHeight(context, 1.4)),
              ),
            ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: _running ? null : () => _check(line!),
              icon: _running
                  ? SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: kod.accent))
                  : const Icon(Icons.play_arrow_rounded, size: 18),
              label: Text(l.pgRealRun),
              style: OutlinedButton.styleFrom(foregroundColor: kod.accent),
            ),
          ),
          if (!_ranOk) _verdict(l.pgRealUnavailable, good: false),
          if (_real != null)
            _real!.trimRight() == '[$output]'
                ? _verdict(l.pgRealSame, good: true)
                : _verdict(l.pgRealDiff(_real!.trimRight()), good: false),
        ],
      ],
    );
  }
}

// ── Loop sliders ────────────────────────────────────────────────────────

class LessonLoopSlider extends StatefulWidget {
  final LoopSliderBlock block;
  const LessonLoopSlider(this.block, {super.key});

  @override
  State<LessonLoopSlider> createState() => _LessonLoopSliderState();
}

class _LessonLoopSliderState extends State<LessonLoopSlider> {
  late int _start = widget.block.start, _end = widget.block.end, _step = widget.block.step;
  late String _op = widget.block.op;
  static const _ops = ['<', '<=', '>', '>=', '!='];
  static const _shown = 50;

  bool _holds(int v) => switch (_op) {
    '<' => v < _end,
    '<=' => v <= _end,
    '>' => v > _end,
    '>=' => v >= _end,
    _ => v != _end,
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final name = widget.block.variable;
    final values = <int>[];
    var v = _start;
    while (_holds(v) && values.length <= _shown) {
      values.add(v);
      v += _step;
    }
    final tooLong = values.length > _shown;
    final update = switch (_step) {
      1 => '$name++',
      -1 => '$name--',
      > 0 => '$name += $_step',
      _ => '$name -= ${-_step}',
    };
    return _Panel(
      icon: Icons.loop_rounded,
      title: l.pgLoopTitle,
      children: [
        Wrap(
          spacing: 14,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            _Stepper(label: l.pgStart, value: _start, min: -20, max: 20, onChanged: (x) => setState(() => _start = x)),
            _Stepper(label: l.pgEnd, value: _end, min: -20, max: 20, onChanged: (x) => setState(() => _end = x)),
            _Stepper(label: l.pgStep, value: _step, min: -5, max: 5, skipZero: true, onChanged: (x) => setState(() => _step = x)),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.pgCondition,
                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: kod.inkMuted),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 4,
                  children: [
                    for (final o in _ops)
                      ChoiceChip(
                        label: Text(
                          o,
                          style: const TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.w700),
                        ),
                        selected: o == _op,
                        onSelected: (_) => setState(() => _op = o),
                      ),
                  ],
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 10),
        _CodeLines(['for (int $name = $_start; $name $_op $_end; $update) {', '    printf("%d ", $name);', '}']),
        const SizedBox(height: 10),
        Semantics(
          liveRegion: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (values.isEmpty)
                Text(
                  l.pgLoopNever,
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: kod.ink),
                )
              else ...[
                Text(
                  l.pgLoopRuns(tooLong ? _shown : values.length),
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: kod.inkMuted),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    for (final x in values.take(_shown))
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: kod.accent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(6)),
                        child: Text(
                          '$name = $x',
                          style: TextStyle(fontFamily: 'monospace', fontSize: 12.5, color: kod.ink),
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 6),
              Text(
                tooLong ? l.pgLoopTooLong : l.pgLoopAfter(name, v),
                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: tooLong ? const Color(0xFFF59E0B) : kod.ink),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── if / else flow ─────────────────────────────────────────────────────

class LessonIfFlow extends StatefulWidget {
  final IfFlowBlock block;
  const LessonIfFlow(this.block, {super.key});

  @override
  State<LessonIfFlow> createState() => _LessonIfFlowState();
}

class _LessonIfFlowState extends State<LessonIfFlow> {
  late int _value = widget.block.value;

  static bool holds(String cond, int v) {
    final m = RegExp(r'^(?:%\s*(\d+)\s*)?(==|!=|<=|>=|<|>)\s*(-?\d+)$').firstMatch(cond.trim());
    if (m == null) return false;
    final left = m.group(1) == null ? v : v.remainder(int.parse(m.group(1)!));
    final right = int.parse(m.group(3)!);
    return switch (m.group(2)) {
      '==' => left == right,
      '!=' => left != right,
      '<=' => left <= right,
      '>=' => left >= right,
      '<' => left < right,
      _ => left > right,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final b = widget.block;
    final name = b.variable;
    final taken = b.branches.indexWhere((br) => holds(br.cond, _value)); // -1: else
    final result = taken < 0 ? b.otherwise : b.branches[taken].then;
    final code = <String>[
      for (final (k, br) in b.branches.indexed) ...['${k == 0 ? 'if' : '} else if'} ($name ${br.cond}) {', '    printf("${br.then}\\n");'],
      '} else {',
      '    printf("${b.otherwise}\\n");',
      '}',
    ];
    final codeLine = taken < 0 ? b.branches.length * 2 + 1 : taken * 2 + 1;

    Widget step(String text, {required bool active, required bool reached, String? answer, bool yes = false}) => Opacity(
      opacity: reached ? 1 : 0.4,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: active ? kod.accent.withValues(alpha: 0.16) : kod.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: active ? kod.accent : kod.ink.withValues(alpha: 0.2), width: active ? 1.8 : 1),
              ),
              child: Text(
                text,
                style: TextStyle(fontFamily: 'monospace', fontSize: 13.5, fontWeight: FontWeight.w700, color: kod.ink),
              ),
            ),
          ),
          if (answer != null) ...[
            const SizedBox(width: 8),
            Text(
              answer,
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: yes ? kod.success : kod.inkMuted),
            ),
          ],
        ],
      ),
    );

    return _Panel(
      icon: Icons.alt_route_rounded,
      title: l.pgIfTitle,
      children: [
        Row(
          children: [
            _Stepper(label: l.pgIfValue(name), value: _value, min: b.min, max: b.max, onChanged: (x) => setState(() => _value = x)),
            Expanded(
              child: Slider(
                value: _value.toDouble(),
                min: b.min.toDouble(),
                max: b.max.toDouble(),
                divisions: b.max - b.min,
                label: '$_value',
                activeColor: kod.accent,
                onChanged: (x) => setState(() => _value = x.round()),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        for (final (k, br) in b.branches.indexed) ...[
          step(
            '$name ${br.cond} ?',
            active: k == taken,
            reached: taken < 0 || k <= taken,
            answer: taken < 0 || k < taken ? '${l.pgNo} ↓' : (k == taken ? '${l.pgYes} → ${br.then}' : null),
            yes: k == taken,
          ),
          const SizedBox(height: 6),
        ],
        step('else → ${b.otherwise}', active: taken < 0, reached: taken < 0),
        const SizedBox(height: 10),
        _CodeLines(code, highlight: codeLine),
        const SizedBox(height: 8),
        Semantics(
          liveRegion: true,
          child: Text(
            l.pgIfPrints(name, _value, result),
            style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: kod.ink),
          ),
        ),
      ],
    );
  }
}

// ── Operator precedence ────────────────────────────────────────────────

class LessonPrecedence extends StatefulWidget {
  final PrecedenceBlock block;
  const LessonPrecedence(this.block, {super.key});

  @override
  State<LessonPrecedence> createState() => _LessonPrecedenceState();
}

class _LessonPrecedenceState extends State<LessonPrecedence> {
  int _choice = 0; // -1: the learner's own
  final _own = TextEditingController();
  int _done = 0;

  @override
  void dispose() {
    _own.dispose();
    super.dispose();
  }

  String get _text => _choice < 0 ? _own.text : widget.block.expressions[_choice];

  String _why(AppLocalizations l, ExprReason r) => switch (r) {
    ExprReason.parentheses => l.pgWhyParens,
    ExprReason.unary => l.pgWhyUnary,
    ExprReason.multiply => l.pgWhyMultiply,
    ExprReason.add => l.pgWhyAdd,
    ExprReason.compare => l.pgWhyCompare,
    ExprReason.leftToRight => l.pgWhyLeft,
    ExprReason.none => '',
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final parsed = ParsedExpr.parse(_text);
    final total = parsed == null ? 0 : (parsed.divisionByZero ? parsed.results.length + 1 : parsed.order.length);
    final done = _done.clamp(0, total);
    final stoppedByZero = parsed != null && parsed.divisionByZero && done == parsed.results.length;

    Widget shown() {
      final (text, start, end) = parsed!.render(done);
      final base = TextStyle(fontFamily: 'monospace', fontSize: 18, fontWeight: FontWeight.w700, color: kod.ink);
      return Semantics(
        liveRegion: true,
        child: Text.rich(
          TextSpan(
            style: base,
            children: [
              if (start == null)
                TextSpan(text: text)
              else ...[
                TextSpan(text: text.substring(0, start)),
                TextSpan(
                  text: text.substring(start, end),
                  style: base.copyWith(backgroundColor: kod.accent.withValues(alpha: 0.25), color: kod.ink),
                ),
                TextSpan(text: text.substring(end!)),
              ],
            ],
          ),
        ),
      );
    }

    return _Panel(
      icon: Icons.account_tree_rounded,
      title: l.pgPrecTitle,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final (i, e) in widget.block.expressions.indexed)
              ChoiceChip(
                label: Text(
                  e,
                  style: const TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.w700),
                ),
                selected: i == _choice,
                onSelected: (_) => setState(() {
                  _choice = i;
                  _done = 0;
                }),
              ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _own,
          onChanged: (_) => setState(() {
            _choice = -1;
            _done = 0;
          }),
          style: TextStyle(fontFamily: 'monospace', fontSize: 14, color: kod.ink),
          decoration: InputDecoration(
            labelText: l.pgPrecOwn,
            isDense: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            errorText: _choice < 0 && _own.text.trim().isNotEmpty && parsed == null ? l.pgPrecInvalid : null,
          ),
        ),
        if (parsed != null) ...[
          const SizedBox(height: 12),
          shown(),
          const SizedBox(height: 6),
          if (stoppedByZero)
            _verdict(l.pgPrecDivZero, good: false)
          else if (done < parsed.order.length)
            Text(
              _why(l, parsed.reasonFor(done)),
              style: TextStyle(fontSize: 13, color: kod.inkMuted, fontWeight: FontWeight.w600),
            )
          else
            Text(
              l.pgPrecDone(parsed.value!),
              style: TextStyle(fontSize: 14, color: kod.success, fontWeight: FontWeight.w800),
            ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              OutlinedButton.icon(
                onPressed: done > 0 ? () => setState(() => _done = 0) : null,
                icon: const Icon(Icons.restart_alt_rounded, size: 18),
                label: Text(l.traceRestart),
              ),
              OutlinedButton.icon(
                onPressed: done > 0 ? () => setState(() => _done = done - 1) : null,
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: Text(l.traceBack),
              ),
              FilledButton.icon(
                onPressed: done < total && !stoppedByZero ? () => setState(() => _done = done + 1) : null,
                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                label: Text(l.traceNext),
                style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l.pgPrecTree.toUpperCase(),
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1, color: kod.inkMuted),
          ),
          const SizedBox(height: 6),
          ExcludeSemantics(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: _tree(parsed, parsed.root, parsed.order.take(done).toSet(), done < parsed.order.length ? parsed.order[done] : null),
            ),
          ),
        ],
      ],
    );
  }

  Widget _tree(ParsedExpr p, ExprNode n, Set<ExprNode> finished, ExprNode? next) {
    if (n.isNumber) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: kod.ink.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(6)),
        child: Text(
          '${n.value}',
          style: TextStyle(fontFamily: 'monospace', fontSize: 13, fontWeight: FontWeight.w700, color: kod.ink),
        ),
      );
    }
    final isDone = finished.contains(n);
    final isNext = identical(n, next);
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: isNext ? kod.accent.withValues(alpha: 0.14) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isNext ? kod.accent : kod.ink.withValues(alpha: 0.2), width: isNext ? 1.8 : 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                n.op == 'neg' ? '−' : n.op!,
                style: TextStyle(fontFamily: 'monospace', fontSize: 14, fontWeight: FontWeight.w800, color: kod.accent),
              ),
              if (isDone) ...[
                const SizedBox(width: 6),
                Text(
                  '= ${p.results[n]}',
                  style: TextStyle(fontFamily: 'monospace', fontSize: 13, fontWeight: FontWeight.w700, color: kod.success),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, k) in n.kids.indexed) ...[if (i > 0) const SizedBox(width: 6), _tree(p, k, finished, next)],
            ],
          ),
        ],
      ),
    );
  }
}

// ── Struct layout ──────────────────────────────────────────────────────

class LessonStructLayout extends StatefulWidget {
  final StructLayoutBlock block;
  const LessonStructLayout(this.block, {super.key});

  @override
  State<LessonStructLayout> createState() => _LessonStructLayoutState();
}

class _LessonStructLayoutState extends State<LessonStructLayout> {
  late final List<StructField> _fields = [...widget.block.fields];
  bool _running = false;
  bool? _realSame;
  bool _ranOk = true;

  static const _colors = [
    Color(0xFFF97316),
    Color(0xFF3B82F6),
    Color(0xFF10B981),
    Color(0xFFA855F7),
    Color(0xFFEAB308),
    Color(0xFFEC4899),
    Color(0xFF06B6D4),
    Color(0xFF84CC16),
  ];

  List<(String, String)> get _pairs => [for (final f in _fields) (f.type, f.name)];

  void _move(int i, int delta) => setState(() {
    final f = _fields.removeAt(i);
    _fields.insert(i + delta, f);
    _realSame = null;
  });

  Future<void> _check(StructLayout layout) async {
    setState(() {
      _running = true;
      _realSame = null;
    });
    final out = await _realRun(context, StructLayout.program(widget.block.name, _pairs));
    if (!mounted) return;
    final expected = [for (final f in layout.fields) '${f.offset}', '${layout.size}'].join('\n');
    setState(() {
      _running = false;
      _ranOk = out != null;
      _realSame = out == null ? null : out.trim() == expected;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final layout = StructLayout.of(_pairs);
    final colorOf = {for (final f in _fields) f.name: _colors[widget.block.fields.indexWhere((o) => o.name == f.name) % _colors.length]};
    final bytes = layout.bytes;
    return _Panel(
      icon: Icons.view_module_rounded,
      title: l.pgStructTitle,
      children: [
        Text(
          l.pgStructHint,
          style: TextStyle(fontSize: 13, color: kod.inkMuted, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        for (final (i, f) in layout.fields.indexed)
          Semantics(
            container: true,
            label: '${StructLayout.declaration(f.type, f.name)} ${l.memAddress('${f.offset}')}, ${l.memBytes(f.size)}',
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(color: colorOf[f.name], borderRadius: BorderRadius.circular(3)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ExcludeSemantics(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: StructLayout.declaration(f.type, f.name),
                            style: TextStyle(fontFamily: 'monospace', fontSize: 13.5, fontWeight: FontWeight.w700, color: kod.ink),
                          ),
                          TextSpan(
                            text: '   ${f.offset} · ${l.memBytes(f.size)}',
                            style: TextStyle(fontFamily: 'monospace', fontSize: 12, color: kod.inkMuted),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l.pgMoveUp(f.name),
                  onPressed: i > 0 ? () => _move(i, -1) : null,
                  icon: const Icon(Icons.arrow_upward_rounded, size: 18),
                  visualDensity: VisualDensity.compact,
                ),
                IconButton(
                  tooltip: l.pgMoveDown(f.name),
                  onPressed: i < _fields.length - 1 ? () => _move(i, 1) : null,
                  icon: const Icon(Icons.arrow_downward_rounded, size: 18),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),
        const SizedBox(height: 10),
        ExcludeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var row = 0; row < bytes.length; row += 8)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 30,
                      child: Text(
                        '$row',
                        textAlign: TextAlign.right,
                        style: TextStyle(fontFamily: 'monospace', fontSize: 10.5, color: kod.inkMuted),
                      ),
                    ),
                    const SizedBox(width: 6),
                    for (var b = row; b < row + 8 && b < bytes.length; b++)
                      Container(
                        width: 22,
                        height: 22,
                        margin: const EdgeInsets.only(right: 2),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: bytes[b] == null ? Colors.transparent : colorOf[bytes[b]!.name]!.withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: bytes[b] == null ? kod.ink.withValues(alpha: 0.3) : Colors.transparent),
                        ),
                        child: bytes[b] == null
                            ? Text(
                                '·',
                                style: TextStyle(color: kod.inkMuted, fontWeight: FontWeight.w800),
                              )
                            : null,
                      ),
                  ],
                ),
              const SizedBox(height: 2),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Semantics(
          liveRegion: true,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: l.pgStructSize(widget.block.name, layout.size),
                  style: TextStyle(fontFamily: 'monospace', fontSize: 14, fontWeight: FontWeight.w800, color: kod.ink),
                ),
                TextSpan(
                  text: '   ${l.pgStructPadding(layout.padding)} (·)',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: layout.padding > 0 ? const Color(0xFFF59E0B) : kod.inkMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: _running ? null : () => _check(layout),
            icon: _running
                ? SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: kod.accent))
                : const Icon(Icons.play_arrow_rounded, size: 18),
            label: Text(l.pgRealRun),
            style: OutlinedButton.styleFrom(foregroundColor: kod.accent),
          ),
        ),
        if (!_ranOk) _verdict(l.pgRealUnavailable, good: false),
        if (_realSame == true) _verdict(l.pgStructReal(layout.size), good: true),
        if (_realSame == false) _verdict(l.pgStructRealDiff, good: false),
      ],
    );
  }
}
