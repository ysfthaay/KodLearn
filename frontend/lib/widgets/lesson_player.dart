import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/error_help.dart';
import '../data/lessons.dart';
import '../data/practice.dart';
import '../data/problems.dart';
import '../l10n/languages.dart';
import '../logic/mistakes.dart';
import '../services/insights.dart';
import '../services/mistake_store.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import 'c_syntax.dart';
import 'lesson_checks.dart';
import 'lesson_koda.dart';
import 'lesson_parsons.dart';
import 'lesson_playgrounds.dart';
import 'lesson_runnable.dart';
import 'lesson_simpler.dart';
import 'lesson_trace.dart';
import 'practice_more.dart';
import 'lesson_text.dart';
import '../services/speech.dart';
import 'read_aloud.dart';
import 'tap_target.dart';

/// What the server said when the learner finished a lesson.
class LessonCompletion {
  /// True the first time this lesson is finished (points awarded now).
  final bool newlyCompleted;
  final int points;
  const LessonCompletion({required this.newlyCompleted, required this.points});
}

/// Plays a lesson card by card (docs/lessons-plan.md, Phase 0).
///
/// One idea per card, progress dots, Back/Next by button, ←/→ keys or a
/// swipe. Nothing moves on its own; with reduced motion cards simply swap.
/// After the last card comes a "lesson complete" card; [onFinished] asks
/// the server for the points and its answer is shown there. The learner can
/// move between cards freely, but the lesson counts as finished only once
/// every exercise was tried at least once (right or not); until then the
/// last card lists what's left, with a way back to each.
class LessonPlayer extends StatefulWidget {
  final String topicId;
  final Lesson lesson;
  final int initialCard;

  /// A card a link asked for (`/context/<topic>?card=n`). When it changes
  /// while the lesson is open (a link into the same lesson, such as the
  /// compiler error help's), the player jumps there.
  final int? linkedCard;
  final ValueChanged<int>? onCardChanged;
  final Future<LessonCompletion?> Function()? onFinished;
  final VoidCallback? onPractice;

  /// Opens a practice problem (the lesson's `practice` list); without it the
  /// finished card offers [onPractice] (the dashboard).
  final void Function(String problemId)? onPracticeProblem;

  const LessonPlayer({
    super.key,
    required this.topicId,
    required this.lesson,
    this.initialCard = 0,
    this.linkedCard,
    this.onCardChanged,
    this.onFinished,
    this.onPractice,
    this.onPracticeProblem,
  });

  @override
  State<LessonPlayer> createState() => _LessonPlayerState();
}

class _LessonPlayerState extends State<LessonPlayer> {
  late int _index;
  bool _finishing = false;
  LessonCompletion? _completion;

  /// Code the learner changed, kept while the lesson is open.
  final LessonEdits _edits = {};

  /// Koda conversations per card (and per "In your own words" block).
  final Map<String, LessonKodaThread> _threads = {};
  LessonKodaThread _thread(String key) => _threads.putIfAbsent(key, LessonKodaThread.new);

  /// Exercises tried so far, as "card:block".
  final Set<String> _tried = {};
  void _markTried(String key) {
    if (mounted && _tried.add(key)) setState(() {});
  }

  // The mistakes notebook (docs/next-steps-plan.md, Phase 2): only the first
  // answer to each question in this visit counts, like in the review deck.
  final _answered = <String>{};
  final _challengeMisses = <String, int>{};

  void _noteAnswer(int card, int block, LessonBlock b, bool right) {
    if (!_answered.add('$card:$block')) return;
    _count(card, right ? 'right' : 'wrong');
    if (right) return;
    final type = mistakeTypeOf(b);
    if (type != null) MistakeStoreScope.recorderOf(context)?.card(widget.topicId, card, block, type);
  }

  /// A challenge goes in the notebook after three runs that don't pass.
  void _noteChallengeRun(int card, int block, bool passed) {
    final key = '$card:$block';
    if (passed || _answered.contains(key)) return;
    final misses = (_challengeMisses[key] ?? 0) + 1;
    _challengeMisses[key] = misses;
    if (misses >= 3) {
      _answered.add(key);
      MistakeStoreScope.recorderOf(context)?.card(widget.topicId, card, block, MistakeType.challenge);
    }
  }

