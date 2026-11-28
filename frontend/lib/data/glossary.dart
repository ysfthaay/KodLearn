// Glossary (docs/lessons-plan.md, Phase 5), generated from content/glossary/
// into l10n/glossary_<lang>.dart. Lesson text links a term as [[id]] or
// [[id|shown text]].

import 'content_translation.dart';
import 'l10n/glossary_de.dart';
import 'l10n/glossary_en.dart';
import 'l10n/glossary_tr.dart';

class GlossaryTerm {
  final String term;
  final String definition;
  const GlossaryTerm({required this.term, required this.definition});
}

const Map<String, Map<String, GlossaryTerm>> _glossaries = {'tr': kGlossaryTr, 'en': kGlossaryEn, 'de': kGlossaryDe};

/// All terms in the content language (Turkish for unknown languages).
Map<String, GlossaryTerm> glossaryFor([String? language]) => _glossaries[language ?? contentLanguage] ?? kGlossaryTr;

/// `[[id]]` or `[[id|shown text]]` in lesson text.
final RegExp kGlossaryLink = RegExp(r'\[\[([a-z0-9-]+)(?:\|([^\]]+))?\]\]');

/// The words a link shows: its own text, or the term itself.
String glossaryLinkText(Match m) => m.group(2) ?? glossaryFor()[m.group(1)]?.term ?? m.group(1)!;
