import 'package:flutter/material.dart';

// C syntax highlighting for the editor and lesson code blocks. One Dark-ish
// palette, picked to read well on the code background (#1A1A1A).
const _kComment = Color(0xFF6B7280); // gray, italic
const _kString = Color(0xFF98C379); // green
const _kPreprocessor = Color(0xFFC678DD); // purple
const _kNumber = Color(0xFFD19A66); // amber
const _kKeyword = Color(0xFFE5C07B); // soft yellow-orange
const _kType = Color(0xFF56B6C2); // cyan
const _kFunction = Color(0xFF61AFEF); // blue

// Single regex with named groups, alternation tried left-to-right. The
// order matters: comments and strings come first so their contents (which
// might look like keywords) are not re-highlighted.
final RegExp _regex = RegExp(
  r'(?<comment>//[^\n]*|/\*[\s\S]*?\*/)'
  r'|(?<string>"(?:\\.|[^"\\])*"'
  r"|'(?:\\.|[^'\\])*')"
  r'|(?<preprocessor>^\s*#\s*\w+)'
  r'|(?<number>\b\d+(?:\.\d+)?[fFlLuU]?\b)'
  r'|(?<keyword>\b(?:if|else|for|while|do|switch|case|break|continue|return|goto|default|sizeof|typedef|struct|union|enum|const|static|extern|volatile|register|inline|auto)\b)'
  r'|(?<type>\b(?:int|char|float|double|long|short|void|signed|unsigned|bool|_Bool|FILE|size_t|ssize_t)\b)'
  r'|(?<function>\b[a-zA-Z_]\w*(?=\s*\())',
  multiLine: true,
);

/// [src] as coloured spans on top of [base].
TextSpan highlightC(String src, TextStyle base) {
  if (src.isEmpty) return TextSpan(text: '', style: base);
  final children = <TextSpan>[];
  var cursor = 0;
  for (final m in _regex.allMatches(src)) {
    if (m.start > cursor) children.add(TextSpan(text: src.substring(cursor, m.start), style: base));
    Color? color;
    FontStyle? fontStyle;
    if (m.namedGroup('comment') != null) {
      color = _kComment;
      fontStyle = FontStyle.italic;
    } else if (m.namedGroup('string') != null) {
      color = _kString;
    } else if (m.namedGroup('preprocessor') != null) {
      color = _kPreprocessor;
    } else if (m.namedGroup('number') != null) {
      color = _kNumber;
    } else if (m.namedGroup('keyword') != null) {
      color = _kKeyword;
    } else if (m.namedGroup('type') != null) {
      color = _kType;
    } else if (m.namedGroup('function') != null) {
      color = _kFunction;
    }
    children.add(TextSpan(text: m[0], style: base.copyWith(color: color, fontStyle: fontStyle)));
    cursor = m.end;
  }
  if (cursor < src.length) children.add(TextSpan(text: src.substring(cursor), style: base));
  return TextSpan(style: base, children: children);
}

/// A text controller that paints C code highlighted.
class CSyntaxController extends TextEditingController {
  CSyntaxController({super.text});

  @override
  TextSpan buildTextSpan({required BuildContext context, TextStyle? style, required bool withComposing}) =>
      highlightC(text, style ?? const TextStyle());
}
