import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/course_content.dart';
import '../data/error_help.dart';
import '../data/lessons.dart';
import '../l10n/languages.dart';
import '../logic/mistakes.dart';
import '../services/mistake_store.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import '../widgets/focus_widgets.dart' show formatShortDay;
import '../widgets/kodlearn_page.dart';

/// The mistakes notebook ("Hata defteri", docs/next-steps-plan.md, Phase 2):
/// the learner's own wrong answers, hard challenges and compiler errors,
/// each with the lesson card that helps. Private, calm and countless: no
/// numbers, no red; "Got it" takes an entry out.
class MistakesPage extends StatefulWidget {
  const MistakesPage({super.key});

  @override
  State<MistakesPage> createState() => _MistakesPageState();
}

class _MistakesPageState extends State<MistakesPage> {
  Map<String, MistakeEntry>? _notebook;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_notebook == null) _load();
  }

  Future<void> _load() async {
    final notebook = await MistakeStoreScope.storeOf(context).store.load();
    if (mounted) setState(() => _notebook = notebook);
  }

  void _remove(String id) {
    MistakeStoreScope.storeOf(context).remove(id);
    setState(() => _notebook = {...?_notebook}..remove(id));
  }

  Future<void> _clear() async {
    final l = context.l10n;
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l.mistakesClearConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(l.mistakesClearYes)),
        ],
      ),
    );
    if (yes != true || !mounted) return;
    await MistakeStoreScope.storeOf(context).clear();
    if (mounted) setState(() => _notebook = {});
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final notebook = _notebook;
    final on = PreferencesScope.of(context).mistakeNotebook;
    final recent = (notebook ?? const <String, MistakeEntry>{}).entries.toList()
      ..sort((a, b) => b.value.day.compareTo(a.value.day));
    final errors = [for (final e in recent) if (e.value.type == MistakeType.error) e];
    final cards = [for (final e in recent) if (parseCardMistakeId(e.key) != null) e];
    final inDeck = notebook == null ? const <String>{} : {for (final i in mistakeReviewItems(notebook)) '${i.topicId}#${i.card}'};

    return KodPageLayout(
      banner: PageBanner(
        leading: const BannerIconTile(icon: Icons.menu_book_rounded),
        title: l.mistakesTitle,
        subtitle: l.mistakesSubtitle,
      ),
      panel: (scrollable) => ContentPanel(
        title: l.mistakesTitle,
        subtitle: l.mistakesSubtitle,
        scrollable: scrollable,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!on) _note(context, Icons.pause_circle_outline_rounded, l.mistakesOff),
            if (notebook == null)
              Center(child: Padding(padding: const EdgeInsets.all(24), child: CircularProgressIndicator(color: kod.accent)))
            else if (notebook.isEmpty)
              _note(context, Icons.auto_stories_outlined, l.mistakesEmpty)
            else ...[
              if (errors.isNotEmpty) ...[
                _heading(context, l.mistakesCodeSection),
                for (final e in errors) _errorEntry(context, e.key, e.value, inDeck),
              ],
              if (cards.isNotEmpty) ...[
                _heading(context, l.mistakesQuestionsSection),
                for (final e in cards) _cardEntry(context, e.key, e.value),
              ],
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _clear,
                  icon: const Icon(Icons.delete_outline_rounded, size: 18),
                  label: Text(l.mistakesClear),
                  style: TextButton.styleFrom(foregroundColor: kod.inkMuted),
                ),
              ),
            ],
          ],
        ),
      ),
      right: const [],
    );
  }

  Widget _note(BuildContext context, IconData icon, String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 22, color: kod.inkMuted),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: TextStyle(fontSize: 14.5, color: kod.ink, height: 1.5))),
          ],
        ),
      );

  Widget _heading(BuildContext context, String text) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 6),
        child: Semantics(
          header: true,
          child: Text(text, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: kod.ink)),
        ),
      );

  Widget _errorEntry(BuildContext context, String id, MistakeEntry entry, Set<String> inDeck) {
    final l = context.l10n;
    final kind = id.substring('err:'.length);
    final text = errorHelpText(ErrorHelp(kind: kind, values: {'name': ?entry.name, 'header': ?entry.header}));
    if (text == null) return const SizedBox.shrink();
    final cardTitle = lessonFor(text.topicId)?.cards.elementAtOrNull(text.card)?.title;
    return _Entry(
      title: text.title,
      body: text.text,
      meta: [
        l.mistakesSeen(formatShortDay(context, entry.day)),
        if (inDeck.contains('${text.topicId}#${text.card}')) l.mistakesInDeck,
      ],
      linkLabel: cardTitle == null ? null : l.errorHelpOpenCard(cardTitle),
      onOpen: () => context.go('/context/${text.topicId}?card=${text.card}'),
      onGotIt: () => _remove(id),
    );
  }

  Widget _cardEntry(BuildContext context, String id, MistakeEntry entry) {
    final l = context.l10n;
    final ref = parseCardMistakeId(id)!;
    final card = lessonFor(ref.topicId)?.cards.elementAtOrNull(ref.card);
    if (card == null) return const SizedBox.shrink();
    final topic = findTopicById(ref.topicId)?.topic.title ?? ref.topicId;
    final type = switch (entry.type) {
      MistakeType.quiz => l.mistakesTypeQuiz,
      MistakeType.predict => l.mistakesTypePredict,
      MistakeType.fillGap => l.mistakesTypeFillGap,
      MistakeType.spotBug => l.mistakesTypeSpotBug,
      MistakeType.challenge => l.mistakesTypeChallenge,
      MistakeType.error => '',
    };
    return _Entry(
      title: card.title,
      body: l.reviewFrom(topic, type),
      meta: [l.mistakesSeen(formatShortDay(context, entry.day))],
      linkLabel: l.errorHelpOpenCard(card.title),
      onOpen: () => context.go('/context/${ref.topicId}?card=${ref.card}'),
      onGotIt: () => _remove(id),
    );
  }
}

