// Verified practice (docs/next-steps-plan.md, Phase 4): variations of lesson
// exercises, written by Gemini and confirmed by gcc, generated from
// content/practice/ into l10n/practice_<lang>.dart.

import 'content_translation.dart';
import 'l10n/practice_de.dart';
import 'l10n/practice_en.dart';
import 'l10n/practice_tr.dart';
import 'lessons.dart';

const Map<String, Map<String, List<LessonBlock>>> _practice = {'tr': kPracticeTr, 'en': kPracticeEn, 'de': kPracticeDe};

/// Variations of block [block] on card [card] of [topicId], in the content
/// language; empty when there are none.
List<LessonBlock> practiceFor(String topicId, int card, int block, [String? language]) =>
    (_practice[language ?? contentLanguage] ?? kPracticeTr)['${topicId}_${card}_$block'] ?? const [];
