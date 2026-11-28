// Trace your own code (Phase 6): the program as a tree. Covers the C the
// lessons teach; anything else is a TraceUnsupported with its line.

import 'lexer.dart';
import 'types.dart';

// ── Expressions ──

sealed class Expr {
  final int line;
  const Expr(this.line);
}

class IntLit extends Expr {
  final int value;
  final CType type;
  const IntLit(super.line, this.value, this.type);
}

class FloatLit extends Expr {
  final double value;
  final CType type;
  const FloatLit(super.line, this.value, this.type);
}

class StrLit extends Expr {
  final List<int> bytes;
  const StrLit(super.line, this.bytes);
}

class Ident extends Expr {
  final String name;
  const Ident(super.line, this.name);
}

/// `-` `+` `!` `~` `*` `&` and prefix `++` `--`.
class Unary extends Expr {
  final String op;
  final Expr e;
  const Unary(super.line, this.op, this.e);
}

class Postfix extends Expr {
  final String op;
  final Expr e;
  const Postfix(super.line, this.op, this.e);
}

class Binary extends Expr {
  final String op;
  final Expr l, r;
  const Binary(super.line, this.op, this.l, this.r);
}

class Assign extends Expr {
  /// `=` or a compound operator without its `=`: `+`, `<<`…
  final String op;
  final Expr l, r;
  const Assign(super.line, this.op, this.l, this.r);
}

class Cond extends Expr {
  final Expr c, a, b;
  const Cond(super.line, this.c, this.a, this.b);
}

class Call extends Expr {
  final String fn;
  final List<Expr> args;
  const Call(super.line, this.fn, this.args);
}

class Index extends Expr {
  final Expr a, i;
  const Index(super.line, this.a, this.i);
}

class Member extends Expr {
  final Expr e;
  final String name;
  final bool arrow;
  const Member(super.line, this.e, this.name, this.arrow);
}

class Cast extends Expr {
  final CType type;
  final Expr e;
  const Cast(super.line, this.type, this.e);
}

class SizeofType extends Expr {
  final CType type;
  const SizeofType(super.line, this.type);
}

class SizeofExpr extends Expr {
  final Expr e;
  const SizeofExpr(super.line, this.e);
}

class Comma extends Expr {
  final Expr l, r;
  const Comma(super.line, this.l, this.r);
}

/// `{1, 2, 3}` in an initializer.
class InitList extends Expr {
  final List<Expr> items;
  const InitList(super.line, this.items);
}

// ── Statements ──

sealed class Stmt {
  final int line;
  const Stmt(this.line);
}

class Decl {
  final String name;
  final CType type;
  final Expr? init;
  final int line;

  /// A variable-length array's size (`int a[n]`), evaluated when declared.
  final Expr? vla;
  final bool isStatic;
  const Decl(this.name, this.type, this.init, this.line, {this.vla, this.isStatic = false});
}

class Block extends Stmt {
  final List<Stmt> body;
  const Block(super.line, this.body);
}

class DeclStmt extends Stmt {
  final List<Decl> decls;
  const DeclStmt(super.line, this.decls);
}

class ExprStmt extends Stmt {
  final Expr e;
  const ExprStmt(super.line, this.e);
}

class If extends Stmt {
  final Expr cond;
  final Stmt then;
  final Stmt? otherwise;
  const If(super.line, this.cond, this.then, this.otherwise);
}

class While extends Stmt {
  final Expr cond;
  final Stmt body;
  const While(super.line, this.cond, this.body);
}

class DoWhile extends Stmt {
  final Stmt body;
  final Expr cond;
  final int condLine;
  const DoWhile(super.line, this.body, this.cond, this.condLine);
}

class For extends Stmt {
  final Stmt? init;
  final Expr? cond, inc;
  final Stmt body;
  const For(super.line, this.init, this.cond, this.inc, this.body);
}

class Return extends Stmt {
  final Expr? e;
  const Return(super.line, this.e);
}

class Break extends Stmt {
  const Break(super.line);
}

class Continue extends Stmt {
  const Continue(super.line);
}

class Switch extends Stmt {
  final Expr e;
  final Block body;
  const Switch(super.line, this.e, this.body);
}

/// `case 3:` or `default:` (value null) inside a switch's block.
class CaseLabel extends Stmt {
  final Expr? value;
  const CaseLabel(super.line, this.value);
}

class Empty extends Stmt {
  const Empty(super.line);
}

