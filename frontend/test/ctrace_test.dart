// Trace your own code (docs/next-steps-plan.md, Phase 6): the tracer must
// print exactly what gcc prints, reproduce the lessons' hand-written traces,
// draw memory the lessons' way, and stop with a clear reason (never a
// guessed trace).
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/lessons.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/logic/ctrace/interp.dart';
import 'package:frontend/widgets/own_trace.dart';

String _norm(String s) => s.replaceAll('\r', '').split('\n').map((l) => l.trimRight()).join('\n').trimRight();

/// Addresses (`%p`) differ on every run anyway.
String _strip(String s) => _norm(s).replaceAll(RegExp(r'0x[0-9a-f]+|\(nil\)', caseSensitive: false), '0x…');

String _out(String code, [String input = '']) => traceProgram(code, input: input, maxSteps: 100000).output;

String _main(String body) => '#include <stdio.h>\n\nint main() {\n$body\n    return 0;\n}';

// ── The lessons ──

const _content = '../content/lessons';

List<(String, Map)> _lessonBlocks() {
  final r = <(String, Map)>[];
  for (final lang in ['tr', 'en', 'de']) {
    final files = Directory('$_content/$lang').listSync().whereType<File>().toList()..sort((a, b) => a.path.compareTo(b.path));
    for (final f in files) {
      final topics = (jsonDecode(f.readAsStringSync()) as Map)['topics'] as Map;
      for (final MapEntry(key: id, value: l) in topics.entries) {
        for (final (c, card) in ((l as Map)['cards'] as List).indexed) {
          for (final (i, b) in ((card as Map)['blocks'] as List).indexed) {
            r.add(('$lang $id card ${c + 1} block ${i + 1}', b as Map));
          }
        }
      }
    }
  }
  return r;
}

String? _program(Map b) => switch (b['type']) {
      'code' || 'runnable' || 'challenge' || 'predict' || 'trace' => b['code'] as String,
      'fillGap' => (b['answers'] as List).fold<String>(b['code'] as String, (s, a) => s.replaceFirst('___', (a as List).first as String)),
      'parsons' => (b['lines'] as List).join('\n'),
      _ => null,
    };

// A step as text, keeping only what the hand-written step shows: the
// authors pick the steps and sometimes hide a variable to keep the focus.
String _boxText(String? value, String? points, List? cells, String? chars, Map? fields, bool freed) {
  String s;
  if (value != null) {
    s = value;
  } else if (points != null) {
    s = '→${points.replaceAll(RegExp(r'\[0\]$'), '')}';
  } else if (chars != null) {
    s = '"$chars"';
  } else if (cells != null) {
    final head = cells.takeWhile((c) => c != r"'\0'").toList();
    s = head.length < cells.length && head.every((c) => '$c'.startsWith("'"))
        ? '"${head.map((c) => '$c'.substring(1, '$c'.length - 1)).join()}"'
        : cells.join(',');
  } else {
    s = (fields ?? {}).entries.map((e) => '${e.key}=${e.value}').join(',');
  }
  return freed ? '$s (freed)' : s;
}

List<Map> _handFrames(Map s) => ((s['frames'] as List?) ?? [
      {'fn': 'main', 'vars': s['vars'] ?? {}, 'boxes': s['boxes']}
    ]).cast<Map>();

String _handKey(Map s, String outSoFar) {
  final frames = _handFrames(s).map((f) {
    final m = <String, String>{for (final e in ((f['vars'] as Map?) ?? {}).entries) '${e.key}': '${e.value}'};
    for (final b in ((f['boxes'] as List?) ?? []).cast<Map>()) {
      m['${b['name']}'] = _boxText(b['value'], b['points'], b['cells'], b['chars'], b['fields'], b['freed'] == true);
    }
    return '${f['fn']}{${m.entries.map((e) => '${e.key}=${e.value}').join(' ')}}';
  }).join(' > ');
  final heap = ((s['heap'] as List?) ?? []).cast<Map>().map((b) => '${b['name']}=${_boxText(b['value'], b['points'], b['cells'], b['chars'], b['fields'], b['freed'] == true)}');
  final files = ((s['files'] as Map?) ?? {}).entries.map((e) => '${e.key}=${jsonEncode(e.value)}');
  return 'line ${s['line']} $frames heap[${heap.join(' ')}] files[${files.join(' ')}] out=${jsonEncode(outSoFar)}';
}

