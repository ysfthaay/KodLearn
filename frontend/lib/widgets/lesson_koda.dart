import 'package:flutter/material.dart';

import '../l10n/languages.dart';
import '../services/lesson_koda.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import 'lesson_text.dart';
import '../services/insights.dart';

/// Koda's conversation about one card, kept by the player while the lesson
/// is open so leaving the card doesn't lose it.
class LessonKodaThread {
  final List<KodaTurn> turns = [];
  bool open = false;
}

/// "Explain it differently" and "Ask about this example" under a card,
/// with the replies and a question box (docs/lessons-plan.md, Phase 4).
class LessonKodaPanel extends StatefulWidget {
  final String topicId;
  final String cardTitle;
  final String cardText;
  final bool hasCode;
  final LessonKodaThread thread;

  const LessonKodaPanel({
    super.key,
    required this.topicId,
    required this.cardTitle,
    required this.cardText,
    required this.hasCode,
    required this.thread,
  });

  @override
  State<LessonKodaPanel> createState() => _LessonKodaPanelState();
}

class _LessonKodaPanelState extends State<LessonKodaPanel> {
  final _question = TextEditingController();
  bool _waiting = false;
  bool _asking = false;

  LessonKodaThread get _t => widget.thread;

  @override
  void dispose() {
    _question.dispose();
    super.dispose();
  }

  Future<void> _send(String mode, {String question = ''}) async {
    final l = context.l10n;
    final call = LessonKodaScope.of(context);
    CardInsights.note(context, mode == 'explain' ? 'explain' : 'ask');
    setState(() {
      _t.open = true;
      _waiting = true;
      _t.turns.add(KodaTurn(fromLearner: true, text: mode == 'explain' ? l.lessonKodaExplain : question));
    });
    final reply = await call(LessonKodaRequest(
      topicId: widget.topicId,
      mode: mode,
      cardTitle: widget.cardTitle,
      cardText: widget.cardText,
      question: question,
      history: _t.turns.sublist(0, _t.turns.length - 1),
    ));
    if (!mounted) return;
    setState(() {
      _waiting = false;
      _t.turns.add(KodaTurn(fromLearner: false, text: reply ?? l.lessonKodaUnavailable));
    });
  }

  void _ask() {
    final q = _question.text.trim();
    if (q.isEmpty || _waiting) return;
    _question.clear();
    _send('ask', question: q);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(spacing: 8, runSpacing: 6, children: [
          OutlinedButton.icon(
            onPressed: _waiting ? null : () => _send('explain'),
            icon: const Icon(Icons.auto_awesome_rounded, size: 16),
            label: Text(l.lessonKodaExplain),
            style: _buttonStyle(),
          ),
          if (widget.hasCode)
            OutlinedButton.icon(
              onPressed: _waiting ? null : () => setState(() {
                _t.open = true;
                _asking = true;
              }),
              icon: const Icon(Icons.chat_bubble_outline_rounded, size: 16),
              label: Text(l.lessonKodaAsk),
              style: _buttonStyle(),
            ),
          if (_t.open)
            TextButton(
              onPressed: () => setState(() {
                _t.open = false;
                _asking = false;
              }),
              style: TextButton.styleFrom(foregroundColor: kod.inkMuted, visualDensity: VisualDensity.compact),
              child: Text(l.lessonKodaHide),
            ),
        ]),
        if (_t.open) ...[
          const SizedBox(height: 10),
          KodaReplies(turns: _t.turns, waiting: _waiting),
          if (_asking || _t.turns.any((t) => t.fromLearner && t.text != l.lessonKodaExplain))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(children: [
                Expanded(
                  child: TextField(
                    controller: _question,
                    autofocus: _asking,
                    onSubmitted: (_) => _ask(),
                    maxLength: 600,
                    decoration: InputDecoration(
                      hintText: l.lessonKodaAskHint,
                      isDense: true,
                      counterText: '',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: _waiting ? null : _ask,
                  tooltip: l.send,
                  icon: const Icon(Icons.send_rounded, size: 18),
                  style: IconButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
                ),
              ]),
            ),
        ],
      ],
    );
  }

  ButtonStyle _buttonStyle() => OutlinedButton.styleFrom(
        foregroundColor: kod.accent,
        side: BorderSide(color: kod.accent.withValues(alpha: 0.35)),
        visualDensity: VisualDensity.compact,
      );
}