class FuncDef {
  final String name;
  final CType ret;
  final List<(String, CType)> params;
  final Block? body;
  final int line;
  const FuncDef(this.name, this.ret, this.params, this.body, this.line);
}

class Program {
  final Map<String, FuncDef> functions = {};
  final List<Decl> globals = [];
}

// ── Parser ──

Program parse(String src) => _Parser(lex(src)).program();

class _Parser {
  final List<Token> t;
  var p = 0;
  final typedefs = <String, CType>{'FILE': CType.structOf(StructDef('_IO_FILE'))};
  final structs = <String, StructDef>{};
  final enums = <String, int>{};
  final prog = Program();
  var _anon = 0;
  _Parser(this.t);

  Token get cur => t[p];
  Token get next => t[p + 1 < t.length ? p + 1 : p];
  bool at(String s) => (cur.kind == Tok.punct || cur.kind == Tok.keyword) && cur.text == s;
  bool accept(String s) {
    if (at(s)) {
      p++;
      return true;
    }
    return false;
  }

  Token expect(String s) {
    if (!at(s)) throw TraceUnsupported.syntax(cur.kind == Tok.eof ? 'the program ends early (missing "$s"?)' : 'expected "$s" before "${cur.text}"', cur.line);
    return t[p++];
  }

  String ident() {
    if (cur.kind != Tok.ident) throw TraceUnsupported.syntax('expected a name before "${cur.text}"', cur.line);
    return t[p++].text;
  }

  static const _typeWords = {
    'void', 'char', 'short', 'int', 'long', 'float', 'double', 'signed', 'unsigned', '_Bool', 'bool', 'struct', 'union',
    'enum', 'const', 'volatile', 'static', 'extern', 'register', 'auto', 'inline', 'typedef',
  };

  bool startsType([int at = -1]) {
    final tok = t[at < 0 ? p : at];
    if (tok.kind == Tok.keyword) return _typeWords.contains(tok.text);
    return tok.kind == Tok.ident && typedefs.containsKey(tok.text);
  }

  Program program() {
    while (cur.kind != Tok.eof) {
      external();
    }
    return prog;
  }

  void external() {
    final line = cur.line;
    final spec = specifiers();
    if (accept(';')) return; // struct or enum definition
    while (true) {
      final (name, type, params) = declarator(spec.type);
      if (spec.isTypedef) {
        typedefs[name] = type;
      } else if (params != null) {
        if (at('{')) {
          final body = block();
          prog.functions[name] = FuncDef(name, type, params, body, line);
          return;
        }
        prog.functions.putIfAbsent(name, () => FuncDef(name, type, params, null, line));
      } else {
        final init = accept('=') ? initializer() : null;
        prog.globals.add(Decl(name, _complete(type, init, line), init, cur.line, isStatic: true));
      }
      if (!accept(',')) break;
    }
    expect(';');
  }

  ({CType type, bool isTypedef, bool isStatic}) specifiers() {
    var isTypedef = false, isStatic = false, unsigned = false, signed = false;
    var longs = 0;
    String? base;
    CType? named;
    final line = cur.line;
    while (true) {
      if (cur.kind == Tok.keyword) {
        final w = cur.text;
        switch (w) {
          case 'typedef':
            isTypedef = true;
          case 'static':
            isStatic = true;
          case 'const' || 'volatile' || 'extern' || 'register' || 'auto' || 'inline':
            break;
          case 'unsigned':
            unsigned = true;
          case 'signed':
            signed = true;
          case 'long':
            longs++;
          case 'short' || 'char' || 'int' || 'float' || 'double' || 'void' || '_Bool' || 'bool':
            if (base != null && !(base == 'short' && w == 'int')) throw TraceUnsupported.syntax('two types in one declaration', cur.line);
            if (base != 'short') base = w == 'bool' ? '_Bool' : w;
          case 'struct':
            p++;
            named = structSpec();
            continue;
          case 'union':
            throw TraceUnsupported('union', cur.line);
          case 'enum':
            p++;
            enumSpec();
            named = CType.int_;
            continue;
          default:
            break;
        }
        if (!_typeWords.contains(w)) break;
        p++;
        continue;
      }
      if (cur.kind == Tok.ident && typedefs.containsKey(cur.text) && base == null && named == null && longs == 0 && !unsigned && !signed) {
        named = typedefs[cur.text];
        p++;
        continue;
      }
      break;
    }
    CType type;
    if (named != null) {
      type = named;
    } else if (base == 'float') {
      type = CType.float;
    } else if (base == 'double') {
      type = CType.double_; // long double: treated as double
    } else if (base == 'void') {
      type = CType.void_;
    } else if (base == '_Bool') {
      type = CType.bool_;
    } else if (base == 'char') {
      type = unsigned ? CType.uchar : CType.char;
    } else if (base == 'short') {
      type = CType.integer('short', unsigned);
    } else if (longs > 0) {
      type = unsigned ? CType.ulong : CType.long;
    } else if (base == 'int' || unsigned || signed) {
      type = unsigned ? CType.uint : CType.int_;
    } else {
      throw TraceUnsupported.syntax('a declaration without a type', line);
    }
    return (type: type, isTypedef: isTypedef, isStatic: isStatic);
  }

