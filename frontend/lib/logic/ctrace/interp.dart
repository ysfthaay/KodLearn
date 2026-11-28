// Trace your own code (docs/next-steps-plan.md, Phase 6): runs a small C
// program statement by statement and records each step in the same shape
// the lessons' hand-written traces use (TraceStep, TraceFrame, MemBox), so
// LessonTrace and LessonMemory draw it unchanged.
//
// Steps follow the lessons' conventions: the state right after a statement
// (or a loop or if condition) ran; one more step before a line calls one of
// the program's own functions; a `return` shows its frame before it goes.
//
// Memory is boxes of scalar slots, not bytes: pointers know which box and
// slot they point at, so they can be drawn as arrows. Reading memory as a
// different type, or anything else the model can't show honestly, stops
// with TraceUnsupported rather than guessing.

import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import '../../data/lessons.dart';
import 'lexer.dart';
import 'parser.dart';
import 'printf.dart';
import 'types.dart';

export 'lexer.dart' show TraceUnsupported;

/// The common runtime problems, which the app explains in its own words.
enum TraceIssue { uninitialized, outOfBounds, afterFree, gone, nullPointer, divByZero, tooDeep, noReturn, noTerminator, other }

/// The program did something C leaves undefined (or that would crash).
class TraceRuntimeError implements Exception {
  /// In English, for [TraceIssue.other] (and debugging).
  final String what;
  final int line;
  final TraceIssue kind;

  /// The variable or function it's about, when there is one.
  final String subject;
  const TraceRuntimeError(this.what, this.line, {this.kind = TraceIssue.other, this.subject = ''});
  @override
  String toString() => 'line $line: $what';
}

class TraceResult {
  final List<TraceStep> steps;
  final String output;
  final int? exitCode;

  /// Why the trace stopped early: a runtime problem, or the step limit.
  final TraceRuntimeError? error;
  final bool hitStepLimit;

  /// Whether the steps draw memory boxes (pointers, arrays, structs, heap)
  /// rather than plain variables.
  final bool memory;

  /// The program wanted more keyboard input than it was given.
  final bool ranOutOfInput;

  /// The program read some of the keyboard input it was given.
  final bool readInput;
  const TraceResult(this.steps, this.output, this.exitCode, this.error, this.hitStepLimit, this.memory,
      {this.ranOutOfInput = false, this.readInput = false});
}

/// Traces [code]. Throws [TraceUnsupported] for code it can't trace.
TraceResult traceProgram(String code, {String input = '', int maxSteps = 500}) {
  final prog = parse(code);
  return _Machine(prog, utf8.encode(input), maxSteps).run();
}

// ── Values and memory ──

sealed class Value {
  CType get type;
}

class IntV extends Value {
  final int v;
  @override
  final CType type;
  IntV(this.v, this.type);
}

class FltV extends Value {
  final double v;
  @override
  final CType type;
  FltV(this.v, this.type);
}

class PtrV extends Value {
  /// null for NULL.
  final Obj? obj;
  final int slot;
  final CType to;
  PtrV(this.obj, this.slot, this.to);
  @override
  CType get type => CType.pointer(to);
}

/// A struct's value, copied slot by slot.
class AggV extends Value {
  final List<Object?> slots;
  @override
  final CType type;
  AggV(this.slots, this.type);
}

/// A variable, a heap block or a string literal.
class Obj {
  final String name;

  /// null for a heap block that hasn't been used through a typed pointer yet.
  CType? type;
  List<Object?> slots;
  final String area; // stack, heap, global, literal
  final int addr;
  final int bytes;
  bool freed = false;
  bool alive = true;
  Obj(this.name, this.type, this.area, this.addr, {int? bytes, bool zero = false})
      : bytes = bytes ?? type!.size,
        slots = type == null ? [] : List<Object?>.filled(type.slots, zero ? 0 : null);
}

class LVal {
  final Obj obj;
  final int slot;
  final CType type;
  const LVal(this.obj, this.slot, this.type);
}

class _Frame {
  final String fn;
  final List<Obj> locals = [];
  final List<int> scopes = [];
  int siteLine = 0;
  bool before = false;
  final int sp;
  _Frame(this.fn, this.sp);
}

class _ReturnSignal {
  final Value? v;
  const _ReturnSignal(this.v);
}

class _BreakSignal {
  const _BreakSignal();
}

class _ContinueSignal {
  const _ContinueSignal();
}

class _StopSignal {
  const _StopSignal();
}

class _ExitSignal {
  final int code;
  const _ExitSignal(this.code);
}

/// Where scanf-like functions read from: stdin or an open file.
class _Src {
  final List<int> data;
  var pos = 0;
  var eof = false;
  _Src(this.data);
}

/// An open file (FILE *): its name, mode and position.
class _Handle extends _Src {
  final String name, mode;
  var open = true;
  _Handle(this.name, this.mode, super.data);
}

class _Machine {
  final Program prog;
  final _Src stdin;
  final files = <String, List<int>>{'veri.txt': utf8.encode('KodLearn\n')};

  /// Files the program has opened, in order: shown in every step after.
  final shownFiles = <String>[];
  final handles = <Obj, _Handle>{};
  final int maxSteps;
  final out = <int>[];
  var outMark = 0;
  final steps = <TraceStep>[];
  String? _lastSig;
  final frames = <_Frame>[];
  final globals = <String, Obj>{};
  final heap = <Obj>[];
  final statics = <Decl, Obj>{};
  var sp = 0x10;
  var hp = 0x1000;
  var heapCount = 0;
  var hitLimit = false;
  late final bool memory;
  _Machine(this.prog, List<int> input, this.maxSteps) : stdin = _Src(input);

  _Frame get frame => frames.last;

  TraceResult run() {
    final main = prog.functions['main'];
    if (main == null || main.body == null) throw const TraceUnsupported.syntax('a program without main');
    memory = _usesMemory();
    for (final g in prog.globals) {
      final o = Obj(g.name, g.type, 'global', 0, zero: true);
      globals[g.name] = o;
      if (g.init != null) _initialize(LVal(o, 0, g.type), g.init!, g.line);
    }
    int? exit;
    TraceRuntimeError? error;
    try {
      final v = _call(main, const [], main.line);
      exit = v is IntV ? v.v : 0;
    } on _ExitSignal catch (e) {
      exit = e.code;
    } on _StopSignal {
      hitLimit = true;
    } on TraceRuntimeError catch (e) {
      error = e;
      _flushOutput(e.line);
    } on StackOverflowError {
      error = TraceRuntimeError('too many calls inside each other', frames.isEmpty ? 0 : frame.siteLine, kind: TraceIssue.tooDeep);
    }
    return TraceResult(steps, utf8.decode(out, allowMalformed: true), exit, error, hitLimit, memory, ranOutOfInput: stdin.eof, readInput: stdin.pos > 0);
  }

  bool _usesMemory() {
    bool mem(CType t) => t.isPointer || t.isArray || t.isStruct;
    var found = prog.globals.any((g) => mem(g.type));
    void stmt(Stmt? s) {
      if (found || s == null) return;
      switch (s) {
        case Block(:final body):
          body.forEach(stmt);
        case DeclStmt(:final decls):
          if (decls.any((d) => mem(d.type))) found = true;
        case If(:final then, :final otherwise):
          stmt(then);
          stmt(otherwise);
        case While(:final body) || DoWhile(:final body):
          stmt(body);
        case For(:final init, :final body):
          stmt(init);
          stmt(body);
        case Switch(:final body):
          stmt(body);
        default:
          break;
      }
    }

    for (final f in prog.functions.values) {
      if (f.params.any((p) => mem(p.$2)) || mem(f.ret)) found = true;
      stmt(f.body);
    }
    return found;
  }

  // ── Steps ──

  void _site(int line) {
    frame.siteLine = line;
    frame.before = false;
  }

