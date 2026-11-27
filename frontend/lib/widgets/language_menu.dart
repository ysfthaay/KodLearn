import 'package:flutter/material.dart';

import '../l10n/languages.dart';
import '../state/preferences.dart';

/// Compact language picker ("TR ▾") for pages shown before sign-in, where the
/// accessibility page isn't reachable. Light text, for dark or video
/// backgrounds. Picking a language stores it like any other preference.
class LanguageMenu extends StatelessWidget {
  const LanguageMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final current = currentLanguage(context);
    final chosen = PreferencesScope.of(context).language;

    return PopupMenuButton<String>(
      tooltip: l.languageMenuTooltip,
      initialValue: chosen,
      onSelected: (code) => appPreferences.set('language', code),
      position: PopupMenuPosition.under,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      itemBuilder: (context) => [
        for (final (code, name) in kAppLanguages)
          PopupMenuItem(
            value: code,
            child: Row(children: [
              SizedBox(
                width: 22,
                child: code == current ? const Icon(Icons.check_rounded, size: 18) : null,
              ),
              const SizedBox(width: 8),
              Text(name),
            ]),
          ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: 'system',
          child: Row(children: [
            SizedBox(
              width: 22,
              child: chosen == 'system' ? const Icon(Icons.check_rounded, size: 18) : null,
            ),
            const SizedBox(width: 8),
            Text(l.languageSystem),
          ]),
        ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.translate_rounded, size: 16, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            current.toUpperCase(),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13, letterSpacing: 0.5),
          ),
          const Icon(Icons.arrow_drop_down_rounded, size: 18, color: Colors.white),
        ]),
      ),
    );
  }
}
