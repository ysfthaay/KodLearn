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

/// Editable C code with its own Run button and terminal (Phase 1).
class RunnableBlock extends LessonBlock {
  final String code;
  const RunnableBlock(this.code);
}

/// "Change one thing": a goal, starting code, and the output that shows the
/// goal is reached (Phase 1). Checked in the app, never graded.
class ChallengeBlock extends LessonBlock {
  final String goal;
  final String code;
  final String expectedOutput;
  const ChallengeBlock({required this.goal, required this.code, required this.expectedOutput});
}

/// "What will this print?" (Phase 2). With [options] it's multiple choice,
/// otherwise the learner types a guess. A real run reveals the output;
/// [output] is what the program prints (checked by a backend test) and is
/// shown when the runner can't be reached.
class PredictBlock extends LessonBlock {
  final String code;
  final String output;
  final List<String>? options;
  const PredictBlock({required this.code, required this.output, this.options});
}

class QuizOption {
  final String text;
  final bool correct;

  /// Why this option is right or not; shown whichever is picked.
  final String why;
  const QuizOption({required this.text, required this.correct, required this.why});
}

/// Multiple choice with an explanation for every option (Phase 2).
class QuizBlock extends LessonBlock {
  final String question;
  final List<QuizOption> options;
  const QuizBlock({required this.question, required this.options});
}

/// Code with blanks written as `___` (Phase 2). [answers] has the accepted
/// answers for each blank, compared ignoring spaces.
class FillGapBlock extends LessonBlock {
  final String code;
  final List<List<String>> answers;
  final List<String> hints;
  const FillGapBlock({required this.code, required this.answers, this.hints = const []});
}

/// "Find the wrong line" (Phase 2). [lineHints] answers a tap on a correct
/// line (1-based); other lines get a general nudge.
class SpotBugBlock extends LessonBlock {
  final String code;
  final int bugLine;
  final String explanation;
  final Map<int, String> lineHints;
  const SpotBugBlock({required this.code, required this.bugLine, required this.explanation, this.lineHints = const {}});
}

/// "In your own words" (Phase 4): the learner explains something in a
/// sentence or two and Koda gives friendly, ungraded feedback.
class ReflectBlock extends LessonBlock {
  final String prompt;
  const ReflectBlock(this.prompt);
}

/// A plainer version of the card's text behind a "Simpler explanation"
/// toggle (Phase 5); open by default with the Adım Adım mode.
class SimplerBlock extends LessonBlock {
  final String text;
  const SimplerBlock(this.text);
}

/// One function's variables at a trace step (Phase 6).
/// A box in memory (Phase 7): a variable, pointer, array, string or struct
/// with a short address. Exactly one of [value], [points], [cells], [chars]
/// and [fields] is set (the content generator checks this).
class MemBox {
  final String name;

  /// A short address like `0x10`; real ones are longer.
  final String addr;
  final String? type;

  /// Bytes; per element for arrays and strings.
  final int? size;
  final String? value;

  /// What a pointer points at: `x`, `a[2]`, `o.yas`, `main:x` or `NULL`.
  final String? points;
  final List<String>? cells;

  /// A string's characters; the `\0` after them is drawn too.
  final String? chars;
  final Map<String, String>? fields;

  /// A heap block after `free`.
  final bool freed;

  const MemBox({
    required this.name,
    required this.addr,
    this.type,
    this.size,
    this.value,
    this.points,
    this.cells,
    this.chars,
    this.fields,
    this.freed = false,
  });

  bool get isPointer => points != null;

  /// The cells as drawn: an array's values, or a string's characters and `\0`.
  List<String>? get shownCells => cells ?? (chars == null ? null : [...chars!.split('').map((c) => "'$c'"), r"'\0'"]);

  /// What the box holds, to tell whether it changed between steps.
  String get signature =>
      [value, points, cells?.join('\u0001'), chars, fields?.entries.map((e) => '${e.key}=${e.value}').join('\u0001'), freed].join('\u0002');
}

class TraceFrame {
  final String fn;

  /// Name → value as shown (`"3"`, `"'K'"`, `"?"`), in declaration order.
  final Map<String, String> vars;

  /// Memory boxes (Phase 7) instead of [vars], in the order they're drawn.
  final List<MemBox> boxes;
  const TraceFrame({required this.fn, this.vars = const {}, this.boxes = const []});
}

/// The state right after [line] ran: the call stack (outermost first), what
/// it printed, and an optional plain-words note.
class TraceStep {
  final int line;
  final List<TraceFrame> frames;

  /// Blocks from `malloc` (Phase 7), drawn apart from the stack.
  final List<MemBox> heap;

  /// Files as they are after this step (Phase 8's file pane): name → text.
  final Map<String, String> files;
  final String out;
  final String? note;
  const TraceStep({required this.line, required this.frames, this.heap = const [], this.files = const {}, this.out = '', this.note});