  /// Steps tried, counting the ones that changed nothing (an empty
  /// `while (1) {}` must still stop).
  var _tried = 0;

  void _step(int line, {bool force = false}) {
    if (++_tried > maxSteps * 20) throw const _StopSignal();
    final printed = utf8.decode(out.sublist(outMark), allowMalformed: true);
    final frs = [for (final f in frames) _snapFrame(f)];
    final hp = memory ? [for (final o in heap) _box(o, null)] : const <MemBox>[];
    final fl = {for (final n in shownFiles) n: utf8.decode(files[n]!, allowMalformed: true)};
    final sig = '${fl.entries.map((e) => '${e.key}=${e.value}').join('|')}|$line|${frs.map((f) => '${f.fn}:${f.vars}:${f.boxes.map((b) => '${b.name}=${b.signature}').join(',')}').join('/')}|${hp.map((b) => b.signature).join(',')}';
    if (!force && printed.isEmpty && sig == _lastSig) return;
    _lastSig = sig;
    outMark = out.length;
    steps.add(TraceStep(line: line, frames: frs, heap: hp, files: fl, out: printed));
    if (steps.length >= maxSteps) throw const _StopSignal();
  }

  void _flushOutput(int line) {
    if (out.length > outMark) _step(line, force: true);
  }

  TraceFrame _snapFrame(_Frame f) {
    if (!memory) {
      return TraceFrame(fn: f.fn, vars: {for (final o in f.locals) o.name: _show(o, 0, o.type!)});
    }
    return TraceFrame(fn: f.fn, boxes: [for (final o in f.locals) _box(o, f)]);
  }

  MemBox _box(Obj o, _Frame? own) {
    final t = o.type;
    final addr = '0x${o.addr.toRadixString(16)}';
    if (t == null) {
      return MemBox(name: o.name, addr: addr, type: 'void', size: o.bytes, cells: const ['?'], freed: o.freed);
    }
    if (t.isArray) {
      var leaf = t.of!;
      var n = t.count;
      while (leaf.isArray) {
        n *= leaf.count;
        leaf = leaf.of!;
      }
      if (leaf != t.of!) {
        final cells = [for (var i = 0; i < n; i++) _show(o, i * leaf.slots, leaf)];
        return MemBox(name: o.name, addr: addr, type: t.name, size: leaf.size, cells: cells, freed: o.freed);
      }
      final cells = [for (var i = 0; i < t.count; i++) _show(o, i * t.of!.slots, t.of!)];
      final asString = t.of!.isChar ? _cString(o, 0, t.count) : null;
      if (asString != null && asString.length == t.count - 1) {
        return MemBox(name: o.name, addr: addr, type: t.name, size: t.of!.size, chars: asString, freed: o.freed);
      }
      return MemBox(name: o.name, addr: addr, type: t.name, size: t.of!.size, cells: cells, freed: o.freed);
    }
    if (t.isStruct) {
      final fields = <String, String>{};
      for (final (n, ft) in t.struct!.fields) {
        fields[n] = _show(o, t.struct!.slotOf(n), ft);
      }
      return MemBox(name: o.name, addr: addr, type: t.name, size: t.size, fields: fields, freed: o.freed);
    }
    if (t.isPointer) {
      final v = o.slots[0];
      if (v is PtrV) {
        final target = v.obj;
        if (target == null) return MemBox(name: o.name, addr: addr, type: t.name, size: 8, points: 'NULL');
        final h = handles[target];
        if (h != null) return MemBox(name: o.name, addr: addr, type: t.name, size: 8, value: '${h.name} (${h.mode})');
        if (target.area == 'literal') {
          return MemBox(name: o.name, addr: addr, type: t.name, size: 8, value: _quote(_cString(target, v.slot, target.slots.length) ?? ''));
        }
        final inside = target.type != null && v.slot < target.slots.length;
        if (target.alive && target.area != 'global' && inside) {
          return MemBox(name: o.name, addr: addr, type: t.name, size: 8, points: _pathFor(target, v, own));
        }
        return MemBox(name: o.name, addr: addr, type: t.name, size: 8, value: '0x${(target.addr + v.slot * v.to.size).toRadixString(16)}');
      }
    }
    return MemBox(name: o.name, addr: addr, type: t.name, size: t.size, value: _show(o, 0, t), freed: o.freed);
  }

  /// Where a pointer points, as the lessons write it: `x`, `a[2]`, `o.yas`,
  /// `#1`, or `main:x` when a nearer frame has a box with the same name.
  String _pathFor(Obj target, PtrV v, _Frame? own) {
    var path = _path(target.type!, v.slot, v.to, target.name);
    if (target.area == 'stack' && own != null && !own.locals.contains(target)) {
      final holder = frames.lastWhere((f) => f.locals.contains(target), orElse: () => own);
      final ownIdx = frames.indexOf(own);
      final nearer = [own, ...frames.reversed.where((f) => f != own && frames.indexOf(f) > frames.indexOf(holder) && frames.indexOf(f) != ownIdx)];
      if (nearer.any((f) => f.locals.any((o) => o.name == target.name))) path = '${holder.fn}:$path';
    }
    return path;
  }

  String _path(CType t, int slot, CType to, String prefix) {
    if (slot == 0 && (t.same(to) || (t.isArray && t.of!.same(to)))) return prefix;
    if (t.isArray) {
      final i = slot ~/ t.of!.slots;
      return _path(t.of!, slot - i * t.of!.slots, to, '$prefix[$i]');
    }
    if (t.isStruct) {
      var start = 0;
      for (final (n, ft) in t.struct!.fields) {
        if (slot < start + ft.slots) return _path(ft, slot - start, to, '$prefix.$n');
        start += ft.slots;
      }
    }
    return prefix;
  }

  String _show(Obj o, int slot, CType t) {
    if (t.isArray && t.of!.isChar) {
      final s = _cString(o, slot, slot + t.count);
      if (s != null) return _quote(s);
    }
    if (t.isArray) {
      return '{${[for (var i = 0; i < t.count; i++) _show(o, slot + i * t.of!.slots, t.of!)].join(', ')}}';
    }
    if (t.isStruct) {
      return '{${[for (final (n, ft) in t.struct!.fields) _show(o, slot + t.struct!.slotOf(n), ft)].join(', ')}}';
    }
    final v = slot < o.slots.length ? o.slots[slot] : null;
    if (v == null) return '?';
    // By the declared type, not the Dart one: on the web 5.0 is an int.
    if (v is num && t.isFloat) return _num(v.toDouble(), t);
    if (v is num) return t.isChar ? _charLit(v.toInt()) : '${v.toInt()}';
    if (v is PtrV) {
      if (v.obj == null) return 'NULL';
      if (v.obj!.area == 'literal') return _quote(_cString(v.obj!, v.slot, v.obj!.slots.length) ?? '');
      final h = handles[v.obj];
      if (h != null) return '${h.name} (${h.mode})';
      return '→${_path(v.obj!.type ?? CType.void_, v.slot, v.to, v.obj!.name)}';
    }
    return '?';
  }

  static String _charLit(int c) {
    const esc = {0: r'\0', 10: r'\n', 9: r'\t', 13: r'\r', 39: r"\'", 92: r'\\'};
    if (esc.containsKey(c)) return "'${esc[c]}'";
    if (c >= 32 && c < 127) return "'${String.fromCharCode(c)}'";
    return '$c';
  }

  static String _num(double v, CType t) {
    if (v.isNaN) return 'nan';
    if (v.isInfinite) return v > 0 ? 'inf' : '-inf';
    if (t.base == 'float') {
      for (var p = 1; p <= 9; p++) {
        final s = v.toStringAsPrecision(p);
        if (_f32(double.parse(s)) == v) return _trimNum(s);
      }
    }
    // The same on the VM and the web (where 5.0.toString() is "5").
    if (v == v.truncateToDouble() && v.abs() < 1e16) return '${v.toInt()}.0';
    return v.toString();
  }

