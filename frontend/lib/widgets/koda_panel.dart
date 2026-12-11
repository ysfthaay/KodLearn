import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/languages.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import 'koda_avatar.dart';
import 'koda_stage.dart';
import 'read_aloud.dart';
import 'tap_target.dart';

/// One line of the conversation with Koda.
class KodaLine {
  final bool fromLearner;
  final String text;

  /// A hint: shown with a bulb and this label ("Hint 2 of 4").
  final String? hintLabel;

  /// Shown under the line once it's fully written (the "next hint" button).
  final Widget? footer;
  const KodaLine({required this.fromLearner, required this.text, this.hintLabel, this.footer});
}

/// The editor's Koda panel: Koda stands at the bottom, alive, and talks in
/// a speech bubble above; the whole conversation happens inside the bubble.
/// A new answer is written out as Koda says it (all at once with reduced
/// motion).
class KodaPanel extends StatefulWidget {
  final List<KodaLine> lines;
  final bool thinking;
  final KodaMood mood;
  final TextEditingController input;
  final ScrollController scroll;
  final VoidCallback onSend;
  final VoidCallback onHide;
  const KodaPanel({
    super.key,
    required this.lines,
    required this.thinking,
    required this.mood,
    required this.input,
    required this.scroll,
    required this.onSend,
    required this.onHide,
  });

  @override
  State<KodaPanel> createState() => _KodaPanelState();
}

class _KodaPanelState extends State<KodaPanel> {
  /// The line being written out (-1: the greeting), and how much of it.
  int? _writing;
  var _shown = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Say hello when there's nothing yet.
    if (widget.lines.isEmpty) WidgetsBinding.instance.addPostFrameCallback((_) => _write(-1));
  }

  @override
  void didUpdateWidget(KodaPanel old) {
    super.didUpdateWidget(old);
    if (widget.lines.length > old.lines.length && !widget.lines.last.fromLearner) {
      _write(widget.lines.length - 1);
    } else if (widget.lines.length > old.lines.length) {
      _finish();
      _toBottom();
    }
  }

  String _textOf(int i) => i < 0 ? context.l10n.kodaEmpty : widget.lines[i].text;

  void _write(int index) {
    _timer?.cancel();
    if (!mounted) return;
    final text = _textOf(index);
    if (PreferencesScope.reduceMotionOf(context) || text.isEmpty) {
      setState(() => _writing = null);
      _toBottom();
      return;
    }
    // About 45 characters a second, but never longer than ~5 seconds.
    final step = (text.length / 150).ceil().clamp(1, 1 << 20);
    setState(() {
      _writing = index;
      _shown = 0;
    });
    _timer = Timer.periodic(const Duration(milliseconds: 33), (t) {
      if (!mounted) return t.cancel();
      setState(() => _shown += step);
      if (_shown >= text.length) _finish();
      _toBottom();
    });
  }

  void _finish() {
    _timer?.cancel();
    _timer = null;
    if (mounted && _writing != null) setState(() => _writing = null);
  }

  void _toBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final s = widget.scroll;
      if (s.hasClients) s.jumpTo(s.position.maxScrollExtent);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _visible(int i) {
    final text = _textOf(i);
    return _writing == i ? text.substring(0, _shown.clamp(0, text.length)) : text;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final talking = _writing != null;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 6, 4),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Koda', style: TextStyle(fontWeight: FontWeight.bold, color: kod.ink, fontSize: 14)),
                    Text(l.kodaSubtitle, style: TextStyle(color: kod.inkMuted, fontSize: 11)),
                  ],
                ),
              ),
              IconButton(
                tooltip: l.kodaHide,
                onPressed: widget.onHide,
                icon: const Icon(Icons.keyboard_double_arrow_right_rounded, size: 20),
                color: kod.inkMuted,
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
            child: _SpeechBubble(
              child: Semantics(
                liveRegion: true,
                child: ListView(
                  controller: widget.scroll,
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
                  children: [
                    if (widget.lines.isEmpty) _kodaLine(context, -1, null),
                    for (final (i, line) in widget.lines.indexed)
                      line.fromLearner ? _learnerLine(line) : _kodaLine(context, i, line),
                    if (widget.thinking) _ThinkingDots(text: l.kodaThinking),
                  ],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 2, bottom: 4),
          child: KodaStage(mood: widget.mood, talking: talking, size: 132),
        ),
        _inputRow(context),
      ],
    );
  }

  Widget _learnerLine(KodaLine line) => Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: const EdgeInsets.only(bottom: 10, left: 36),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: kod.accent,
            borderRadius: BorderRadius.circular(14).copyWith(bottomRight: const Radius.circular(4)),
          ),
          child: Text(line.text, style: TextStyle(color: kod.onAccent, fontSize: 13, height: PreferencesScope.readingHeight(context, 1.45))),
        ),
      );

  Widget _kodaLine(BuildContext context, int i, KodaLine? line) {
    final writing = _writing == i;
    final style = TextStyle(color: kod.ink, fontSize: 13.5, height: PreferencesScope.readingHeight(context, 1.5));
    final text = Text(_visible(i), style: style);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (line?.hintLabel != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(children: [
                Icon(Icons.lightbulb_rounded, color: kod.accent, size: 15),
                const SizedBox(width: 6),
                Text(line!.hintLabel!, style: TextStyle(color: kod.accent, fontSize: 11, fontWeight: FontWeight.w700)),
              ]),
            ),
          text,
          if (!writing) ...[
            if (line?.footer != null) line!.footer!,
            // Everything Koda says can be read aloud, the greeting too.
            ReadAloudButton(id: i < 0 ? 'chat-hello' : 'chat-$i', text: _textOf(i)),
          ],
        ],
      ),
    );
  }

  Widget _inputRow(BuildContext context) {
    final l = context.l10n;
    OutlineInputBorder border(Color c, [double w = 1]) =>
        OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: c, width: w));
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: kod.accent.withValues(alpha: 0.12)))),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: widget.input,
              style: TextStyle(fontSize: 13, color: kod.ink),
              decoration: InputDecoration(
                hintText: l.kodaInputHint,
                hintStyle: TextStyle(color: kod.inkMuted, fontSize: 13),
                filled: true,
                fillColor: kod.bg,
                border: border(kod.accent.withValues(alpha: 0.2)),
                enabledBorder: border(kod.accent.withValues(alpha: 0.2)),
                focusedBorder: border(kod.accent, 1.5),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              ),
              onSubmitted: (_) => widget.onSend(),
            ),
          ),
          const SizedBox(width: 8),
          KodTapTarget(
            label: l.send,
            onTap: widget.thinking ? null : widget.onSend,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [kod.accent, kod.accentLight], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.send_rounded, color: kod.onAccent, size: 16),
            ),
          ),
        ],
      ),
    );
  }
}

