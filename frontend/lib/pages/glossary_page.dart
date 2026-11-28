import 'package:flutter/material.dart';

import '../data/glossary.dart';
import '../l10n/languages.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import '../widgets/kodlearn_page.dart';
import '../widgets/lesson_text.dart';

/// The glossary (docs/lessons-plan.md, Phase 5): every term with its short
/// definition, searchable. `/glossary?term=pointer` scrolls to a term and
/// marks it.
class GlossaryPage extends StatefulWidget {
  final String? term;
  const GlossaryPage({super.key, this.term});

  @override
  State<GlossaryPage> createState() => _GlossaryPageState();
}

class _GlossaryPageState extends State<GlossaryPage> {
  final _search = TextEditingController();
  final _keys = <String, GlobalKey>{};

  @override
  void initState() {
    super.initState();
    if (widget.term != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final ctx = _keys[widget.term]?.currentContext;
        if (ctx != null) {
          Scrollable.ensureVisible(
            ctx,
            alignment: 0.2,
            duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 300),
          );
        }
      });
    }
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final terms = glossaryFor().entries.toList()
      ..sort((a, b) => a.value.term.toLowerCase().compareTo(b.value.term.toLowerCase()));
    final q = _search.text.trim().toLowerCase();
    final shown = q.isEmpty
        ? terms
        : terms.where((e) => e.value.term.toLowerCase().contains(q) || e.value.definition.toLowerCase().contains(q)).toList();

    return KodPageLayout(
      banner: PageBanner(
        leading: const BannerIconTile(icon: Icons.menu_book_rounded),
        title: l.glossaryTitle,
        subtitle: l.glossarySubtitle,
      ),
      panel: (scrollable) => ContentPanel(
        title: l.glossaryTitle,
        subtitle: l.glossaryCount(terms.length),
        scrollable: scrollable,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _search,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search_rounded),
                hintText: l.glossarySearch,
                isDense: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 16),
            if (shown.isEmpty)
              Text(l.glossaryNoMatch, style: TextStyle(color: kod.inkMuted))
            else
              for (final e in shown) _entry(context, e.key, e.value),
          ],
        ),
      ),
      right: const [],
    );
  }

  Widget _entry(BuildContext context, String id, GlossaryTerm t) {
    final marked = id == widget.term;
    return Container(
      key: _keys.putIfAbsent(id, GlobalKey.new),
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      decoration: BoxDecoration(
        color: marked ? kod.accent.withValues(alpha: 0.10) : kod.surfaceMuted.withValues(alpha: kod.isDark ? 1 : 0.6),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: marked ? kod.accent : Colors.transparent, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(t.term, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: kod.ink)),
          ),
          const SizedBox(height: 4),
          DefaultTextStyle.merge(
            style: TextStyle(height: PreferencesScope.readingHeight(context, 1.5)),
            child: LessonText(t.definition),
          ),
        ],
      ),
    );
  }
}