String _autoKey(TraceStep s, String outSoFar, Map hand) {
  final hf = _handFrames(hand);
  final frames = [
    for (final (i, f) in s.frames.indexed)
      () {
        final m = <String, String>{...f.vars};
        for (final b in f.boxes) {
          m[b.name] = _boxText(b.value, b.points, b.cells, b.chars, b.fields, b.freed);
        }
        if (i < hf.length) {
          final names = {...((hf[i]['vars'] as Map?) ?? {}).keys.map((k) => '$k'), ...((hf[i]['boxes'] as List?) ?? []).map((b) => '${(b as Map)['name']}')};
          m.removeWhere((k, _) => !names.contains(k));
        }
        return '${f.fn}{${m.entries.map((e) => '${e.key}=${e.value}').join(' ')}}';
      }()
  ].join(' > ');
  final heap = hand['heap'] == null ? const <String>[] : s.heap.map((b) => '${b.name}=${_boxText(b.value, b.points, b.cells, b.chars, b.fields, b.freed)}');
  final files = s.files.entries.map((e) => '${e.key}=${jsonEncode(e.value)}');
  return 'line ${s.line} $frames heap[${heap.join(' ')}] files[${files.join(' ')}] out=${jsonEncode(outSoFar)}';
}

/// The memory rules the content generator checks (content/memory.mjs):
/// unique addresses in a step, and every pointer points at a box.
List<String> _memoryProblems(TraceStep s) {
  final p = <String>[];
  final all = [for (final f in s.frames) ...f.boxes, ...s.heap];
  final addrs = <String>{};
  for (final b in all) {
    if (!addrs.add(b.addr.toLowerCase())) p.add('address ${b.addr} used twice');
    final kinds = [b.value, b.points, b.cells, b.chars, b.fields].where((x) => x != null).length;
    if (kinds != 1) p.add('${b.name} has $kinds contents');
  }
  for (final b in all) {
    final t = b.points;
    if (t == null || t == 'NULL') continue;
    final m = RegExp(r'^(?:(\w+):)?([\w#]+)(?:\[(\d+)\]|\.(\w+))?$').firstMatch(t);
    if (m == null) {
      p.add('${b.name} points at "$t"');
      continue;
    }
    final fn = m.group(1);
    final pools = fn == null ? [for (final f in s.frames) f.boxes, s.heap] : [for (final f in s.frames.where((f) => f.fn == fn)) f.boxes];
    final target = pools.expand((x) => x).where((x) => x.name == m.group(2)).firstOrNull;
    final index = m.group(3) == null ? null : int.parse(m.group(3)!);
    if (target == null ||
        (index != null && index >= (target.cells?.length ?? (target.chars == null ? 0 : target.chars!.length + 1))) ||
        (m.group(4) != null && !(target.fields?.containsKey(m.group(4)) ?? false))) {
      p.add('${b.name} points at "$t", which isn\'t there');
    }
  }
  return p;
}