/// A rounded bubble whose tail points down at Koda.
class _SpeechBubble extends StatelessWidget {
  final Widget child;
  const _SpeechBubble({required this.child});

  @override
  Widget build(BuildContext context) {
    final fill = kod.surface;
    final edge = kod.accent.withValues(alpha: 0.28);
    return Column(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: fill,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: edge, width: 1.2),
              boxShadow: [BoxShadow(color: kod.ink.withValues(alpha: 0.06), blurRadius: 14, offset: const Offset(0, 4))],
            ),
            clipBehavior: Clip.antiAlias,
            child: child,
          ),
        ),
        // The tail, drawn over the bubble's bottom edge.
        Transform.translate(
          offset: const Offset(0, -1.2),
          child: CustomPaint(size: const Size(26, 13), painter: _TailPainter(fill, edge)),
        ),
      ],
    );
  }
}

class _TailPainter extends CustomPainter {
  final Color fill, edge;
  const _TailPainter(this.fill, this.edge);

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(size.width * 0.45, size.height * 0.2, size.width * 0.5, size.height)
      ..quadraticBezierTo(size.width * 0.55, size.height * 0.2, size.width, 0)
      ..close();
    canvas.drawPath(path, Paint()..color = fill);
    final outline = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(size.width * 0.45, size.height * 0.2, size.width * 0.5, size.height)
      ..quadraticBezierTo(size.width * 0.55, size.height * 0.2, size.width, 0);
    canvas.drawPath(outline, Paint()
      ..color = edge
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2);
  }

  @override
  bool shouldRepaint(_TailPainter old) => old.fill != fill || old.edge != edge;
}

/// "Koda is thinking…" with dots that come and go (still with reduced motion).
class _ThinkingDots extends StatefulWidget {
  final String text;
  const _ThinkingDots({required this.text});

  @override
  State<_ThinkingDots> createState() => _ThinkingDotsState();
}

class _ThinkingDotsState extends State<_ThinkingDots> {
  Timer? _timer;
  var _n = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_timer == null && !PreferencesScope.reduceMotionOf(context)) {
      _timer = Timer.periodic(const Duration(milliseconds: 380), (_) => setState(() => _n = (_n + 1) % 4));
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = widget.text.replaceAll(RegExp(r'[.…]+$'), '');
    final dots = _timer == null ? '…' : '.' * _n;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text('$base$dots', style: TextStyle(color: kod.inkMuted, fontSize: 13, fontStyle: FontStyle.italic)),
    );
  }
}
