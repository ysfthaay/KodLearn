import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/course_content.dart';
import '../data/lessons.dart';
import '../data/practice.dart';
import '../l10n/languages.dart';
import '../logic/mistakes.dart';
import '../logic/review_deck.dart';
import '../services/mistake_store.dart';
import '../state/preferences.dart';
import '../services/review_store.dart';
import '../theme/kod_palette.dart';
import '../widgets/kodlearn_page.dart';
import '../widgets/lesson_checks.dart';

/// The review deck (docs/lessons-plan.md, Phase 10): up to five due cards
/// from finished lessons, one at a time. The first answer to a card counts;
/// skipping is always fine and changes nothing. No score at the end.
class ReviewPage extends StatefulWidget {
  /// For tests: "today".
  final DateTime? today;
  const ReviewPage({super.key, this.today});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  List<ReviewItem>? _items;
  Map<String, ReviewEntry> _deck = {};
  int _index = 0;

  /// The first answer to the current card, once given.
  bool? _result;

  DateTime get _today => widget.today ?? DateTime.now();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_items == null) _load();
  }

  Future<void> _load() async {
    final useNotebook = PreferencesScope.of(context).mistakeNotebook;
    final notebook = MistakeStoreScope.storeOf(context).store;
    final (:finished, :deck) = await ReviewStoreScope.of(context).load();
    // The mistakes notebook adds its questions (Phase 2 of
    // docs/next-steps-plan.md), first.
    final mistakes = useNotebook ? await notebook.load() : const <String, MistakeEntry>{};
    if (!mounted) return;
    setState(() {
      _deck = deck;
      _items = dueItems(deckItems(finished, mistakes), deck, _today);
    });
  }

  Future<void> _next() async {
    final item = _items![_index];
    if (_result != null) {
      final entry = nextEntry(_deck[item.id], right: _result!, today: _today);
      _deck[item.id] = entry;
      await ReviewStoreScope.of(context).save(item.id, entry);
    }
    if (!mounted) return;
    setState(() {
      _index++;
      _result = null;
    });
  }

  void _skip() => setState(() {
    _index++;
    _result = null;
  });

  void _answered(bool right) {
    if (_result == null) setState(() => _result = right);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final items = _items;
    return KodPageLayout(
      banner: PageBanner(
        leading: const BannerIconTile(icon: Icons.replay_rounded),
        title: l.reviewTitle,
        subtitle: l.reviewSubtitle,
        actions: [
          BannerButton(icon: Icons.menu_book_rounded, label: l.mistakesLink, onPressed: () => context.go('/mistakes')),
        ],
      ),
      panel: (scrollable) => ContentPanel(
        title: l.reviewTitle,
        subtitle: l.reviewSubtitle,
        scrollable: scrollable,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (items == null)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: CircularProgressIndicator(color: kod.accent),
                ),
              )
            else if (items.isEmpty || _index >= items.length)
              _end(context, items.isEmpty ? l.reviewNothing : l.reviewDone)
            else
              _card(context, items[_index]),
          ],
        ),
      ),
      right: const [],
    );
  }

  Widget _end(BuildContext context, String text) {
    final l = context.l10n;
    return Semantics(
      liveRegion: true,
      child: Column(
        children: [
          const SizedBox(height: 8),
          Icon(Icons.check_circle_outline_rounded, size: 40, color: kod.success),
          const SizedBox(height: 10),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: kod.ink),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => context.go('/dashboard'),
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: Text(l.backToDashboard),
            style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, ReviewItem item) {
    final l = context.l10n;
    final topic = findTopicById(item.topicId)?.topic.title ?? item.topicId;
    final key = ValueKey(item.id);
    final shown = reviewVariant(item, _deck[item.id], practiceFor(item.topicId, item.card, reviewBlockIndex(item)));
    final block = switch (shown) {
      final QuizBlock b => LessonQuiz(b, key: key, onResult: _answered),
      final PredictBlock b => LessonPredict(b, key: key, onResult: _answered),
      final FillGapBlock b => LessonFillGap(b, key: key, onResult: _answered),
      _ => const SizedBox.shrink(),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l.reviewFrom(topic, item.lessonCard.title),
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: kod.inkMuted),
              ),
            ),
            TextButton(onPressed: () => context.go('/context/${item.topicId}?card=${item.card}'), child: Text(l.lessonTitle)),
          ],
        ),
        const SizedBox(height: 8),
        block,
        const SizedBox(height: 14),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 10,
          runSpacing: 8,
          children: [
            OutlinedButton(onPressed: _skip, child: Text(l.reviewSkip)),
            FilledButton.icon(
              onPressed: _result == null ? null : _next,
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: Text(l.lessonNext),
              style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
            ),
          ],
        ),
      ],
    );
  }
}

/// The dashboard's gentle "cards to review" row (Phase 10); shown only when
/// something is due and the review deck is on.
class ReviewDueCard extends StatelessWidget {
  final int count;
  final VoidCallback onTap;
  final bool compact;
  const ReviewDueCard({super.key, required this.count, required this.onTap, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Material(
      color: kod.accent.withValues(alpha: 0.06),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: kod.accent.withValues(alpha: 0.25)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              if (!compact) ...[
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(color: kod.accent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
                  child: Icon(Icons.replay_rounded, color: kod.accent, size: 20),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.reviewTitle,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: kod.ink),
                    ),
                    const SizedBox(height: 2),
                    Text(l.reviewReady(count), style: TextStyle(fontSize: 12, color: kod.inkMuted)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (!compact)
                Text(
                  l.reviewStart,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: kod.accent),
                ),
              Icon(Icons.chevron_right_rounded, color: kod.accent),
            ],
          ),
        ),
      ),
    );
  }
}