/// The learner's messages and Koda's replies, plus "Koda is thinking…".
class KodaReplies extends StatelessWidget {
  final List<KodaTurn> turns;
  final bool waiting;
  const KodaReplies({super.key, required this.turns, required this.waiting});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Semantics(
      liveRegion: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final t in turns)
            Align(
              alignment: t.fromLearner ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                constraints: const BoxConstraints(maxWidth: 620),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: t.fromLearner ? kod.accent.withValues(alpha: 0.12) : kod.surfaceTint,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: t.fromLearner
                    ? Text(t.text, style: TextStyle(fontSize: 14, color: kod.ink, height: PreferencesScope.readingHeight(context, 1.45)))
                    : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        ExcludeSemantics(
                          child: Container(
                            width: 22,
                            height: 22,
                            margin: const EdgeInsets.only(right: 8, top: 2),
                            decoration: BoxDecoration(color: kod.accent, borderRadius: BorderRadius.circular(7)),
                            child: Center(child: Text('K', style: TextStyle(color: kod.onAccent, fontWeight: FontWeight.w800, fontSize: 12))),
                          ),
                        ),
                        Expanded(child: LessonText(t.text)),
                      ]),
              ),
            ),
          if (waiting)
            Row(children: [
              SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: kod.accent)),
              const SizedBox(width: 8),
              Text(l.kodaThinking, style: TextStyle(fontSize: 13, color: kod.inkMuted)),
            ]),
        ],
      ),
    );
  }
}

/// "In your own words": a sentence or two from the learner, friendly
/// feedback from Koda, never a grade.
class LessonReflect extends StatefulWidget {
  final String topicId;
  final String cardTitle;
  final String cardText;
  final String prompt;
  final LessonKodaThread thread;

  const LessonReflect({
    super.key,
    required this.topicId,
    required this.cardTitle,
    required this.cardText,
    required this.prompt,
    required this.thread,
  });

  @override
  State<LessonReflect> createState() => _LessonReflectState();
}

class _LessonReflectState extends State<LessonReflect> {
  final _answer = TextEditingController();
  bool _waiting = false;

  @override
  void dispose() {
    _answer.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _answer.text.trim();
    if (text.isEmpty || _waiting) return;
    final l = context.l10n;
    final call = LessonKodaScope.of(context);
    setState(() {
      _waiting = true;
      widget.thread.turns.add(KodaTurn(fromLearner: true, text: text));
    });
    _answer.clear();
    final reply = await call(LessonKodaRequest(
      topicId: widget.topicId,
      mode: 'check',
      cardTitle: widget.cardTitle,
      cardText: widget.cardText,
      prompt: widget.prompt,
      answer: text,
      history: widget.thread.turns.sublist(0, widget.thread.turns.length - 1),
    ));
    if (!mounted) return;
    setState(() {
      _waiting = false;
      widget.thread.turns.add(KodaTurn(fromLearner: false, text: reply ?? l.lessonKodaUnavailable));
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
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
          Row(children: [
            Icon(Icons.record_voice_over_rounded, size: 16, color: kod.accent),
            const SizedBox(width: 6),
            Flexible(
              child: Semantics(
                header: true,
                child: Text(l.reflectTitle, style: TextStyle(color: kod.accent, fontWeight: FontWeight.w800, fontSize: 13)),
              ),
            ),
          ]),
          const SizedBox(height: 8),
          Text.rich(inlineSpans(
            widget.prompt,
            TextStyle(fontSize: 14.5, color: kod.ink, fontWeight: FontWeight.w600, height: PreferencesScope.readingHeight(context, 1.4)),
          )),
          const SizedBox(height: 10),
          if (widget.thread.turns.isNotEmpty) KodaReplies(turns: widget.thread.turns, waiting: false),
          TextField(
            controller: _answer,
            minLines: 2,
            maxLines: 5,
            maxLength: 600,
            decoration: InputDecoration(
              hintText: l.reflectHint,
              counterText: '',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(spacing: 10, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
            FilledButton.icon(
              onPressed: _waiting ? null : _send,
              icon: _waiting
                  ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.send_rounded, size: 18),
              label: Text(l.reflectSend),
              style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
            ),
            if (_waiting) Text(l.kodaThinking, style: TextStyle(fontSize: 13, color: kod.inkMuted)),
          ]),
        ],
      ),
    );
  }
}
