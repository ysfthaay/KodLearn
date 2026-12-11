// Compiler error help (docs/next-steps-plan.md, Phase 1), generated from
// content/errors.mjs and content/errors/<lang>.json into
// l10n/error_help_<lang>.dart. The server classifies a compile error or
// warning into a kind; the app shows the kind's text and a link to the
// lesson card that teaches the fix.

import 'content_translation.dart';
import 'l10n/error_help_de.dart';
import 'l10n/error_help_en.dart';
import 'l10n/error_help_tr.dart';

class ErrorHelpText {
  final String title;
  final String text;
  final String topicId;
  final int card;
  const ErrorHelpText({required this.title, required this.text, required this.topicId, required this.card});
}

/// One help item from the server: `{kind, line?, name?, header?, warning?}`.
class ErrorHelp {
  final String kind;
  final int? line;
  final Map<String, String> values;
  final bool warning;
  const ErrorHelp({required this.kind, this.line, this.values = const {}, this.warning = false});

  static ErrorHelp? fromJson(Object? raw) {
    if (raw is! Map || raw['kind'] is! String) return null;
    return ErrorHelp(
      kind: raw['kind'] as String,
      line: (raw['line'] as num?)?.toInt(),
      values: {
        for (final key in const ['name', 'header'])
          if (raw[key] is String) key: raw[key] as String,
      },
      warning: raw['warning'] == true,
    );
  }

  static List<ErrorHelp> listFromJson(Object? raw) =>
      raw is List ? [for (final item in raw) ?ErrorHelp.fromJson(item)] : const [];
}

const Map<String, Map<String, ErrorHelpText>> _texts = {'tr': kErrorHelpTr, 'en': kErrorHelpEn, 'de': kErrorHelpDe};

/// The text for a help item in the content language, with {name} and
/// {header} filled in; null for a kind this app version doesn't know.
ErrorHelpText? errorHelpText(ErrorHelp help, [String? language]) {
  final t = (_texts[language ?? contentLanguage] ?? kErrorHelpTr)[help.kind];
  if (t == null) return null;
  String fill(String s) => s.replaceAllMapped(RegExp(r'\{(\w+)\}'), (m) => help.values[m[1]] ?? m[0]!);
  return ErrorHelpText(title: fill(t.title), text: fill(t.text), topicId: t.topicId, card: t.card);
}