  static String _trimNum(String s) {
    if (s.contains('e')) return _num(double.parse(s), CType.double_);
    if (!s.contains('.')) return '$s.0';
    s = s.replaceFirst(RegExp(r'0+$'), '');
    return s.endsWith('.') ? '${s}0' : s;
  }

  static String _quote(String s) => '"${s.replaceAll('\\', r'\\').replaceAll('\n', r'\n').replaceAll('"', r'\"')}"';

  /// The C string starting at [slot], or null without a `\0` before [end].
  String? _cString(Obj o, int slot, int end) {
    final bytes = <int>[];
    for (var i = slot; i < end && i < o.slots.length; i++) {
      final c = o.slots[i];
      if (c is! int) return null;
      if (c == 0) return utf8.decode(bytes, allowMalformed: true);
      bytes.add(c & 0xFF);
    }
    return null;
  }

  // ── Statements ──

  Value? _call(FuncDef f, List<Value> args, int line) {
    final body = f.body;
    if (body == null) throw TraceUnsupported.syntax('${f.name} is declared but never defined', line);
    if (args.length != f.params.length) throw TraceRuntimeError('${f.name} needs ${f.params.length} values, got ${args.length}', line);
    if (frames.length > 200) throw TraceRuntimeError('too many calls inside each other (endless recursion?)', line, kind: TraceIssue.tooDeep);
    frames.add(_Frame(f.name, sp));
    frame.scopes.add(0);
    for (var i = 0; i < args.length; i++) {
      final (n, t) = f.params[i];
      final o = _newLocal(n, t);
      _store(LVal(o, 0, t), args[i], line);
    }
    // The call itself: the parameters have their values.
    if (f.name != 'main') {
      _site(f.line);
      _step(f.line);
    }
    Value? result;
    try {
      _block(body.body);
    } on _ReturnSignal catch (r) {
      result = r.v;
    }
    final done = frames.removeLast();
    for (final o in done.locals) {
      if (!statics.containsValue(o)) o.alive = false;
    }
    sp = done.sp;
    if (f.ret.isVoid) return null;
    if (result == null) {
      if (f.name == 'main') return IntV(0, CType.int_);
      throw TraceRuntimeError('${f.name} ended without returning a value', line, kind: TraceIssue.noReturn, subject: f.name);
    }
    return _convert(result, f.ret, line);
  }

  Obj _newLocal(String name, CType t) {
    sp = alignUp(sp, t.align < 4 ? (t.size >= 4 ? 4 : t.align) : t.align);
    final o = Obj(name, t, 'stack', sp);
    sp += t.size;
    frame.locals.add(o);
    return o;
  }

  void _block(List<Stmt> body) {
    final start = frame.locals.length;
    try {
      for (final s in body) {
        _exec(s);
      }
    } finally {
      _endScope(start);
    }
  }

  void _endScope(int start) {
    if (frames.isEmpty) return;
    final f = frame;
    while (f.locals.length > start) {
      final o = f.locals.removeLast();
      if (!statics.containsValue(o)) o.alive = false;
    }
  }

  bool _truthy(Value v, int line) => switch (v) {
        IntV(:final v) => v != 0,
        FltV(:final v) => v != 0,
        PtrV(:final obj) => obj != null,
        AggV() => throw TraceRuntimeError('a struct can\'t be used as a condition', line),
      };

  void _exec(Stmt s) {
    switch (s) {
      case Block(:final body):
        _block(body);
      case DeclStmt(:final decls):
        _site(s.line);
        for (final d in decls) {
          _declare(d);
        }
        if (decls.isNotEmpty) _step(s.line);
      case ExprStmt(:final e):
        _site(s.line);
        _eval(e);
        _step(s.line);
      case If(:final cond, :final then, :final otherwise):
        _site(s.line);
        final c = _truthy(_eval(cond), s.line);
        _step(s.line);
        if (c) {
          _scoped(then);
        } else if (otherwise != null) {
          _scoped(otherwise);
        }
      case While(:final cond, :final body):
        while (true) {
          _site(s.line);
          final c = _truthy(_eval(cond), s.line);
          _step(s.line);
          if (!c) break;
          try {
            _scoped(body);
          } on _BreakSignal {
            break;
          } on _ContinueSignal {
            continue;
          }
        }
      case DoWhile(:final body, :final cond, :final condLine):
        while (true) {
          try {
            _scoped(body);
          } on _BreakSignal {
            break;
          } on _ContinueSignal {
            // to the condition
          }
          _site(condLine);
          final c = _truthy(_eval(cond), condLine);
          _step(condLine);
          if (!c) break;
        }
      case For(:final init, :final cond, :final inc, :final body):
        final start = frame.locals.length;
        try {
          if (init is DeclStmt) {
            _site(s.line);
            for (final d in init.decls) {
              _declare(d);
            }
            _step(s.line);
          } else if (init is ExprStmt) {
            _site(s.line);
            _eval(init.e);
            _step(s.line);
          }
          while (true) {
            if (cond != null) {
              _site(s.line);
              final c = _truthy(_eval(cond), s.line);
              _step(s.line);
              if (!c) break;
            }
            try {
              _scoped(body);
            } on _BreakSignal {
              break;
            } on _ContinueSignal {
              // to the increment
            }
            if (inc != null) {
              _site(s.line);
              _eval(inc);
              _step(s.line);
            }
          }
        } finally {
          _endScope(start);
        }
      case Return(:final e):
        _site(s.line);
        final v = e == null ? null : _eval(e);
        _step(s.line);
        throw _ReturnSignal(v);
      case Break():
        _site(s.line);
        _step(s.line);
        throw const _BreakSignal();
      case Continue():
        _site(s.line);
        _step(s.line);
        throw const _ContinueSignal();
      case Switch(:final e, :final body):
        _site(s.line);
        final v = _eval(e);
        if (v is! IntV) throw TraceRuntimeError('switch needs a whole number', s.line);
        _step(s.line);
        var start = -1;
        for (var i = 0; i < body.body.length && start < 0; i++) {
          final st = body.body[i];
          if (st is CaseLabel && st.value != null && (_eval(st.value!) as IntV).v == v.v) start = i;
        }
        if (start < 0) start = body.body.indexWhere((st) => st is CaseLabel && st.value == null);
        if (start < 0) return;
        final scope = frame.locals.length;
        try {
          for (var i = start; i < body.body.length; i++) {
            _exec(body.body[i]);
          }
        } on _BreakSignal {
          // out of the switch
        } finally {
          _endScope(scope);
        }
      case CaseLabel() || Empty():
        break;
    }
  }

  /// A statement that is a branch or loop body gets its own scope.
  void _scoped(Stmt s) {
    if (s is Block) return _block(s.body);
    final start = frame.locals.length;
    try {
      _exec(s);
    } finally {
      _endScope(start);
    }
  }

  void _declare(Decl d) {
    if (d.isStatic) {
      final existing = statics[d];
      if (existing != null) {
        frame.locals.add(existing);
        return;
      }
    }
    var type = d.type;
    if (d.vla != null) {
      final n = _eval(d.vla!);
      if (n is! IntV || n.v <= 0) throw TraceRuntimeError('an array size must be a positive whole number', d.line);
      type = CType.array(type.of!, n.v);
    }
    final o = _newLocal(d.name, type);
    if (d.isStatic) {
      statics[d] = o;
      o.slots = List<Object?>.filled(type.slots, 0);
    }
    if (d.init != null) _initialize(LVal(o, 0, type), d.init!, d.line);
  }