  CType structSpec() {
    final line = cur.line;
    final tag = cur.kind == Tok.ident ? t[p++].text : '#${++_anon}';
    final def = structs.putIfAbsent(tag, () => StructDef(tag));
    if (accept('{')) {
      if (def.complete) throw TraceUnsupported.syntax('struct $tag is defined twice', line);
      while (!accept('}')) {
        final spec = specifiers();
        while (true) {
          final (name, type, params) = declarator(spec.type);
          if (params != null) throw TraceUnsupported.syntax('functions inside a struct', cur.line);
          def.fields.add((name, type));
          if (!accept(',')) break;
        }
        expect(';');
      }
      def.complete = true;
    }
    return CType.structOf(def);
  }

  void enumSpec() {
    if (cur.kind == Tok.ident) p++;
    if (!accept('{')) return;
    var v = 0;
    while (!accept('}')) {
      final name = ident();
      if (accept('=')) v = constInt(assignment());
      enums[name] = v++;
      if (!accept(',')) {
        expect('}');
        break;
      }
    }
  }

  /// Pointers, the name, then arrays or a parameter list.
  (String, CType, List<(String, CType)>?) declarator(CType base, {bool abstract = false}) {
    var type = base;
    while (accept('*')) {
      type = CType.pointer(type);
      while (accept('const') || accept('volatile')) {}
    }
    if (at('(')) throw TraceUnsupported('(*f)()', cur.line);
    final name = abstract && cur.kind != Tok.ident ? '' : ident();
    if (accept('(')) {
      final params = <(String, CType)>[];
      if (!(at('void') && next.text == ')')) {
        while (!at(')')) {
          if (accept('...')) throw TraceUnsupported('...', cur.line);
          final spec = specifiers();
          var (pn, pt, _) = declarator(spec.type, abstract: true);
          if (pt.isArray) pt = CType.pointer(pt.of!);
          params.add((pn, pt));
          if (!accept(',')) break;
        }
      } else {
        p++;
      }
      expect(')');
      return (name, type, params);
    }
    final dims = <int>[];
    while (accept('[')) {
      if (accept(']')) {
        dims.add(-1);
        continue;
      }
      final e = expression();
      expect(']');
      final c = tryConstInt(e);
      if (c == null) {
        if (dims.isNotEmpty) throw TraceUnsupported('int a[n][m]', e.line);
        _vla = e;
        dims.add(-2);
      } else {
        dims.add(c);
      }
    }
    for (final d in dims.reversed) {
      type = CType.array(type, d);
    }
    return (name, type, null);
  }

  Expr? _vla;

  Block block() {
    final line = expect('{').line;
    final body = <Stmt>[];
    while (!accept('}')) {
      if (cur.kind == Tok.eof) throw TraceUnsupported.syntax('a "{" without its "}"', line);
      body.add(statement());
    }
    return Block(line, body);
  }