  bool get hasMemory => heap.isNotEmpty || frames.any((f) => f.boxes.isNotEmpty);
}

/// Step-through visualizer (Phase 6): written in the content; a test runs
/// the code and checks the steps' output is the real output.
class TraceBlock extends LessonBlock {
  final String code;
  final List<TraceStep> steps;
  const TraceBlock({required this.code, required this.steps});
}

/// printf bench (Phase 8): pick a format, type a value, see the output.
class PrintfBenchBlock extends LessonBlock {
  final List<String> formats;
  const PrintfBenchBlock(this.formats);
}

/// Loop sliders (Phase 8): `for (int i = start; i op end; i += step)`.
class LoopSliderBlock extends LessonBlock {
  final String variable, op;
  final int start, end, step;
  const LoopSliderBlock({required this.variable, required this.start, required this.end, required this.step, required this.op});
}

/// One `if`: a condition like `>= 90` or `% 2 == 0` and what it prints.
class IfBranch {
  final String cond, then;
  const IfBranch(this.cond, this.then);
}

/// if / else flow (Phase 8): a value moves along the chain of conditions.
class IfFlowBlock extends LessonBlock {
  final String variable;
  final int min, max, value;
  final List<IfBranch> branches;
  final String otherwise;
  const IfFlowBlock({
    required this.variable,
    required this.min,
    required this.max,
    required this.value,
    required this.branches,
    required this.otherwise,
  });
}

/// Operator precedence (Phase 8): an expression evaluated step by step.
class PrecedenceBlock extends LessonBlock {
  final List<String> expressions;
  const PrecedenceBlock(this.expressions);
}

class StructField {
  final String type, name;
  const StructField(this.type, this.name);
}

/// Struct layout (Phase 8): fields as bytes, with padding and sizeof.
class StructLayoutBlock extends LessonBlock {
  final String name;
  final List<StructField> fields;
  const StructLayoutBlock({required this.name, required this.fields});
}

/// Put the lines in order (Phase 9): the program's lines, in order, with
/// 4-space indentation; [distractors] don't belong. With [indent] the lines
/// start flat and the indentation counts too.
class ParsonsBlock extends LessonBlock {
  final List<String> lines;
  final List<String> distractors;
  final bool indent;
  const ParsonsBlock({required this.lines, this.distractors = const [], this.indent = false});
}

class LessonCard {
  final String title;
  final List<LessonBlock> blocks;

  /// Problems this card is the refresher for (Phase 5): the editor's "Need a
  /// refresher?" link opens this card.
  final List<String> refreshes;
  const LessonCard({required this.title, required this.blocks, this.refreshes = const []});
}

class Lesson {
  final List<LessonCard> cards;

  /// Problems to practise after the lesson (Phase 5).
  final List<String> practice;
  const Lesson({required this.cards, this.practice = const []});
}

const Map<String, Map<String, Lesson>> _lessons = {'tr': kLessonsTr, 'en': kLessonsEn, 'de': kLessonsDe};

/// The lesson for a topic in the content language, or null when there is
/// none in that language yet: a Turkish draft waiting for its translation
/// isn't shown in English or German. Unknown languages fall back to Turkish.
Lesson? lessonFor(String topicId, [String? language]) => (_lessons[language ?? contentLanguage] ?? kLessonsTr)[topicId];

/// The lesson card a problem relies on, in the content language: the first
/// card (in course order) that lists the problem. Null when there's none,
/// or its lesson isn't available in this language yet.
({String topicId, int card, String title})? refresherFor(String problemId, [String? language]) {
  for (final MapEntry(key: topicId, value: source) in kLessonsTr.entries) {
    for (var c = 0; c < source.cards.length; c++) {
      if (!source.cards[c].refreshes.contains(problemId)) continue;
      final shown = lessonFor(topicId, language);
      if (shown == null) return null;
      return (topicId: topicId, card: c, title: shown.cards[c].title);
    }
  }
  return null;
}

/// Every lesson card a problem relies on, in course order: [refresherFor]
/// first, then the rest (problem 2 needs both variables and scanf). Cards
/// whose lesson isn't available in this language are left out.
List<({String topicId, int card, String title})> refreshersFor(String problemId, [String? language]) {
  final found = <({String topicId, int card, String title})>[];
  for (final MapEntry(key: topicId, value: source) in kLessonsTr.entries) {
    for (var c = 0; c < source.cards.length; c++) {
      if (!source.cards[c].refreshes.contains(problemId)) continue;
      final shown = lessonFor(topicId, language);
      if (shown == null) continue;
      found.add((topicId: topicId, card: c, title: shown.cards[c].title));
    }
  }
  return found;
}

/// Points for finishing a lesson (decision 1); the server awards them.
const kLessonPoints = 2;