  void _initialize(LVal lv, Expr init, int line) {
    final t = lv.type;
    if (t.isArray && init is StrLit && t.of!.isChar) {
      if (init.bytes.length > t.count) throw TraceRuntimeError('the text doesn\'t fit in ${t.name}', line);
      for (var i = 0; i < t.count; i++) {
        lv.obj.slots[lv.slot + i] = i < init.bytes.length ? _wrap(init.bytes[i], t.of!) : 0;
      }
      return;
    }
    if (init is InitList) {
      if (!t.isArray && !t.isStruct) {
        if (init.items.isEmpty) throw TraceRuntimeError('an empty { } for a single value', line);
        return _initialize(lv, init.items.first, line);
      }
      // Everything not listed is zero.
      _zero(lv.obj, lv.slot, t);
      if (t.isArray) {
        if (init.items.length > t.count) throw TraceRuntimeError('too many values for ${t.name}', line);
        for (var i = 0; i < init.items.length; i++) {
          _initialize(LVal(lv.obj, lv.slot + i * t.of!.slots, t.of!), init.items[i], line);
        }
      } else {
        final fields = t.struct!.fields;
        if (init.items.length > fields.length) throw TraceRuntimeError('too many values for ${t.name}', line);
        for (var i = 0; i < init.items.length; i++) {
          final (n, ft) = fields[i];
          _initialize(LVal(lv.obj, lv.slot + t.struct!.slotOf(n), ft), init.items[i], line);
        }
      }
      return;
    }
    if (t.isArray) throw TraceRuntimeError('an array needs { } or a text to start with', line);
    _store(lv, _eval(init), line);
  }

  void _zero(Obj o, int slot, CType t) {
    if (t.isArray) {
      for (var i = 0; i < t.count; i++) {
        _zero(o, slot + i * t.of!.slots, t.of!);
      }
    } else if (t.isStruct) {
      for (final (n, ft) in t.struct!.fields) {
        _zero(o, slot + t.struct!.slotOf(n), ft);
      }
    } else {
      o.slots[slot] = t.isFloat ? 0.0 : t.isPointer ? PtrV(null, 0, t.of!) : 0;
    }
  }

  // ── Memory access ──

  void _check(LVal lv, int line) {
    final o = lv.obj;
    if (o.freed) throw TraceRuntimeError('using memory after free', line, kind: TraceIssue.afterFree, subject: o.name);
    if (!o.alive) throw TraceRuntimeError('using ${o.name}, which no longer exists', line, kind: TraceIssue.gone, subject: o.name);
    if (o.type == null) throw TraceRuntimeError('using memory from malloc before giving it a type', line);
    if (lv.slot < 0 || lv.slot + lv.type.slots > o.slots.length) {
      throw TraceRuntimeError(o.type!.isArray ? 'outside the array ${o.name} (it has ${o.type!.count} elements)' : 'outside ${o.name}', line, kind: TraceIssue.outOfBounds, subject: o.name);
    }
    final there = _scalarAt(o.type!, lv.slot);
    final want = lv.type.isArray || lv.type.isStruct ? null : lv.type;
    if (want != null && there != null && !_compatible(there, want)) {
      throw TraceUnsupported('(${want.name}) ${there.name}', line);
    }
  }

  static bool _compatible(CType a, CType b) {
    if (a.isInteger && b.isInteger) return a.size == b.size;
    if (a.isFloat && b.isFloat) return a.base == b.base;
    return a.isPointer && b.isPointer;
  }

  CType? _scalarAt(CType t, int slot) {
    if (t.isArray) return _scalarAt(t.of!, slot % t.of!.slots);
    if (t.isStruct) {
      var start = 0;
      for (final (_, ft) in t.struct!.fields) {
        if (slot < start + ft.slots) return _scalarAt(ft, slot - start);
        start += ft.slots;
      }
      return null;
    }
    return t;
  }

  Value _load(LVal lv, int line) {
    _check(lv, line);
    final t = lv.type;
    if (t.isArray) return PtrV(lv.obj, lv.slot, t.of!);
    if (t.isStruct) {
      final s = lv.obj.slots.sublist(lv.slot, lv.slot + t.slots);
      return AggV(s, t);
    }
    final v = lv.obj.slots[lv.slot];
    if (v == null) {
      final name = _path(lv.obj.type!, lv.slot, t, lv.obj.name);
      throw TraceRuntimeError('$name is used before it gets a value', line, kind: TraceIssue.uninitialized, subject: name);
    }
    return _box2value(v, t);
  }

  Value _box2value(Object v, CType t) {
    // By the declared type, not the Dart one: on the web 5.0 is an int.
    if (v is num) return t.isFloat ? FltV(v.toDouble(), t) : IntV(v.toInt(), t);
    return v as PtrV;
  }

  void _store(LVal lv, Value v, int line) {
    _check(lv, line);
    final t = lv.type;
    if (t.isArray) throw TraceRuntimeError('an array can\'t be assigned with =; copy it element by element (or strcpy)', line);
    if (t.isStruct) {
      if (v is! AggV || !v.type.same(t)) throw TraceRuntimeError('assigning a different type to ${t.name}', line);
      for (var i = 0; i < v.slots.length; i++) {
        lv.obj.slots[lv.slot + i] = v.slots[i];
      }
      return;
    }
    final c = _convert(v, t, line);
    lv.obj.slots[lv.slot] = switch (c) {
      IntV(:final v) => v,
      FltV(:final v) => v,
      PtrV() => c,
      AggV() => throw TraceRuntimeError('a struct where a single value is needed', line),
    };
  }

  static double _f32(double v) => (Float32List(1)..[0] = v)[0];

  int _wrap(int v, CType t) {
    if (t.base == '_Bool') return v != 0 ? 1 : 0;
    final bits = t.size * 8;
    if (bits >= 64) return v;
    return t.unsigned ? v.toUnsigned(bits) : v.toSigned(bits);
  }

  Value _convert(Value v, CType t, int line) {
    if (t.isVoid) return v;
    if (t.isInteger) {
      return switch (v) {
        IntV(:final v) => IntV(_wrap(v, t), t),
        FltV(:final v) => t.base == '_Bool'
            ? IntV(v != 0 ? 1 : 0, t)
            : v.isFinite
                ? IntV(_wrap(v.truncate(), t), t)
                : throw TraceRuntimeError('$v doesn\'t fit in ${t.name}', line),
        PtrV(:final obj) => t.base == '_Bool' ? IntV(obj == null ? 0 : 1, t) : throw TraceUnsupported('(long) pointer', line),
        AggV() => throw TraceRuntimeError('a struct where a number is needed', line),
      };
    }
    if (t.isFloat) {
      return switch (v) {
        IntV(:final v, :final type) => FltV(_fl(type.unsigned && v < 0 ? v.toUnsigned(64).toDouble() : v.toDouble(), t), t),
        FltV(:final v) => FltV(_fl(v, t), t),
        _ => throw TraceRuntimeError('a pointer or struct where a number is needed', line),
      };
    }
    if (t.isPointer) {
      switch (v) {
        case IntV(:final v):
          if (v == 0) return PtrV(null, 0, t.of!);
          throw TraceUnsupported('pointer = number', line);
        case PtrV(:final obj, :final slot):
          if (obj == null) return PtrV(null, 0, t.of!);
          if (obj.area == 'heap' && obj.type == null && !t.of!.isVoid) {
            final n = obj.bytes ~/ t.of!.size;
            if (n < 1) throw TraceRuntimeError('the malloc block is smaller than one ${t.of!.name}', line);
            obj.type = n == 1 ? t.of! : CType.array(t.of!, n);
            obj.slots = List<Object?>.filled(obj.type!.slots, obj.slots.isNotEmpty ? obj.slots.first : null);
          }
          return PtrV(obj, slot, t.of!);
        default:
          throw TraceRuntimeError('a struct where a pointer is needed', line);
      }
    }
    if (t.isStruct) {
      if (v is AggV && v.type.same(t)) return v;
      throw TraceRuntimeError('a different type where ${t.name} is needed', line);
    }
    throw TraceUnsupported('(${t.name})', line);
  }

