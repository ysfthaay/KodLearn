import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/error_help.dart';
import '../data/lessons.dart';
import '../l10n/languages.dart';
import '../state/preferences.dart';

/// Explains compile errors and warnings under a terminal (dark background):
/// what probably went wrong, on which line, and a link to the lesson card
/// that teaches the fix (docs/next-steps-plan.md, Phase 1). Used by the
/// editor and by runnable lesson code.
class ErrorHelpPanel extends StatelessWidget {
  final List<ErrorHelp> items;

  /// Raw compiler warnings, shown only when none of them could be explained.
  final String? warnings;

  const ErrorHelpPanel({super.key, required this.items, this.warnings});

  static const _amber = Color(0xFFFDBA74);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final explained = [
      for (final item in items)
        if (errorHelpText(item) case final text?) (item, text),
    ];
    final raw = warnings?.trim() ?? '';
    if (explained.isEmpty && raw.isEmpty) return const SizedBox.shrink();
    final onlyWarnings = explained.isNotEmpty && explained.every((e) => e.$1.warning);
    final height = PreferencesScope.readingHeight(context, 1.5);

    return Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.only(top: 10),
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
        decoration: BoxDecoration(
          color: _amber.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _amber.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(onlyWarnings ? Icons.lightbulb_outline_rounded : Icons.build_circle_outlined, size: 16, color: _amber),
              const SizedBox(width: 6),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    explained.isEmpty || onlyWarnings ? l.errorHelpWarningTitle : l.errorHelpTitle,
                    style: const TextStyle(color: _amber, fontWeight: FontWeight.w800, fontSize: 13),
                  ),
                ),
              ),
            ]),
            for (final (item, text) in explained) _item(context, item, text, height),
            if (explained.isEmpty) ...[
              const SizedBox(height: 6),
              Text(l.errorHelpRawWarnings.toUpperCase(),
                  style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1)),
              const SizedBox(height: 2),
              SelectableText(raw, style: const TextStyle(fontFamily: 'monospace', fontSize: 12, color: _amber, height: 1.45)),
              const SizedBox(height: 6),
            ],
          ],
        ),
      ),
    );
  }

  Widget _item(BuildContext context, ErrorHelp item, ErrorHelpText text, double height) {
    final l = context.l10n;
    final cardTitle = lessonFor(text.topicId)?.cards.elementAtOrNull(text.card)?.title;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(children: [
              if (item.line != null)
                TextSpan(
                  text: '${l.errorHelpLine(item.line!)} · ',
                  style: const TextStyle(color: Colors.white54, fontWeight: FontWeight.w600),
                ),
              ..._spans(text.title, const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
            ]),
            style: TextStyle(fontSize: 13.5, height: height),
          ),
          const SizedBox(height: 2),
          Text.rich(
            TextSpan(children: _spans(text.text, const TextStyle(color: Colors.white70))),
            style: TextStyle(fontSize: 13, height: height),
          ),
          if (cardTitle != null)
            TextButton.icon(
              onPressed: () => context.go('/context/${text.topicId}?card=${text.card}'),
              icon: const Icon(Icons.school_outlined, size: 16),
              label: Text(l.errorHelpOpenCard(cardTitle)),
              style: TextButton.styleFrom(
                foregroundColor: _amber,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                visualDensity: VisualDensity.compact,
                alignment: Alignment.centerLeft,
              ),
            ),
        ],
      ),
    );
  }

  /// `inline code` in monospace; the rest as plain text.
  static List<InlineSpan> _spans(String text, TextStyle style) {
    final parts = text.split('`');
    return [
      for (var i = 0; i < parts.length; i++)
        if (parts[i].isNotEmpty)
          TextSpan(
            text: parts[i],
            style: i.isOdd
                // A soft background so even a lone `;` stands out.
                ? style.copyWith(
                    fontFamily: 'monospace',
                    color: const Color(0xFFE5C07B),
                    fontWeight: FontWeight.w700,
                    background: Paint()..color = const Color(0x33E5C07B),
                  )
                : style,
          ),
    ];
  }
}