  /// "One more" under an exercise with verified variations (Phase 4),
  /// once it's been tried. The Column is always there when there are
  /// variations, so the exercise keeps its state when the button appears.
  Widget _withPractice(int c, int i, Widget block) {
    final more = practiceFor(widget.topicId, c, i);
    if (more.isEmpty) return block;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        block,
        if (_tried.contains('$c:$i')) PracticeMore(key: ValueKey('more-$c-$i'), variations: more, build: practiceBlock),
      ],
    );
  }

  void _noteHelp(List<ErrorHelp> help) => MistakeStoreScope.recorderOf(context)?.errors(help);

  /// Blocks the learner has to try before the lesson counts as finished.
  static bool _isExercise(LessonBlock b) =>
      b is RunnableBlock ||
      b is ChallengeBlock ||
      b is PredictBlock ||
      b is QuizBlock ||
      b is FillGapBlock ||
      b is SpotBugBlock ||
      b is TraceBlock ||
      b is ParsonsBlock;

  /// Exercises not tried yet: (card, block).
  List<(int, LessonBlock)> get _left => [
        for (final (c, card) in widget.lesson.cards.indexed)
          for (final (i, b) in card.blocks.indexed)
            if (_isExercise(b) && !_tried.contains('$c:$i')) (c, b),
      ];

  int get _cardCount => widget.lesson.cards.length;
  bool get _atEnd => _index >= _cardCount;

  // Card insights (docs/next-steps-plan.md, Phase 3), only with the
  // learner's yes: kept from the last build, because dispose can't look up.
  InsightsReporter? _insights;
  int? _shownCard;
  DateTime _shownAt = DateTime.now();

  void _count(int card, String event) => _insights?.count(widget.topicId, card, event);

  void _enterCard(int card) {
    if (card >= _cardCount) return;
    _shownCard = card;
    _shownAt = DateTime.now();
    _count(card, 'opened');
  }

  /// Time on the card left, and "skipped" when moving on past exercises
  /// not tried.
  void _leaveCard({bool forward = false}) {
    final card = _shownCard;
    if (card == null) return;
    _shownCard = null;
    _count(card, timeBucket(DateTime.now().difference(_shownAt)));
    final untried = widget.lesson.cards[card].blocks.indexed.any((e) => _isExercise(e.$2) && !_tried.contains('$card:${e.$1}'));
    if (forward && untried) _count(card, 'skipped');
  }

  @override
  void initState() {
    super.initState();
    _index = widget.initialCard.clamp(0, _cardCount - 1);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final share = PreferencesScope.of(context).shareInsights == 'yes';
    final first = _insights == null && _shownCard == null;
    _insights = share ? InsightsScope.of(context) : null;
    if (first && share) _enterCard(_index);
  }

  @override
  void dispose() {
    _leaveCard();
    _insights?.flush();
    super.dispose();
  }

  @override
  void didUpdateWidget(LessonPlayer old) {
    super.didUpdateWidget(old);
    // Saved progress can arrive after the first frame.
    if (old.initialCard != widget.initialCard && _index == old.initialCard.clamp(0, _cardCount - 1)) {
      _index = widget.initialCard.clamp(0, _cardCount - 1);
    }
    final linked = widget.linkedCard;
    if (linked != null && linked != old.linkedCard) {
      _index = linked.clamp(0, _cardCount - 1);
      widget.onCardChanged?.call(_index);
    }
    if (_shownCard != null && _shownCard != _index) {
      _leaveCard();
      _enterCard(_index);
    }
  }

  void _go(int index) {
    if (index < 0 || index > _cardCount || index == _index) return;
    _leaveCard(forward: index > _index);
    _enterCard(index);
    setState(() => _index = index);
    if (index < _cardCount) widget.onCardChanged?.call(index);
    if (index == _cardCount && _left.isEmpty) _finish();
  }

  Future<void> _finish() async {
    if (_finishing || _completion != null || widget.onFinished == null) return;
    setState(() => _finishing = true);
    final result = await widget.onFinished!();
    if (!mounted) return;
    setState(() {
      _finishing = false;
      _completion = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => _go(_index + 1),
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _go(_index - 1),
      },
      child: Focus(
        autofocus: true,
        child: Container(
          decoration: BoxDecoration(
            color: kod.surface.withValues(alpha: 0.94),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: kod.accent.withValues(alpha: 0.22), width: 1.5),
          ),
          padding: const EdgeInsets.fromLTRB(28, 22, 28, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _header(context),
              const SizedBox(height: 18),
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onHorizontalDragEnd: (d) {
                  final v = d.primaryVelocity ?? 0;
                  if (v < -250) _go(_index + 1);
                  if (v > 250) _go(_index - 1);
                },
                child: AnimatedSwitcher(
                  duration: reduceMotion ? Duration.zero : const Duration(milliseconds: 220),
                  switchInCurve: Curves.easeOutCubic,
                  layoutBuilder: (current, previous) => Stack(
                    alignment: Alignment.topLeft,
                    children: [...previous, ?current],
                  ),
                  child: KeyedSubtree(
                    key: ValueKey(_index),
                    child: _atEnd ? _finishedCard(context) : _card(context, widget.lesson.cards[_index]),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              _footer(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    final l = context.l10n;
    final shown = _atEnd ? _cardCount : _index + 1;
    return Row(
      children: [
        Icon(Icons.school_rounded, size: 18, color: kod.accent),
        const SizedBox(width: 8),
        Text(l.lessonTitle, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: kod.accent)),
        const SizedBox(width: 10),
        Semantics(
          label: l.lessonCardLabel(shown, _cardCount),
          excludeSemantics: true,
          child: Text(l.lessonCardOf(shown, _cardCount), style: TextStyle(fontSize: 12, color: kod.inkMuted)),
        ),
        const Spacer(),
        if (!_atEnd)
          ReadAloudButton(
            id: _speechId(_index),
            text: _speechText(widget.lesson.cards[_index]),
            parts: _speechParts(widget.lesson.cards[_index]),
          ),
      ],
    );
  }

  String _speechId(int card) => 'lesson-${widget.topicId}-$card';

  /// What read-aloud says, part by part: the title, then each paragraph and
  /// bullet of text blocks (highlighted while read), then one part for each
  /// other block. The order matches [_card]'s highlight offsets.
  List<String> _speechParts(LessonCard card) => [
        card.title,
        for (final b in card.blocks)
          if (b is TextBlock)
            for (final p in lessonParagraphs(b.text)) plainLessonText(p)
          else
            _speechText(LessonCard(title: '', blocks: [b])).trim(),
      ];

  String _speechText(LessonCard card) => [
        card.title,
        for (final b in card.blocks)
          switch (b) {
            TextBlock(:final text) => plainLessonText(text),
            // Spoken as "(code example)" by the read-aloud cleaner.
            CodeBlock(:final code) || RunnableBlock(:final code) => '```$code```',
            ChallengeBlock(:final goal) => goal,
            PredictBlock(:final code) => '```$code```',
            QuizBlock(:final question, :final options) => [question, ...options.map((o) => o.text)].join('\n'),
            FillGapBlock(:final code) || SpotBugBlock(:final code) => '```$code```',
            ReflectBlock(:final prompt) => prompt,
            SimplerBlock(:final text) => plainLessonText(text),
            TraceBlock(:final code) => '```c\n$code\n```',
            PrintfBenchBlock() || LoopSliderBlock() || IfFlowBlock() || PrecedenceBlock() || StructLayoutBlock() =>
              playgroundSummary(context.l10n, b),
            // Sorted, so the order (the answer) isn't given away.
            ParsonsBlock(:final lines) => '${context.l10n.parsonsTitle}:\n```c\n${(lines.map((x) => x.trim()).toList()..sort()).join('\n')}\n```',
          },
      ].join('\n\n');

  /// The card as plain text for Koda: what the learner sees, code
  /// included, but not quiz answers or fill-the-gap solutions.
  String _contextText(LessonCard card) => [
        for (final b in card.blocks)
          switch (b) {
            TextBlock(:final text) => plainLessonText(text),
            CodeBlock(:final code) || RunnableBlock(:final code) => '```c\n$code\n```',
            ChallengeBlock(:final goal, :final code) => 'Kendin dene: $goal\n```c\n$code\n```',
            PredictBlock(:final code) => 'Tahmin: ```c\n$code\n```',
            QuizBlock(:final question, :final options) => 'Soru: $question (${options.map((o) => o.text).join(' / ')})',
            FillGapBlock(:final code) => 'Boşluk doldurma: ```c\n$code\n```',
            SpotBugBlock(:final code) => 'Hata bulma: ```c\n$code\n```',
            ReflectBlock(:final prompt) => prompt,
            SimplerBlock(:final text) => plainLessonText(text),
            TraceBlock(:final code) => '```c\n$code\n```',
            PrintfBenchBlock() || LoopSliderBlock() || IfFlowBlock() || PrecedenceBlock() || StructLayoutBlock() =>
              playgroundSummary(context.l10n, b),
            // Sorted, so the order (the answer) isn't given away.
            ParsonsBlock(:final lines) => '${context.l10n.parsonsTitle}:\n```c\n${(lines.map((x) => x.trim()).toList()..sort()).join('\n')}\n```',
          },
      ].join('\n\n');

  Widget _card(BuildContext context, LessonCard card) {
    final c = widget.lesson.cards.indexOf(card);
    return CardInsights(
      topicId: widget.topicId,
      card: c,
      child: _readAloudCard(context, card, c),
    );
  }

  Widget _readAloudCard(BuildContext context, LessonCard card, int c) {
    return ValueListenableBuilder<String?>(
      valueListenable: ReadAloudSpeech.speakingId,
      builder: (context, speaking, _) => ValueListenableBuilder<int?>(
        valueListenable: ReadAloudSpeech.speakingPart,
        builder: (context, part, _) => _cardBody(context, card, c, speaking == _speechId(c) ? part : null),
      ),
    );
  }

  Widget _cardBody(BuildContext context, LessonCard card, int c, int? reading) {
    // Part 0 is the title; text blocks take one part per paragraph/bullet,
    // every other block one part.
    final starts = <int>[];
    var next = 1;
    for (final b in card.blocks) {
      starts.add(next);
      next += b is TextBlock ? lessonParagraphs(b.text).length : 1;
    }
    int? partIn(int start, int count) =>
        reading != null && reading >= start && reading < start + count ? reading - start : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Container(
            decoration: reading == 0
                ? BoxDecoration(color: kod.accent.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(6))
                : null,
            child: Text(card.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kod.ink)),
          ),
        ),
        const SizedBox(height: 14),
        for (final (i, b) in card.blocks.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _withPractice(c, i, switch (b) {
              TextBlock(:final text) => LessonText(text, highlight: partIn(starts[i], lessonParagraphs(text).length)),
              CodeBlock(:final code) => LessonCode(code),
              RunnableBlock(:final code) => LessonRunnable(
                  code: code,
                  editKey: '$c:$i',
                  edits: _edits,
                  onTried: () => _markTried('$c:$i'),
                  onHelp: _noteHelp,
                ),
              ChallengeBlock(:final goal, :final code, :final expectedOutput) => LessonRunnable(
                  code: code,
                  editKey: '$c:$i',
                  edits: _edits,
                  goal: LessonGoal(goal: goal, expectedOutput: expectedOutput),
                  onTried: () => _markTried('$c:$i'),
                  onChallengeRun: (passed) => _noteChallengeRun(c, i, passed),
                  onHelp: _noteHelp,
                ),
              final PredictBlock b =>
                LessonPredict(b, onTried: () => _markTried('$c:$i'), onResult: (r) => _noteAnswer(c, i, b, r)),
              final QuizBlock b =>
                LessonQuiz(b, onTried: () => _markTried('$c:$i'), onResult: (r) => _noteAnswer(c, i, b, r)),
              final FillGapBlock b =>
                LessonFillGap(b, onTried: () => _markTried('$c:$i'), onResult: (r) => _noteAnswer(c, i, b, r)),
              final SpotBugBlock b =>
                LessonSpotBug(b, onTried: () => _markTried('$c:$i'), onResult: (r) => _noteAnswer(c, i, b, r)),
              SimplerBlock(:final text) => LessonSimpler(text),
              final TraceBlock b => LessonTrace(b, onTried: () => _markTried('$c:$i')),
              final PrintfBenchBlock b => LessonPrintfBench(b),
              final LoopSliderBlock b => LessonLoopSlider(b),
              final IfFlowBlock b => LessonIfFlow(b),
              final PrecedenceBlock b => LessonPrecedence(b),
              final StructLayoutBlock b => LessonStructLayout(b),
              final ParsonsBlock b => LessonParsons(b, onTried: () => _markTried('$c:$i')),
              ReflectBlock(:final prompt) => LessonReflect(
                  topicId: widget.topicId,
                  cardTitle: card.title,
                  cardText: _contextText(card),
                  prompt: prompt,
                  thread: _thread('$c:$i'),
                ),
            }),
          ),
        // Koda under every card: explain it differently, ask about the code.
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: LessonKodaPanel(
            key: ValueKey('koda-$c'),
            topicId: widget.topicId,
            cardTitle: card.title,
            cardText: _contextText(card),
            hasCode: card.blocks.any((b) => b is! TextBlock && b is! QuizBlock && b is! ReflectBlock && b is! SimplerBlock),
            thread: _thread('$c'),
          ),
        ),
      ],
    );
  }

  /// What's left before the lesson counts as finished, each with a way back.
  Widget _leftCard(BuildContext context, List<(int, LessonBlock)> left) {
    final l = context.l10n;
    String task(LessonBlock b) => switch (b) {
          ChallengeBlock() => l.lessonTaskChallenge,
          PredictBlock() => l.lessonTaskPredict,
          QuizBlock() => l.lessonTaskQuiz,
          FillGapBlock() => l.lessonTaskFillGap,
          SpotBugBlock() => l.lessonTaskSpotBug,
          TraceBlock() => l.lessonTaskTrace,
          ParsonsBlock() => l.lessonTaskParsons,
          _ => l.lessonTaskRun,
        };
    return Semantics(
      liveRegion: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          Icon(Icons.flag_circle_outlined, size: 44, color: kod.accent),
          const SizedBox(height: 12),
          Text(
            l.lessonLeftTitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kod.ink),
          ),
          const SizedBox(height: 6),
          Text(
            l.lessonLeftBody,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: kod.inkMuted,
              fontWeight: FontWeight.w600,
              height: PreferencesScope.readingHeight(context, 1.4),
            ),
          ),
          const SizedBox(height: 16),
          for (final (c, b) in left)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: OutlinedButton.icon(
                onPressed: () => _go(c),
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(l.lessonLeftItem(c + 1, widget.lesson.cards[c].title, task(b))),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: kod.ink,
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  side: BorderSide(color: kod.accent.withValues(alpha: 0.4)),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _finishedCard(BuildContext context) {
    final l = context.l10n;
    final left = _left;
    if (_completion == null && !_finishing && left.isNotEmpty) return _leftCard(context, left);
    final celebration = PreferencesScope.celebrationOf(context);
    final completion = _completion;
    final String? pointsLine = completion == null
        ? null
        : completion.newlyCompleted
            ? l.lessonPointsEarned(completion.points)
            : l.lessonAlreadyDone;
    return Semantics(
      liveRegion: true,
      child: Column(
        children: [
          const SizedBox(height: 8),
          Icon(
            celebration == 'full' ? Icons.celebration_rounded : Icons.check_circle_outline_rounded,
            size: 44,
            color: kod.success,
          ),
          const SizedBox(height: 12),
          Text(
            celebration == 'full' ? '${l.lessonDoneTitle} 🎉' : l.lessonDoneTitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kod.ink),
          ),
          const SizedBox(height: 6),
          if (_finishing)
            SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: kod.accent))
          else if (pointsLine != null)
            Text(pointsLine, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: kod.success)),
          const SizedBox(height: 8),
          Text(
            widget.lesson.practice.isNotEmpty && widget.onPracticeProblem != null ? l.lessonPracticeTitle : l.lessonDoneBody,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: kod.inkMuted, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 18),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              OutlinedButton.icon(
                onPressed: () => _go(0),
                icon: const Icon(Icons.replay_rounded, size: 18),
                label: Text(l.lessonRestart),
                style: OutlinedButton.styleFrom(foregroundColor: kod.accent, side: BorderSide(color: kod.accent.withValues(alpha: 0.4))),
              ),
              if (widget.onPracticeProblem != null)
                for (final id in widget.lesson.practice)
                  if (findProblemById(id) case final problem?)
                    FilledButton.icon(
                      onPressed: () => widget.onPracticeProblem!(id),
                      icon: const Icon(Icons.code_rounded, size: 18),
                      label: Text(problem.title),
                      style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
                    ),
              if (widget.onPractice != null && (widget.onPracticeProblem == null || widget.lesson.practice.isEmpty))
                FilledButton.icon(
                  onPressed: widget.onPractice,
                  icon: const Icon(Icons.code_rounded, size: 18),
                  label: Text(l.lessonToProblems),
                  style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _footer(BuildContext context) {
    final l = context.l10n;
    final last = _index == _cardCount - 1;
    final prev = _navButton(
      label: l.lessonPrev,
      icon: Icons.arrow_back_rounded,
      filled: false,
      onPressed: _index > 0 ? () => _go(_index - 1) : null,
    );
    final next = _atEnd
        ? null
        : _navButton(
            label: last ? l.lessonFinish : l.lessonNext,
            icon: last ? Icons.check_rounded : Icons.arrow_forward_rounded,
            filled: true,
            onPressed: () => _go(_index + 1),
          );
    return LayoutBuilder(
      builder: (context, c) {
        final scale = MediaQuery.textScalerOf(context).scale(1);
        // Side by side when there's room; on phones and with large text the
        // dots go on top and the buttons share the row below.
        final narrow = c.maxWidth < 560 * scale;
        return Column(
          children: [
            if (narrow) ...[
              _dots(context),
              const SizedBox(height: 10),
              Row(children: [
                Expanded(child: prev),
                const SizedBox(width: 10),
                Expanded(child: next ?? const SizedBox.shrink()),
              ]),
            ] else
              Row(children: [
                prev,
                Expanded(child: _dots(context)),
                next ?? const SizedBox(width: 48),
              ]),
            const SizedBox(height: 10),
            ExcludeSemantics(
              child: Text(l.lessonKeysHint, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: kod.inkMuted)),
            ),
          ],
        );
      },
    );
  }

  /// A Back/Next button whose label shrinks with an ellipsis instead of
  /// overflowing (long German labels, large text).
  Widget _navButton({required String label, required IconData icon, required bool filled, VoidCallback? onPressed}) {
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 6),
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis, maxLines: 1)),
      ],
    );
    return filled
        ? FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
            child: content,
          )
        : OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(foregroundColor: kod.ink, side: BorderSide(color: kod.ink.withValues(alpha: 0.18))),
            child: content,
          );
  }

  Widget _dots(BuildContext context) {
    final l = context.l10n;
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        for (var i = 0; i < _cardCount; i++)
          KodTapTarget(
            label: l.lessonGoToCard(i + 1),
            borderRadius: BorderRadius.circular(12),
            onTap: () => _go(i),
            child: SizedBox(
              width: 22,
              height: 24,
              child: Center(
                child: Container(
                  width: i == _index ? 12 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i <= _index || _atEnd ? kod.accent : kod.ink.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// A read-only C example on the code background, highlighted, scrolling
/// sideways when a line is long.
class LessonCode extends StatelessWidget {
  final String code;
  const LessonCode(this.code, {super.key});

  @override
  Widget build(BuildContext context) {
    final base = TextStyle(fontFamily: 'monospace', fontSize: 13.5, height: 1.55, color: Colors.white.withValues(alpha: 0.92));
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(14)),
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SelectableText.rich(highlightC(code, base)),
      ),
    );
  }
}