  double _fl(double v, CType t) => t.base == 'float' ? _f32(v) : v;

  // ── Expressions ──

  CType _promote(CType t) => t.isInteger && t.size < 4 ? CType.int_ : t;

  CType _common(CType a, CType b) {
    if (a.isFloat || b.isFloat) return a.base == 'double' || b.base == 'double' ? CType.double_ : CType.float;
    a = _promote(a);
    b = _promote(b);
    if (a.size != b.size) return a.size > b.size ? a : b;
    return a.unsigned ? a : b;
  }

  LVal _lval(Expr e) {
    switch (e) {
      case Ident(:final name, :final line):
        for (final o in frame.locals.reversed) {
          if (o.name == name) return LVal(o, 0, o.type!);
        }
        final g = globals[name];
        if (g != null) return LVal(g, 0, g.type!);
        throw TraceRuntimeError('$name isn\'t declared', line);
      case Unary(op: '*', :final e, :final line):
        final p = _eval(e);
        if (p is! PtrV) throw TraceRuntimeError('* needs a pointer', line);
        if (p.obj == null) throw TraceRuntimeError('following a NULL pointer', line, kind: TraceIssue.nullPointer);
        if (p.to.isVoid) throw TraceRuntimeError('following a void * pointer', line);
        return LVal(p.obj!, p.slot, p.to);
      case Index(:final a, :final i, :final line):
        final base = _eval(a), idx = _eval(i);
        final (p, n) = base is PtrV ? (base, idx) : (idx, base);
        if (p is! PtrV || n is! IntV) throw TraceRuntimeError('[ ] needs an array and a whole number', line);
        if (p.obj == null) throw TraceRuntimeError('following a NULL pointer', line, kind: TraceIssue.nullPointer);
        final lv = LVal(p.obj!, p.slot + n.v * p.to.slots, p.to);
        _check(lv, line);
        return lv;
      case Member(:final e, :final name, :final arrow, :final line):
        late LVal base;
        if (arrow) {
          final p = _eval(e);
          if (p is! PtrV || !p.to.isStruct) throw TraceRuntimeError('-> needs a pointer to a struct', line);
          if (p.obj == null) throw TraceRuntimeError('following a NULL pointer', line, kind: TraceIssue.nullPointer);
          base = LVal(p.obj!, p.slot, p.to);
        } else {
          base = _lval(e);
          if (!base.type.isStruct) throw TraceRuntimeError('. needs a struct', line);
        }
        final st = base.type.struct!;
        final ft = st.fieldType(name);
        if (ft == null) throw TraceRuntimeError('${base.type.name} has no field $name', line);
        return LVal(base.obj, base.slot + st.slotOf(name), ft);
      default:
        throw TraceRuntimeError('this can\'t be assigned to', e.line);
    }
  }

  Value _eval(Expr e) {
    switch (e) {
      case IntLit(:final value, :final type):
        return IntV(value, type);
      case FloatLit(:final value, :final type):
        return FltV(_fl(value, type), type);
      case StrLit(:final bytes):
        final o = Obj('"…"', CType.array(CType.char, bytes.length + 1), 'literal', 0);
        for (var i = 0; i <= bytes.length; i++) {
          o.slots[i] = i < bytes.length ? (bytes[i] > 127 ? bytes[i] - 256 : bytes[i]) : 0;
        }
        return PtrV(o, 0, CType.char);
      case Ident() || Index() || Member() || Unary(op: '*'):
        final lv = _lval(e);
        return _load(lv, e.line);
      case Unary(:final op, e: final x, :final line):
        switch (op) {
          case '&':
            final lv = _lval(x);
            return PtrV(lv.obj, lv.slot, lv.type);
          case '++' || '--':
            final lv = _lval(x);
            final old = _load(lv, line);
            _store(lv, _arith(op == '++' ? '+' : '-', old, IntV(1, CType.int_), line), line);
            return _load(lv, line);
          case '!':
            return IntV(_truthy(_eval(x), line) ? 0 : 1, CType.int_);
          default:
            final v = _eval(x);
            if (v is IntV) {
              final t = _promote(v.type);
              return IntV(_wrap(switch (op) { '-' => -v.v, '~' => ~v.v, _ => v.v }, t), t);
            }
            if (v is FltV && op != '~') return FltV(op == '-' ? -v.v : v.v, v.type);
            throw TraceRuntimeError('$op needs a number', line);
        }
      case Postfix(:final op, e: final x, :final line):
        final lv = _lval(x);
        final old = _load(lv, line);
        _store(lv, _arith(op == '++' ? '+' : '-', old, IntV(1, CType.int_), line), line);
        return old;
      case Binary(:final op, :final l, :final r, :final line):
        if (op == '&&') return IntV(_truthy(_eval(l), line) && _truthy(_eval(r), line) ? 1 : 0, CType.int_);
        if (op == '||') return IntV(_truthy(_eval(l), line) || _truthy(_eval(r), line) ? 1 : 0, CType.int_);
        return _arith(op, _eval(l), _eval(r), line);
      case Assign(:final op, :final l, :final r, :final line):
        final lv = _lval(l);
        if (op == '=') {
          if (lv.type.isArray) throw TraceRuntimeError('an array can\'t be assigned with =; copy it element by element (or strcpy)', line);
          final v = _eval(r);
          _store(lv, v, line);
        } else {
          final old = _load(lv, line);
          _store(lv, _arith(op, old, _eval(r), line), line);
        }
        return _load(lv, line);
      case Cond(:final c, :final a, :final b, :final line):
        return _truthy(_eval(c), line) ? _eval(a) : _eval(b);
      case Comma(:final l, :final r):
        _eval(l);
        return _eval(r);
      case Cast(:final type, e: final x, :final line):
        final v = _eval(x);
        if (type.isVoid) return IntV(0, CType.int_);
        return _convert(v, type, line);
      case SizeofType(:final type):
        return IntV(type.size, CType.ulong);
      case SizeofExpr(e: final x):
        return IntV(_typeOf(x).size, CType.ulong);
      case Call():
        return _callExpr(e) ?? IntV(0, CType.void_);
      case InitList(:final line):
        throw TraceRuntimeError('{ } is only for starting values', line);
    }
  }

  /// The type of an expression without running it (for sizeof).
  CType _typeOf(Expr e) {
    switch (e) {
      case Ident(:final name, :final line):
        for (final o in frame.locals.reversed) {
          if (o.name == name) return o.type!;
        }
        return globals[name]?.type ?? (throw TraceRuntimeError('$name isn\'t declared', line));
      case IntLit(:final type) || FloatLit(:final type):
        return type;
      case StrLit(:final bytes):
        return CType.array(CType.char, bytes.length + 1);
      case Unary(op: '*', :final e):
        final t = _typeOf(e);
        return t.isPointer || t.isArray ? t.of! : t;
      case Index(:final a):
        final t = _typeOf(a);
        return t.of ?? t;
      case Member(:final e, :final name, :final arrow):
        var t = _typeOf(e);
        if (arrow) t = t.of!;
        return t.struct?.fieldType(name) ?? CType.int_;
      case Cast(:final type):
        return type;
      case Unary(op: '&', :final e):
        return CType.pointer(_typeOf(e));
      default:
        throw TraceUnsupported('sizeof', e.line);
    }
  }