void main() {
  // Reads files, so not in the browser (flutter test --platform chrome runs
  // the rest, where 5.0 is an int).
  group('the lessons', skip: kIsWeb ? 'reads files' : null, () {
    late final fixture = jsonDecode(File('test/fixtures/ctrace_gcc.json').readAsStringSync()) as Map;
    late final gcc = {for (final p in (fixture['programs'] as List).cast<Map>()) p['code'] as String: p['output'] as String};
    late final input = fixture['input'] as String;
    late final blocks = _lessonBlocks();

    test('every lesson program is in the gcc fixture (else: cd backend && node scripts/ctrace-fixture.js)', () {
      final missing = blocks.map((b) => _program(b.$2)).whereType<String>().where((c) => !gcc.containsKey(c)).toSet();
      expect(missing, isEmpty);
    });

    test('every lesson program is traced and prints what gcc prints, or names what isn\'t supported', () {
      final unsupported = <String>{};
      var traced = 0;
      for (final MapEntry(key: code, value: want) in gcc.entries) {
        final TraceResult r;
        try {
          r = traceProgram(code, input: input, maxSteps: 100000);
        } on TraceUnsupported catch (e) {
          expect(e.syntax, isFalse, reason: 'gcc compiles it:\n$code\n$e');
          unsupported.add(e.what);
          continue;
        }
        traced++;
        expect(r.error, isNull, reason: code);
        expect(_strip(r.output), _strip(want), reason: code);
        for (final s in r.steps) {
          expect(_memoryProblems(s), isEmpty, reason: code);
        }
      }
      // union and backward goto are the only gaps (Phase 6 spike).
      expect(unsupported, {'union', 'goto'});
      expect(traced, greaterThan(gcc.length * 0.95));
    });

    test('every hand-written trace appears, step for step, inside the automatic one', () {
      var n = 0;
      for (final (where, b) in blocks.where((b) => b.$1.startsWith('tr ') && b.$2['type'] == 'trace')) {
        n++;
        final r = traceProgram(b['code'] as String, input: input, maxSteps: 100000);
        final hand = (b['steps'] as List).cast<Map>();
        var out = '';
        final handKeys = [for (final s in hand) _handKey(s, out += (s['out'] as String?) ?? '')];
        out = '';
        final outs = [for (final s in r.steps) out += s.out];
        var k = 0;
        for (var j = 0; j < r.steps.length && k < hand.length; j++) {
          if (_autoKey(r.steps[j], outs[j], hand[k]) == handKeys[k]) k++;
        }
        expect(k, hand.length, reason: '$where: hand step ${k + 1} not found: ${k < hand.length ? handKeys[k] : ''}');
      }
      expect(n, greaterThanOrEqualTo(30));
    });
  });

  group('printf', () {
    test('rounds on the exact value, half to even, like glibc', () {
      expect(_out(_main(r'    printf("%.2f %.0f %.0f %.1f\n", 0.125, 2.5, 3.5, 0.05);')), '0.12 2 4 0.1\n');
      expect(_out(_main(r'    printf("%f|%8.3f|%-8.2f|%+d|%05d|%x|%X|%o|%e\n", 1.0 / 3, 3.14159, 2.5, 7, 42, 255, 255, 8, 12345.678);')),
          '0.333333|   3.142|2.50    |+7|00042|ff|FF|10|1.234568e+04\n');
      expect(_out(_main(r'    printf("%g %g %g %g\n", 100000.0, 1000000.0, 0.0001, 2.50);')), '100000 1e+06 0.0001 2.5\n');
      expect(_out(_main(r'    printf("[%5s][%-5s][%.2s][%c][%%]\n", "ab", "ab", "abc", 65);')), '[   ab][ab   ][ab][A][%]\n');
    });

    test('a float is rounded to float precision', () {
      expect(_out(_main(r'    float f = 0.1f;' '\n' r'    printf("%.10f\n", f);')), '0.1000000015\n');
    });

    test('a whole number for %f is an error the learner sees, not garbage', () {
      final r = traceProgram(_main(r'    printf("%f\n", 3);'));
      expect(r.error?.what, contains('%f needs a decimal number'));
    });
  });

  group('steps', () {
    test('a loop: each condition is a step; break shows too', () {
      final r = traceProgram(_main('    int n = 2;\n    while (n > 0) {\n        n--;\n        if (n == 0) break;\n    }'));
      expect(r.steps.map((s) => s.line), [4, 5, 6, 7, 5, 6, 7, 9]);
      expect(r.steps.last.frames.single.vars, {'n': '0'});
    });

    test('a call: a step before it, one when it starts, and return keeps the frame', () {
      const code = '#include <stdio.h>\n\nint kare(int n) {\n    return n * n;\n}\n\nint main() {\n    int s = kare(4);\n    printf("%d\\n", s);\n    return 0;\n}';
      final r = traceProgram(code);
      String frames(TraceStep s) => s.frames.map((f) => '${f.fn}${f.vars}').join(' > ');
      expect([for (final s in r.steps) '${s.line} ${frames(s)}'], [
        '8 main{s: ?}',
        '3 main{s: ?} > kare{n: 4}',
        '4 main{s: ?} > kare{n: 4}',
        '8 main{s: 16}',
        '9 main{s: 16}',
        '10 main{s: 16}',
      ]);
      expect(r.steps[4].out, '16\n');
    });

    test('pointers, arrays and the heap are drawn as memory boxes', () {
      final r = traceProgram('#include <stdio.h>\n#include <stdlib.h>\n\nint main() {\n    int a[3] = {1, 2, 3};\n    int *p = &a[1];\n'
          '    int *h = malloc(2 * sizeof(int));\n    h[0] = *p;\n    free(h);\n    return 0;\n}');
      expect(r.memory, isTrue);
      final last = r.steps.last;
      final boxes = {for (final b in last.frames.single.boxes) b.name: b};
      expect(boxes['a']!.cells, ['1', '2', '3']);
      expect(boxes['p']!.points, 'a[1]');
      expect(boxes['h']!.points, '#1');
      expect(last.heap.single.cells, ['2', '?']);
      expect(last.heap.single.freed, isTrue);
    });

    test('decimals stay decimals (on the web 5.0 is an int; the C type decides)', () {
      final r = traceProgram(_main('    float f = 5.0;\n    double d = 4;\n    printf("%.1f %.2f\\n", f / 2, d / 8);'));
      expect(r.output, '2.5 0.50\n');
      expect(r.steps.last.frames.single.vars, {'f': '5.0', 'd': '4.0'});
    });

    test('scanf uses the given input; files live in memory', () {
      final r = traceProgram(_main('    int x;\n    scanf("%d", &x);\n    FILE *f = fopen("a.txt", "w");\n    fprintf(f, "%d\\n", x * 2);\n    fclose(f);'),
          input: '21\n');
      expect(r.steps.last.files, {'a.txt': '42\n'});
      expect(r.readInput, isTrue);
    });
  });

  group('stops with a reason', () {
    TraceIssue? issue(String body, [String input = '']) => traceProgram(_main(body), input: input).error?.kind;

    test('undefined behaviour is caught where it happens', () {
      expect(issue('    int x;\n    printf("%d\\n", x);'), TraceIssue.uninitialized);
      expect(issue('    int a[3] = {0};\n    a[3] = 1;'), TraceIssue.outOfBounds);
      expect(issue('    int *p = NULL;\n    *p = 1;'), TraceIssue.nullPointer);
      expect(issue('    int z = 0;\n    printf("%d\\n", 1 / z);'), TraceIssue.divByZero);
    });

    test('free, then use', () {
      final r = traceProgram('#include <stdlib.h>\nint main() {\n    int *p = malloc(sizeof(int));\n    free(p);\n    *p = 1;\n    return 0;\n}');
      expect(r.error?.kind, TraceIssue.afterFree);
      expect(r.error?.line, 5);
    });

    test('endless recursion and endless loops', () {
      expect(traceProgram('int f(int n) {\n    return f(n + 1);\n}\nint main() {\n    return f(0);\n}').error?.kind, TraceIssue.tooDeep);
      // Nothing changes in the loop, so its steps are one; it still stops.
      expect(traceProgram(_main('    while (1) {\n    }'), maxSteps: 50).hitStepLimit, isTrue);
      final counting = traceProgram(_main('    int i = 0;\n    while (1) {\n        i++;\n    }'), maxSteps: 50);
      expect(counting.hitStepLimit, isTrue);
      expect(counting.steps, hasLength(50));
    });

    test('code it can\'t follow says what, and syntax errors are told apart', () {
      expect(() => traceProgram(_main('    union u { int i; float f; } x;')), throwsA(isA<TraceUnsupported>().having((e) => e.what, 'what', 'union')));
      expect(() => traceProgram(_main('    int x = 1\n    x++;')), throwsA(isA<TraceUnsupported>().having((e) => e.syntax, 'syntax', isTrue)));
    });
  });

  group('in the editor', () {
    final l = lookupAppLocalizations(const Locale('tr'));

    test('a program that runs gives steps; input used is named', () {
      final t = traceOwnCode(_main('    int x;\n    scanf("%d", &x);\n    printf("%d\\n", x + 1);'), '41\n', l);
      expect(t, isA<OwnTraceSteps>());
      final s = t as OwnTraceSteps;
      expect(s.banner, contains('41'));
      expect(s.block.steps.map((s) => s.out).join(), '42\n');
    });

    test('a problem ends the trace with a note in the app\'s language', () {
      final t = traceOwnCode(_main('    int a[2] = {0};\n    a[5] = 1;'), '', l) as OwnTraceSteps;
      expect(t.block.steps.last.note, l.traceStopped(l.traceWhyOutOfBounds('a')));
      expect(t.block.steps.last.line, 5);
    });

    test('not enough input asks for a run first', () {
      final t = traceOwnCode(_main('    int x;\n    scanf("%d", &x);'), '', l) as OwnTraceSteps;
      expect(t.block.steps.last.note, l.traceNeedsInput);
    });

    test('code that doesn\'t compile or isn\'t supported gets a message, not a trace', () {
      expect((traceOwnCode(_main('    int x = ;'), '', l) as OwnTraceMessage).text, l.traceCantCompile);
      expect((traceOwnCode(_main('    goto end;\nend:\n    ;'), '', l) as OwnTraceMessage).text, l.traceNotSupported('goto', 4));
    });
  });
}
