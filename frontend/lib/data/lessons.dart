// Interactive lessons (docs/lessons-plan.md). A lesson is a list of cards;
// a card is a list of blocks. The content lives in content/lessons/ and is
// generated into l10n/lessons_<lang>.dart by content/generate.mjs.

import 'content_translation.dart';
import 'l10n/lessons_de.dart';
import 'l10n/lessons_en.dart';
import 'l10n/lessons_tr.dart';

/// One piece of a card. New kinds (runnable code, checks, traces …) are
/// added here phase by phase.
sealed class LessonBlock {
  const LessonBlock();
}

/// A short paragraph: a Markdown subset (**bold**, `code`, "- " lists,
/// blank lines between paragraphs).
class TextBlock extends LessonBlock {
  final String text;
  const TextBlock(this.text);
}

/// A read-only, highlighted C example.
class CodeBlock extends LessonBlock {
  final String code;
  const CodeBlock(this.code);
}

class LessonCard {
  final String title;
  final List<LessonBlock> blocks;
  const LessonCard({required this.title, required this.blocks});
}

class Lesson {
  final List<LessonCard> cards;
  const Lesson({required this.cards});
}

const Map<String, Map<String, Lesson>> _lessons = {'tr': kLessonsTr, 'en': kLessonsEn, 'de': kLessonsDe};

/// The lesson for a topic in the content language (Turkish if that
/// language has none), or null when the topic has no lesson yet.
Lesson? lessonFor(String topicId, [String? language]) =>
    _lessons[language ?? contentLanguage]?[topicId] ?? kLessonsTr[topicId];

/// Points for finishing a lesson (decision 1); the server awards them.
const kLessonPoints = 2;