  Value _arith(String op, Value a, Value b, int line) {
    // Pointers.
    if (a is PtrV || b is PtrV) {
      if (a is PtrV && b is IntV && (op == '+' || op == '-')) return _offset(a, op == '+' ? b.v : -b.v, line);
      if (b is PtrV && a is IntV && op == '+') return _offset(b, a.v, line);
      if (a is PtrV && b is PtrV) {
        if (op == '-') {
          if (a.obj != b.obj) throw TraceRuntimeError('subtracting pointers into different arrays', line);
          return IntV((a.slot - b.slot) ~/ a.to.slots, CType.long);
        }
        final same = a.obj == b.obj;
        if (op == '==' || op == '!=') {
          final eq = same && (a.obj == null || a.slot == b.slot);
          return IntV((op == '==') == eq ? 1 : 0, CType.int_);
        }
        if (!same) throw TraceRuntimeError('comparing pointers into different arrays', line);
        return IntV(_cmp(op, a.slot.compareTo(b.slot)) ? 1 : 0, CType.int_);
      }
      if ((op == '==' || op == '!=') && (a is IntV && a.v == 0 || b is IntV && b.v == 0)) {
        final p = (a is PtrV ? a : b) as PtrV;
        return IntV((op == '==') == (p.obj == null) ? 1 : 0, CType.int_);
      }
      throw TraceRuntimeError('$op doesn\'t work on a pointer here', line);
    }
    if (a is AggV || b is AggV) throw TraceRuntimeError('$op doesn\'t work on a struct', line);
    final t = _common(a.type, b.type);
    if (t.isFloat) {
      final x = (a is IntV ? (_convert(a, t, line) as FltV).v : (a as FltV).v), y = (b is IntV ? (_convert(b, t, line) as FltV).v : (b as FltV).v);
      switch (op) {
        case '+':
          return FltV(_fl(x + y, t), t);
        case '-':
          return FltV(_fl(x - y, t), t);
        case '*':
          return FltV(_fl(x * y, t), t);
        case '/':
          return FltV(_fl(x / y, t), t);
        case '<' || '>' || '<=' || '>=' || '==' || '!=':
          return IntV(_cmpF(op, x, y) ? 1 : 0, CType.int_);
        default:
          throw TraceRuntimeError('$op needs whole numbers', line);
      }
    }
    var x = (a as IntV).v, y = (b as IntV).v;
    if (t.unsigned) {
      x = _wrap(x, t);
      y = _wrap(y, t);
    }
    if (op == '<<' || op == '>>') {
      final lt = _promote(a.type);
      if (y < 0 || y >= lt.size * 8) throw TraceRuntimeError('shifting by $y', line);
      return IntV(_wrap(op == '<<' ? a.v << y : (lt.unsigned ? _wrap(a.v, lt) : a.v) >> y, lt), lt);
    }
    switch (op) {
      case '+':
        return IntV(_wrap(x + y, t), t);
      case '-':
        return IntV(_wrap(x - y, t), t);
      case '*':
        return IntV(_wrap(x * y, t), t);
      case '/' || '%':
        if (y == 0) throw TraceRuntimeError(op == '/' ? 'dividing by zero' : '% by zero', line, kind: TraceIssue.divByZero);
        return IntV(_wrap(op == '/' ? x ~/ y : x.remainder(y), t), t);
      case '&':
        return IntV(_wrap(x & y, t), t);
      case '|':
        return IntV(_wrap(x | y, t), t);
      case '^':
        return IntV(_wrap(x ^ y, t), t);
      case '<' || '>' || '<=' || '>=' || '==' || '!=':
        return IntV(_cmp(op, x.compareTo(y)) ? 1 : 0, CType.int_);
    }
    throw TraceUnsupported('the operator $op', line);
  }

  static bool _cmp(String op, int c) => switch (op) { '<' => c < 0, '>' => c > 0, '<=' => c <= 0, '>=' => c >= 0, '==' => c == 0, _ => c != 0 };

  static bool _cmpF(String op, double x, double y) =>
      switch (op) { '<' => x < y, '>' => x > y, '<=' => x <= y, '>=' => x >= y, '==' => x == y, _ => x != y };

  PtrV _offset(PtrV p, int n, int line) {
    if (p.obj == null) throw TraceRuntimeError('moving a NULL pointer', line, kind: TraceIssue.nullPointer);
    if (p.to.isVoid) throw TraceUnsupported('void * + n', line);
    final slot = p.slot + n * p.to.slots;
    // One past the end is allowed; using it isn't (checked on access).
    if (slot < 0 || slot > p.obj!.slots.length) throw TraceRuntimeError('the pointer moved outside ${p.obj!.name}', line, kind: TraceIssue.outOfBounds, subject: p.obj!.name);
    return PtrV(p.obj, slot, p.to);
  }

  // ── Calls ──

  Value? _callExpr(Call c) {
    final f = prog.functions[c.fn];
    if (f != null && f.body != null) {
      final args = <Value>[];
      for (var i = 0; i < c.args.length; i++) {
        final v = _eval(c.args[i]);
        args.add(i < f.params.length ? _convert(v, f.params[i].$2, c.line) : v);
      }
      if (!frame.before) {
        frame.before = true;
        _step(frame.siteLine);
      }
      final site = frame.siteLine;
      final r = _call(f, args, c.line);
      frame.siteLine = site;
      return r;
    }
    return _builtin(c);
  }

  List<Value> _args(Call c, int n, {bool atLeast = false}) {
    if (atLeast ? c.args.length < n : c.args.length != n) throw TraceRuntimeError('${c.fn} needs $n value${n == 1 ? '' : 's'}', c.line);
    return [for (final a in c.args) _eval(a)];
  }

  double _d(Value v, int line) => switch (v) {
        IntV(:final v) => v.toDouble(),
        FltV(:final v) => v,
        _ => throw TraceRuntimeError('a number is needed', line),
      };

  int _i(Value v, int line) => switch (v) {
        IntV(:final v) => v,
        _ => throw TraceRuntimeError('a whole number is needed', line),
      };

  PtrV _p(Value v, int line) {
    if (v is PtrV) {
      if (v.obj == null) throw TraceRuntimeError('a NULL pointer was passed', line, kind: TraceIssue.nullPointer);
      return v;
    }
    throw TraceRuntimeError('a pointer is needed', line);
  }

  /// The bytes of the C string at [p], checked.
  List<int> _str(PtrV p, int line) {
    final o = p.obj!;
    if (o.freed) throw TraceRuntimeError('using memory after free', line, kind: TraceIssue.afterFree, subject: o.name);
    if (!o.alive) throw TraceRuntimeError('using ${o.name}, which no longer exists', line, kind: TraceIssue.gone, subject: o.name);
    final r = <int>[];
    for (var i = p.slot;; i++) {
      if (i >= o.slots.length) throw TraceRuntimeError('${o.name} has no \\0 at its end', line, kind: TraceIssue.noTerminator, subject: o.name);
      final c = o.slots[i];
      if (c == null) throw TraceRuntimeError('${o.name} has no \\0 (part of it has no value)', line, kind: TraceIssue.noTerminator, subject: o.name);
      if (c is! int) throw TraceUnsupported('%s', line);
      if (c == 0) return r;
      r.add(c & 0xFF);
    }
  }

  void _writeStr(PtrV p, List<int> bytes, int line) {
    for (var i = 0; i <= bytes.length; i++) {
      final lv = LVal(p.obj!, p.slot + i, CType.char);
      if (p.obj!.area == 'literal') throw TraceRuntimeError('changing a string literal', line);
      if (lv.slot >= p.obj!.slots.length) throw TraceRuntimeError('the text doesn\'t fit in ${p.obj!.name}', line, kind: TraceIssue.outOfBounds, subject: p.obj!.name);
      _check(lv, line);
      final b = i < bytes.length ? bytes[i] : 0;
      p.obj!.slots[lv.slot] = b > 127 ? b - 256 : b;
    }
  }

