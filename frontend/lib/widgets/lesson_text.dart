import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';

import '../data/glossary.dart';
import '../l10n/languages.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import 'lesson_player.dart' show LessonCode;
import 'tap_target.dart';

/// Renders a lesson [TextBlock]'s Markdown subset: paragraphs separated by
/// blank lines, "- " bullet lists, **bold** and `inline code`.
/// The readable units of a text block, in order: each paragraph and each
/// bullet. Read-aloud speaks them one by one and LessonText highlights the
/// one being read, so both must split the same way.
List<String> lessonParagraphs(String text) => [
      for (final paragraph in text.split(RegExp(r'\n\s*\n')))
        if (paragraph.trim().isNotEmpty)
          if (paragraph.split('\n').every((l) => l.trimLeft().startsWith('- ')))
            for (final l in paragraph.split('\n')) l.trimLeft().substring(2)
          else
            paragraph.split('\n').join(' '),
    ];

class LessonText extends StatelessWidget {
  final String text;

  /// Index (into [lessonParagraphs]) of the unit being read aloud.
  final int? highlight;
  const LessonText(this.text, {super.key, this.highlight});

  @override
  Widget build(BuildContext context) {
    final height = PreferencesScope.readingHeight(context, 1.6);
    final base = TextStyle(fontSize: 15, color: kod.ink, height: height);
    final parts = <Widget>[];
    // ```code``` fences (Koda's replies) become code blocks; the rest is
    // the usual paragraphs and lists.
    final pieces = text.split('```');
    for (var p = 0; p < pieces.length; p++) {
      if (p.isOdd) {
        final code = pieces[p].replaceFirst(RegExp(r'^[a-zA-Z]*\n'), '').trimRight();
        if (code.isNotEmpty) parts.add(Padding(padding: const EdgeInsets.only(bottom: 10), child: LessonCode(code)));
        continue;
      }
      _paragraphs(pieces[p], base, parts);
    }
    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: parts);
  }

  Widget _mark(int unit, Widget child) => unit == highlight
      ? Container(
          decoration: BoxDecoration(color: kod.accent.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(6)),
          child: child,
        )
      : child;

  void _paragraphs(String text, TextStyle base, List<Widget> parts) {
    var unit = 0;
    for (final paragraph in text.trim().split(RegExp(r'\n\s*\n'))) {
      if (paragraph.trim().isEmpty) continue;
      final lines = paragraph.split('\n');
      if (lines.every((l) => l.trimLeft().startsWith('- '))) {
        for (final l in lines) {
          parts.add(_mark(unit++, Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ExcludeSemantics(child: Text('•  ', style: base.copyWith(color: kod.accent, fontWeight: FontWeight.w700))),
                Expanded(child: Text.rich(inlineSpans(l.trimLeft().substring(2), base))),
              ],
            ),
          )));
        }
      } else {
        parts.add(_mark(unit++, Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text.rich(inlineSpans(lines.join(' '), base)),
        )));
      }
    }
  }
}

/// **bold**, `code` and [[glossary links]] inside one line of text.
TextSpan inlineSpans(String line, TextStyle base) {
  final spans = <InlineSpan>[];
  final re = RegExp(r'\*\*(.+?)\*\*|`([^`]+)`|\[\[([a-z0-9-]+)(?:\|([^\]]+))?\]\]');
  var cursor = 0;
  for (final m in re.allMatches(line)) {
    if (m.start > cursor) spans.add(TextSpan(text: line.substring(cursor, m.start)));
    if (m.group(3) != null) {
      final term = glossaryFor()[m.group(3)];
      final shown = m.group(4) ?? term?.term ?? m.group(3)!;
      spans.add(term == null
          ? TextSpan(text: shown)
          : WidgetSpan(alignment: PlaceholderAlignment.baseline, baseline: TextBaseline.alphabetic, child: GlossaryLink(id: m.group(3)!, shown: shown, term: term, style: base)));
    } else if (m.group(1) != null) {
      spans.add(TextSpan(text: m.group(1), style: const TextStyle(fontWeight: FontWeight.w700)));
    } else {
      spans.add(TextSpan(
        text: m.group(2),
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: (base.fontSize ?? 15) - 1,
          color: kod.accent,
          backgroundColor: kod.surfaceMuted,
        ),
      ));
    }
    cursor = m.end;
  }
  if (cursor < line.length) spans.add(TextSpan(text: line.substring(cursor)));
  return TextSpan(style: base, children: spans);
}

/// The plain words of a text block, for read-aloud and Koda.
String plainLessonText(String text) => text
    .replaceAllMapped(kGlossaryLink, glossaryLinkText)
    .replaceAll('**', '')
    .replaceAll(RegExp(r'^\s*- ', multiLine: true), '')
    .replaceAll('`', '');

/// A glossary term in lesson text: underlined with dots, a button for
/// keyboards and screen readers; it opens the term's short definition.
class GlossaryLink extends StatelessWidget {
  final String id;
  final String shown;
  final GlossaryTerm term;
  final TextStyle style;
  const GlossaryLink({super.key, required this.id, required this.shown, required this.term, required this.style});

  @override
  Widget build(BuildContext context) {
    return KodTapTarget(
      label: context.l10n.glossaryTermLabel(shown),
      borderRadius: BorderRadius.circular(4),
      onTap: () => showGlossaryTerm(context, id, term),
      child: ExcludeSemantics(
        child: Text(
          shown,
          style: style.copyWith(
            decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.dotted,
            decorationColor: kod.accent,
            decorationThickness: 2,
          ),
        ),
      ),
    );
  }
}

/// The term and its definition in a small dialog, with a way to the glossary.
Future<void> showGlossaryTerm(BuildContext context, String id, GlossaryTerm term) {
  final l = context.l10n;
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: kod.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Row(children: [
        Icon(Icons.menu_book_rounded, color: kod.accent, size: 20),
        const SizedBox(width: 8),
        Expanded(child: Text(term.term, style: TextStyle(color: kod.ink, fontWeight: FontWeight.w800, fontSize: 18))),
      ]),
      content: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 420), child: LessonText(term.definition)),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(ctx);
            GoRouter.of(context).go('/glossary?term=$id');
          },
          style: TextButton.styleFrom(foregroundColor: kod.accent),
          child: Text(l.glossaryOpen),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx),
          style: FilledButton.styleFrom(backgroundColor: kod.accent, foregroundColor: kod.onAccent),
          child: Text(l.close),
        ),
      ],
    ),
  );
}
