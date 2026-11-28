import 'package:flutter/material.dart';

import '../l10n/languages.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';
import 'lesson_text.dart';

/// "Simpler explanation" (lessons plan, Phase 5): a plainer version of the
/// card, folded away by default and open with the Adım Adım mode.
class LessonSimpler extends StatefulWidget {
  final String text;
  const LessonSimpler(this.text, {super.key});

  @override
  State<LessonSimpler> createState() => _LessonSimplerState();
}

class _LessonSimplerState extends State<LessonSimpler> {
  bool? _open;

  @override
  Widget build(BuildContext context) {
    final prefs = PreferencesScope.of(context);
    final steps = kPreferencePresets.firstWhere((p) => p.id == 'steps');
    final open = _open ?? prefs.presetActive(steps);
    final l = context.l10n;
    return Container(
      decoration: BoxDecoration(
        color: kod.surfaceTint,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            expanded: open,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => setState(() => _open = !open),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(children: [
                  Icon(Icons.child_care_rounded, size: 18, color: kod.accent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(l.lessonSimpler, style: TextStyle(fontWeight: FontWeight.w700, color: kod.accent, fontSize: 13.5)),
                  ),
                  Icon(open ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: kod.accent),
                ]),
              ),
            ),
          ),
          if (open) Padding(padding: const EdgeInsets.fromLTRB(14, 0, 14, 6), child: LessonText(widget.text)),
        ],
      ),
    );
  }
}