  Value? _builtin(Call c) {
    final line = c.line;
    switch (c.fn) {
      case 'printf':
        final a = _args(c, 1, atLeast: true);
        final fmt = _str(_p(a[0], line), line);
        final s = formatC(fmt, a.sublist(1), (p) => _str(_p(p, line), line), line, _ptrAddr);
        out.addAll(s);
        return IntV(s.length, CType.int_);
      case 'sprintf':
        final a = _args(c, 2, atLeast: true);
        final fmt = _str(_p(a[1], line), line);
        final s = formatC(fmt, a.sublist(2), (p) => _str(_p(p, line), line), line, _ptrAddr);
        _writeStr(_p(a[0], line), s, line);
        return IntV(s.length, CType.int_);
      case 'puts':
        final a = _args(c, 1);
        out
          ..addAll(_str(_p(a[0], line), line))
          ..add(10);
        return IntV(1, CType.int_);
      case 'putchar':
        final a = _args(c, 1);
        out.add(_i(a[0], line) & 0xFF);
        return a[0];
      case 'scanf':
        return _scanf(c, stdin, 0);
      case 'getchar':
        _args(c, 0);
        if (stdin.pos >= stdin.data.length) {
          stdin.eof = true;
          return IntV(-1, CType.int_);
        }
        return IntV(stdin.data[stdin.pos++], CType.int_);
      case 'strlen':
        return IntV(_str(_p(_args(c, 1)[0], line), line).length, CType.ulong);
      case 'strcpy' || 'strcat':
        final a = _args(c, 2);
        final dst = _p(a[0], line);
        final src = _str(_p(a[1], line), line);
        if (c.fn == 'strcpy') {
          _writeStr(dst, src, line);
        } else {
          final cur = _str(dst, line);
          _writeStr(PtrV(dst.obj, dst.slot + cur.length, dst.to), src, line);
        }
        return dst;
      case 'strncpy':
        final a = _args(c, 3);
        final dst = _p(a[0], line);
        final src = _str(_p(a[1], line), line);
        final n = _i(a[2], line);
        for (var i = 0; i < n; i++) {
          final lv = LVal(dst.obj!, dst.slot + i, CType.char);
          _check(lv, line);
          dst.obj!.slots[lv.slot] = i < src.length ? (src[i] > 127 ? src[i] - 256 : src[i]) : 0;
        }
        return dst;
      case 'strcmp' || 'strncmp':
        final a = _args(c, c.fn == 'strcmp' ? 2 : 3);
        var x = _str(_p(a[0], line), line), y = _str(_p(a[1], line), line);
        if (c.fn == 'strncmp') {
          final n = _i(a[2], line);
          x = x.take(n).toList();
          y = y.take(n).toList();
        }
        for (var i = 0;; i++) {
          final cx = i < x.length ? x[i] : 0, cy = i < y.length ? y[i] : 0;
          if (cx != cy || cx == 0) return IntV((cx - cy).sign, CType.int_);
        }
      case 'strchr':
        final a = _args(c, 2);
        final p = _p(a[0], line);
        final s = _str(p, line);
        final ch = _i(a[1], line) & 0xFF;
        final i = ch == 0 ? s.length : s.indexOf(ch);
        return i < 0 ? PtrV(null, 0, CType.char) : PtrV(p.obj, p.slot + i, CType.char);
      case 'toupper' || 'tolower':
        final ch = _i(_args(c, 1)[0], line);
        if (c.fn == 'toupper' && ch >= 97 && ch <= 122) return IntV(ch - 32, CType.int_);
        if (c.fn == 'tolower' && ch >= 65 && ch <= 90) return IntV(ch + 32, CType.int_);
        return IntV(ch, CType.int_);
      case 'isdigit' || 'isalpha' || 'isspace' || 'isupper' || 'islower' || 'isalnum' || 'ispunct':
        final ch = _i(_args(c, 1)[0], line);
        final s = ch >= 0 && ch < 128 ? String.fromCharCode(ch) : '';
        final yes = switch (c.fn) {
          'isdigit' => RegExp(r'^[0-9]$').hasMatch(s),
          'isalpha' => RegExp(r'^[A-Za-z]$').hasMatch(s),
          'isalnum' => RegExp(r'^[A-Za-z0-9]$').hasMatch(s),
          'isupper' => RegExp(r'^[A-Z]$').hasMatch(s),
          'islower' => RegExp(r'^[a-z]$').hasMatch(s),
          'ispunct' => ch > 32 && ch < 127 && !RegExp(r'^[A-Za-z0-9]$').hasMatch(s),
          _ => ' \t\n\r\f\v'.contains(s) && s.isNotEmpty,
        };
        return IntV(yes ? 1 : 0, CType.int_);
      case 'abs' || 'labs':
        final v = _i(_args(c, 1)[0], line);
        return IntV(v.abs(), c.fn == 'abs' ? CType.int_ : CType.long);
      case 'sqrt' || 'fabs' || 'floor' || 'ceil' || 'round' || 'sin' || 'cos' || 'tan' || 'log' || 'log10' || 'exp' || 'trunc':
        final x = _d(_args(c, 1)[0], line);
        final r = switch (c.fn) {
          'sqrt' => math.sqrt(x),
          'fabs' => x.abs(),
          'floor' => x.floorToDouble(),
          'ceil' => x.ceilToDouble(),
          'round' => x.roundToDouble(),
          'trunc' => x.truncateToDouble(),
          'sin' => math.sin(x),
          'cos' => math.cos(x),
          'tan' => math.tan(x),
          'log' => math.log(x),
          'log10' => math.log(x) / math.ln10,
          _ => math.exp(x),
        };
        return FltV(r, CType.double_);
      case 'pow' || 'fmod':
        final a = _args(c, 2);
        final x = _d(a[0], line), y = _d(a[1], line);
        return FltV(c.fn == 'pow' ? math.pow(x, y).toDouble() : x.remainder(y), CType.double_);
      case 'malloc' || 'calloc':
        final a = _args(c, c.fn == 'malloc' ? 1 : 2);
        final n = c.fn == 'malloc' ? _i(a[0], line) : _i(a[0], line) * _i(a[1], line);
        if (n <= 0) throw TraceRuntimeError('${c.fn} of $n bytes', line);
        final o = Obj('#${++heapCount}', null, 'heap', hp, bytes: n);
        if (c.fn == 'calloc') o.slots = [0];
        hp = alignUp(hp + n, 16);
        heap.add(o);
        return PtrV(o, 0, CType.void_);
      case 'free':
        final p = _args(c, 1)[0];
        if (p is! PtrV) throw TraceRuntimeError('free needs a pointer', line);
        if (p.obj == null) return null;
        if (p.obj!.area != 'heap' || p.slot != 0) throw TraceRuntimeError('free only takes what malloc gave', line);
        if (p.obj!.freed) throw TraceRuntimeError('freeing the same block twice', line, kind: TraceIssue.afterFree, subject: p.obj!.name);
        p.obj!.freed = true;
        return null;
      case 'exit':
        final code = _i(_args(c, 1)[0], line);
        _step(frame.siteLine);
        throw _ExitSignal(code);
      case 'realloc' || 'memcpy' || 'memset' || 'rand' || 'srand' || 'time':
        throw TraceUnsupported('${c.fn}()', line);
      case 'fopen':
        final a = _args(c, 2);
        final name = utf8.decode(_str(_p(a[0], line), line), allowMalformed: true);
        final mode = utf8.decode(_str(_p(a[1], line), line), allowMalformed: true);
        final fileType = _fileType.of!;
        if (!RegExp(r'^[rwa]\+?b?$').hasMatch(mode)) throw TraceRuntimeError('fopen mode "$mode"', line);
        if (mode.startsWith('r') && !files.containsKey(name)) return PtrV(null, 0, fileType);
        if (mode.startsWith('w')) files[name] = <int>[];
        final data = files.putIfAbsent(name, () => <int>[]);
        final o = Obj(name, fileType, 'file', hp);
        hp += 16;
        final h = _Handle(name, mode, data);
        if (mode.startsWith('a')) h.pos = data.length;
        handles[o] = h;
        if (!shownFiles.contains(name)) shownFiles.add(name);
        return PtrV(o, 0, fileType);
      case 'fclose':
        _file(_args(c, 1)[0], line).open = false;
        return IntV(0, CType.int_);
      case 'feof':
        return IntV(_file(_args(c, 1)[0], line).eof ? 1 : 0, CType.int_);
      case 'fprintf':
        final a = _args(c, 2, atLeast: true);
        final h = _file(a[0], line, write: true);
        final s = formatC(_str(_p(a[1], line), line), a.sublist(2), (p) => _str(_p(p, line), line), line, _ptrAddr);
        _fileWrite(h, s);
        return IntV(s.length, CType.int_);
      case 'fputs':
        final a = _args(c, 2);
        _fileWrite(_file(a[1], line, write: true), _str(_p(a[0], line), line));
        return IntV(1, CType.int_);
      case 'fputc':
        final a = _args(c, 2);
        _fileWrite(_file(a[1], line, write: true), [_i(a[0], line) & 0xFF]);
        return a[0];
      case 'fgetc':
        final h = _file(_args(c, 1)[0], line, read: true);
        if (h.pos >= h.data.length) {
          h.eof = true;
          return IntV(-1, CType.int_);
        }
        return IntV(h.data[h.pos++], CType.int_);
      case 'fgets':
        final a = _args(c, 3);
        final buf = _p(a[0], line);
        final n = _i(a[1], line);
        final h = _file(a[2], line, read: true);
        if (h.pos >= h.data.length) {
          h.eof = true;
          return PtrV(null, 0, CType.char);
        }
        final got = <int>[];
        while (got.length < n - 1 && h.pos < h.data.length) {
          final b = h.data[h.pos++];
          got.add(b);
          if (b == 10) break;
        }
        _writeStr(buf, got, line);
        return buf;
      case 'fscanf':
        final a = _args(c, 2, atLeast: true);
        return _scanf(c, _file(a[0], line, read: true), 1);
      default:
        throw prog.functions.containsKey(c.fn) ? TraceUnsupported.syntax('${c.fn} is declared but never defined', line) : TraceUnsupported('${c.fn}()', line);
    }
  }

