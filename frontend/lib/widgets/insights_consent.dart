import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/languages.dart';
import '../state/preferences.dart';
import '../theme/kod_palette.dart';

/// Card insights (docs/next-steps-plan.md, Phase 3): the one question, after
/// the learner's first finished lesson. It says exactly what is counted and
/// what isn't; either answer is fine and can be changed in Settings.
Future<void> askToShareInsights(BuildContext context) async {
  final l = context.l10n;
  final yes = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      icon: Icon(Icons.insights_rounded, color: kod.accent),
      title: Text(l.insightsAskTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.insightsAskBody, style: const TextStyle(height: 1.5)),
            const SizedBox(height: 10),
            Text(l.insightsAskWhat, style: TextStyle(height: 1.5, color: kod.inkMuted, fontSize: 13)),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => context.push('/privacy'),
                icon: const Icon(Icons.privacy_tip_outlined, size: 16),
                label: Text(l.privacyRead),
                style: TextButton.styleFrom(padding: EdgeInsets.zero, foregroundColor: kod.accent),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.insightsAskNo)),
        FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(l.insightsAskYes)),
      ],
    ),
  );
  if (yes == null || !context.mounted) return;
  await PreferencesScope.controllerOf(context).set('shareInsights', yes ? 'yes' : 'no');
}
