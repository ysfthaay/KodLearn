import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/content_translation.dart';
import '../data/privacy_notice.dart';
import '../l10n/languages.dart';
import '../theme/kod_palette.dart';
import '../widgets/lesson_text.dart';

/// The information notice (aydınlatma metni, KVKK Article 10). Open to
/// everyone, signed in or not, so it can be read before signing up.
class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final sections = kPrivacyNotice[contentLanguage] ?? kPrivacyNotice['tr']!;
    return Scaffold(
      backgroundColor: kod.bg,
      appBar: AppBar(
        backgroundColor: kod.bg,
        foregroundColor: kod.ink,
        title: Text(l.privacyTitle),
        leading: IconButton(
          tooltip: l.back,
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.canPop() ? context.pop() : context.go('/'),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l.privacyUpdated(kPrivacyNoticeDate), style: TextStyle(fontSize: 12.5, color: kod.inkMuted)),
                  for (final s in sections) ...[
                    const SizedBox(height: 18),
                    Semantics(
                      header: true,
                      child: Text(s.title, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: kod.ink)),
                    ),
                    const SizedBox(height: 6),
                    LessonText(s.body),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