  static final _fileType = CType.pointer(CType.structOf(StructDef('_IO_FILE')));

  _Handle _file(Value v, int line, {bool read = false, bool write = false}) {
    if (v is! PtrV || v.obj == null) throw TraceRuntimeError(v is PtrV ? 'the file pointer is NULL (fopen failed?)' : 'a FILE * is needed', line, kind: v is PtrV ? TraceIssue.nullPointer : TraceIssue.other);
    final h = handles[v.obj];
    if (h == null) throw TraceRuntimeError('a FILE * is needed', line);
    if (!h.open) throw TraceRuntimeError('using ${h.name} after fclose', line);
    if (read && !(h.mode.startsWith('r') || h.mode.contains('+'))) throw TraceRuntimeError('${h.name} is open for writing ("${h.mode}"), not reading', line);
    if (write && h.mode.startsWith('r') && !h.mode.contains('+')) throw TraceRuntimeError('${h.name} is open for reading ("r"), not writing', line);
    return h;
  }

  void _fileWrite(_Handle h, List<int> bytes) {
    if (h.mode.startsWith('a')) h.pos = h.data.length;
    for (final b in bytes) {
      if (h.pos < h.data.length) {
        h.data[h.pos] = b;
      } else {
        h.data.add(b);
      }
      h.pos++;
    }
  }

  String _ptrAddr(Value v) => v is PtrV && v.obj != null ? '0x${(v.obj!.addr + v.slot * v.to.size).toRadixString(16)}' : '(nil)';

  Value _scanf(Call c, _Src src, int fmtArg) {
    final line = c.line;
    final a = _args(c, fmtArg + 1, atLeast: true);
    final fmt = _str(_p(a[fmtArg], line), line);
    var argi = fmtArg + 1, count = 0;
    final input = src.data;
    var inPos = src.pos;
    bool atEnd() {
      if (inPos >= input.length) src.eof = true;
      return inPos >= input.length;
    }
    void skipWs() {
      while (!atEnd() && ' \t\n\r\f\v'.codeUnits.contains(input[inPos])) {
        inPos++;
      }
    }

    Value done(int n) {
      src.pos = inPos;
      return IntV(n, CType.int_);
    }

    LVal target(CType t) {
      if (argi >= a.length) throw TraceRuntimeError('scanf has more % than places to write to', line);
      final p = a[argi++];
      if (p is! PtrV || p.obj == null) throw TraceRuntimeError('scanf needs addresses (&x)', line);
      return LVal(p.obj!, p.slot, t);
    }

    for (var i = 0; i < fmt.length; i++) {
      final f = fmt[i];
      if (' \t\n'.codeUnits.contains(f)) {
        skipWs();
        continue;
      }
      if (f != 37) {
        if (atEnd() || input[inPos] != f) break;
        inPos++;
        continue;
      }
      i++;
      var long = false;
      var width = 0;
      while (i < fmt.length && fmt[i] >= 48 && fmt[i] <= 57) {
        width = width * 10 + fmt[i] - 48;
        i++;
      }
      while (i < fmt.length && (fmt[i] == 108 || fmt[i] == 104)) {
        long = fmt[i] == 108;
        i++;
      }
      if (i >= fmt.length) break;
      final conv = String.fromCharCode(fmt[i]);
      if (conv == '%') {
        skipWs();
        if (atEnd() || input[inPos] != 37) break;
        inPos++;
        continue;
      }
      if (conv == 'c') {
        if (atEnd()) return done(count == 0 ? -1 : count);
        _store(target(CType.char), IntV(input[inPos++], CType.int_), line);
        count++;
        continue;
      }
      skipWs();
      if (atEnd()) return done(count == 0 ? -1 : count);
      final start = inPos;
      bool more(int n) => width == 0 || n < width;
      switch (conv) {
        case 'd' || 'i' || 'u':
          var j = inPos;
          if (j < input.length && (input[j] == 45 || input[j] == 43) && more(j - start)) j++;
          final digits = j;
          while (j < input.length && input[j] >= 48 && input[j] <= 57 && more(j - start)) {
            j++;
          }
          if (j == digits) return done(count);
          inPos = j;
          final v = int.parse(String.fromCharCodes(input.sublist(start, j)));
          final lv = target(long ? (conv == 'u' ? CType.ulong : CType.long) : (conv == 'u' ? CType.uint : CType.int_));
          _store(lv, IntV(v, lv.type), line);
        case 'f' || 'e' || 'g' || 'lf':
          final m = RegExp(r'^[+-]?(\d+\.?\d*|\.\d+)([eE][+-]?\d+)?').firstMatch(String.fromCharCodes(input.sublist(inPos, width == 0 ? input.length : math.min(input.length, inPos + width))));
          if (m == null) return done(count);
          inPos += m.group(0)!.length;
          final lv = target(long ? CType.double_ : CType.float);
          _store(lv, FltV(double.parse(m.group(0)!), CType.double_), line);
        case 's':
          final bytes = <int>[];
          while (!atEnd() && !' \t\n\r\f\v'.codeUnits.contains(input[inPos]) && more(bytes.length)) {
            bytes.add(input[inPos++]);
          }
          if (argi >= a.length) throw TraceRuntimeError('scanf has more % than places to write to', line);
          final p = a[argi++];
          if (p is! PtrV || p.obj == null) throw TraceRuntimeError('scanf needs a place to write the text', line);
          _writeStr(p, bytes, line);
        default:
          throw TraceUnsupported('scanf %$conv', line);
      }
      count++;
    }
    return done(count);
  }
}
