import 'package:flutter/material.dart';

import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import 'lesson_player.dart' show LessonCode;

/// Renders a lesson [TextBlock]'s Markdown subset: paragraphs separated by
/// blank lines, "- " bullet lists, **bold** and `inline code`.
class LessonText extends StatelessWidget {
  final String text;
  const LessonText(this.text, {super.key});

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
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: parts);
  }

  void _paragraphs(String text, TextStyle base, List<Widget> parts) {
    for (final paragraph in text.trim().split(RegExp(r'\n\s*\n'))) {
      if (paragraph.trim().isEmpty) continue;
      final lines = paragraph.split('\n');
      if (lines.every((l) => l.trimLeft().startsWith('- '))) {
        for (final l in lines) {
          parts.add(Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ExcludeSemantics(child: Text('•  ', style: base.copyWith(color: kod.accent, fontWeight: FontWeight.w700))),
                Expanded(child: Text.rich(inlineSpans(l.trimLeft().substring(2), base))),
              ],
            ),
          ));
        }
      } else {
        parts.add(Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text.rich(inlineSpans(lines.join(' '), base)),
        ));
      }
    }
  }
}

/// **bold** and `code` inside one line of text.
TextSpan inlineSpans(String line, TextStyle base) {
  final spans = <InlineSpan>[];
  final re = RegExp(r'\*\*(.+?)\*\*|`([^`]+)`');
  var cursor = 0;
  for (final m in re.allMatches(line)) {
    if (m.start > cursor) spans.add(TextSpan(text: line.substring(cursor, m.start)));
    if (m.group(1) != null) {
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

/// The plain words of a text block, for read-aloud.
String plainLessonText(String text) =>
    text.replaceAll('**', '').replaceAll(RegExp(r'^\s*- ', multiLine: true), '').replaceAll('`', '');