  Stmt statement() {
    final line = cur.line;
    if (at('{')) return block();
    if (startsType()) return declaration();
    if (accept(';')) return Empty(line);
    if (cur.kind == Tok.keyword) {
      switch (cur.text) {
        case 'if':
          p++;
          expect('(');
          final c = expression();
          expect(')');
          final then = statement();
          final otherwise = accept('else') ? statement() : null;
          return If(line, c, then, otherwise);
        case 'while':
          p++;
          expect('(');
          final c = expression();
          expect(')');
          return While(line, c, statement());
        case 'do':
          p++;
          final body = statement();
          final condLine = expect('while').line;
          expect('(');
          final c = expression();
          expect(')');
          expect(';');
          return DoWhile(line, body, c, condLine);
        case 'for':
          p++;
          expect('(');
          Stmt? init;
          if (startsType()) {
            init = declaration();
          } else if (!accept(';')) {
            init = ExprStmt(line, expression());
            expect(';');
          }
          final c = at(';') ? null : expression();
          expect(';');
          final inc = at(')') ? null : expression();
          expect(')');
          return For(line, init, c, inc, statement());
        case 'return':
          p++;
          final e = at(';') ? null : expression();
          expect(';');
          return Return(line, e);
        case 'break':
          p++;
          expect(';');
          return Break(line);
        case 'continue':
          p++;
          expect(';');
          return Continue(line);
        case 'switch':
          p++;
          expect('(');
          final e = expression();
          expect(')');
          if (!at('{')) throw TraceUnsupported('switch', line);
          return Switch(line, e, block());
        case 'case':
          p++;
          final v = conditional();
          expect(':');
          return CaseLabel(line, v);
        case 'default':
          p++;
          expect(':');
          return CaseLabel(line, null);
        case 'goto':
          throw TraceUnsupported('goto', line);
      }
    }
    if (cur.kind == Tok.ident && next.text == ':' && next.kind == Tok.punct) throw TraceUnsupported('goto', line);
    final e = expression();
    expect(';');
    return ExprStmt(line, e);
  }

  DeclStmt declaration() {
    final line = cur.line;
    final spec = specifiers();
    final decls = <Decl>[];
    if (at(';')) {
      p++;
      return DeclStmt(line, decls);
    }
    while (true) {
      _vla = null;
      final dline = cur.line;
      final (name, type, params) = declarator(spec.type);
      final vla = _vla;
      if (params != null) {
        prog.functions.putIfAbsent(name, () => FuncDef(name, type, params, null, dline));
      } else if (spec.isTypedef) {
        typedefs[name] = type;
      } else {
        final init = accept('=') ? initializer() : null;
        if (vla != null && init != null) throw TraceUnsupported('int a[n] = { … }', dline);
        decls.add(Decl(name, vla != null ? type : _complete(type, init, dline), init, dline, vla: vla, isStatic: spec.isStatic));
      }
      if (!accept(',')) break;
    }
    expect(';');
    return DeclStmt(line, decls);
  }

  /// `int a[] = {…}` and `char s[] = "…"` take their size from the initializer.
  CType _complete(CType type, Expr? init, int line) {
    if (!type.isArray || type.count != -1) return type;
    if (init is InitList) return CType.array(type.of!, init.items.length);
    if (init is StrLit) return CType.array(type.of!, init.bytes.length + 1);
    throw TraceUnsupported.syntax('an array without a size', line);
  }

  Expr initializer() {
    if (at('{')) {
      final line = t[p++].line;
      final items = <Expr>[];
      while (!accept('}')) {
        if (at('.') || at('[')) throw TraceUnsupported('{ .x = … }', cur.line);
        items.add(initializer());
        if (!accept(',')) {
          expect('}');
          break;
        }
      }
      return InitList(line, items);
    }
    return assignment();
  }

  // ── Expressions, lowest precedence first ──

  Expr expression() {
    var e = assignment();
    while (at(',')) {
      final line = t[p++].line;
      e = Comma(line, e, assignment());
    }
    return e;
  }

  static const _assignOps = {'=', '+=', '-=', '*=', '/=', '%=', '&=', '|=', '^=', '<<=', '>>='};

  Expr assignment() {
    final l = conditional();
    if (cur.kind == Tok.punct && _assignOps.contains(cur.text)) {
      final op = t[p++];
      final r = assignment();
      return Assign(op.line, op.text == '=' ? '=' : op.text.substring(0, op.text.length - 1), l, r);
    }
    return l;
  }

  Expr conditional() {
    final c = binary(0);
    if (at('?')) {
      final line = t[p++].line;
      final a = expression();
      expect(':');
      final b = conditional();
      return Cond(line, c, a, b);
    }
    return c;
  }

  static const _levels = [
    ['||'],
    ['&&'],
    ['|'],
    ['^'],
    ['&'],
    ['==', '!='],
    ['<', '>', '<=', '>='],
    ['<<', '>>'],
    ['+', '-'],
    ['*', '/', '%'],
  ];