class _Entry extends StatelessWidget {
  final String title;
  final String body;
  final List<String> meta;
  final String? linkLabel;
  final VoidCallback onOpen;
  final VoidCallback onGotIt;
  const _Entry({
    required this.title,
    required this.body,
    required this.meta,
    required this.linkLabel,
    required this.onOpen,
    required this.onGotIt,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final height = PreferencesScope.readingHeight(context, 1.5);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
      decoration: BoxDecoration(
        color: kod.accent.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kod.accent.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(TextSpan(children: _spans(title, TextStyle(fontWeight: FontWeight.w800, color: kod.ink))),
              style: TextStyle(fontSize: 14.5, height: height)),
          const SizedBox(height: 3),
          Text.rich(TextSpan(children: _spans(body, TextStyle(color: kod.inkMuted))), style: TextStyle(fontSize: 13.5, height: height)),
          const SizedBox(height: 4),
          Text(meta.join(' · '), style: TextStyle(fontSize: 12, color: kod.inkMuted)),
          Wrap(
            spacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (linkLabel != null)
                TextButton.icon(
                  onPressed: onOpen,
                  icon: const Icon(Icons.school_outlined, size: 16),
                  label: Text(linkLabel!),
                  style: TextButton.styleFrom(foregroundColor: kod.accent, visualDensity: VisualDensity.compact),
                ),
              TextButton.icon(
                onPressed: onGotIt,
                icon: const Icon(Icons.check_rounded, size: 16),
                label: Text(l.mistakesGotIt),
                style: TextButton.styleFrom(foregroundColor: kod.inkMuted, visualDensity: VisualDensity.compact),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// `inline code` in monospace, like the error help panel.
  static List<InlineSpan> _spans(String text, TextStyle style) {
    final parts = text.split('`');
    return [
      for (var i = 0; i < parts.length; i++)
        if (parts[i].isNotEmpty)
          TextSpan(
            text: parts[i],
            style: i.isOdd ? style.copyWith(fontFamily: 'monospace', backgroundColor: kod.accent.withValues(alpha: 0.12)) : style,
          ),
    ];
  }
}