  Expr binary(int level) {
    if (level == _levels.length) return unary();
    var e = binary(level + 1);
    while (cur.kind == Tok.punct && _levels[level].contains(cur.text)) {
      final op = t[p++];
      e = Binary(op.line, op.text, e, binary(level + 1));
    }
    return e;
  }

  Expr unary() {
    final line = cur.line;
    if (cur.kind == Tok.punct) {
      switch (cur.text) {
        case '-' || '+' || '!' || '~' || '*' || '&':
          final op = t[p++].text;
          return Unary(line, op, unary());
        case '++' || '--':
          final op = t[p++].text;
          return Unary(line, op, unary());
        case '(':
          if (startsType(p + 1)) {
            p++;
            final type = typeName();
            expect(')');
            if (at('{')) throw TraceUnsupported('(type){ … }', line);
            return Cast(line, type, unary());
          }
      }
    }
    if (accept('sizeof')) {
      if (at('(') && startsType(p + 1)) {
        p++;
        final type = typeName();
        expect(')');
        return SizeofType(line, type);
      }
      return SizeofExpr(line, unary());
    }
    return postfix(primary());
  }

  CType typeName() {
    final spec = specifiers();
    final (_, type, params) = declarator(spec.type, abstract: true);
    if (params != null) throw TraceUnsupported.syntax('function types', cur.line);
    return type;
  }

  Expr postfix(Expr e) {
    while (true) {
      final line = cur.line;
      if (accept('[')) {
        final i = expression();
        expect(']');
        e = Index(line, e, i);
      } else if (accept('.')) {
        e = Member(line, e, ident(), false);
      } else if (accept('->')) {
        e = Member(line, e, ident(), true);
      } else if (at('++') || at('--')) {
        e = Postfix(line, t[p++].text, e);
      } else if (at('(')) {
        if (e is! Ident) throw TraceUnsupported('(*f)()', line);
        p++;
        final args = <Expr>[];
        while (!accept(')')) {
          args.add(assignment());
          if (!accept(',')) {
            expect(')');
            break;
          }
        }
        e = Call(line, e.name, args);
      } else {
        return e;
      }
    }
  }

  Expr primary() {
    final tok = cur;
    switch (tok.kind) {
      case Tok.intLit:
        p++;
        final v = tok.value as int;
        final u = tok.suffix.contains('u');
        final l = tok.suffix.contains('l') || v > 0xFFFFFFFF || (!u && v > 0x7FFFFFFF && !tok.text.startsWith('0'));
        final type = l ? (u ? CType.ulong : CType.long) : (u || v > 0x7FFFFFFF ? CType.uint : CType.int_);
        return IntLit(tok.line, v, type);
      case Tok.floatLit:
        p++;
        return FloatLit(tok.line, tok.value as double, tok.suffix.contains('f') ? CType.float : CType.double_);
      case Tok.charLit:
        p++;
        final c = tok.value as int;
        return IntLit(tok.line, c > 127 ? c - 256 : c, CType.int_);
      case Tok.string:
        final bytes = <int>[];
        while (cur.kind == Tok.string) {
          bytes.addAll(t[p++].value as List<int>);
        }
        return StrLit(tok.line, bytes);
      case Tok.ident:
        p++;
        final ev = enums[tok.text];
        if (ev != null) return IntLit(tok.line, ev, CType.int_);
        return Ident(tok.line, tok.text);
      case Tok.punct when tok.text == '(':
        p++;
        final e = expression();
        expect(')');
        return e;
      default:
        throw TraceUnsupported.syntax(tok.kind == Tok.eof ? 'the program ends early' : 'unexpected "${tok.text}"', tok.line);
    }
  }

  int constInt(Expr e) => tryConstInt(e) ?? (throw TraceUnsupported.syntax('a size that is not a constant', e.line));

  int? tryConstInt(Expr e) {
    switch (e) {
      case IntLit(:final value):
        return value;
      case SizeofType(:final type):
        return type.size;
      case Unary(op: '-', :final e):
        final v = tryConstInt(e);
        return v == null ? null : -v;
      case Binary(:final op, :final l, :final r):
        final a = tryConstInt(l), b = tryConstInt(r);
        if (a == null || b == null) return null;
        return switch (op) {
          '+' => a + b,
          '-' => a - b,
          '*' => a * b,
          '/' => b == 0 ? null : a ~/ b,
          '%' => b == 0 ? null : a.remainder(b),
          '<<' => a << b,
          '>>' => a >> b,
          _ => null,
        };
      default:
        return null;
    }
  }
}
