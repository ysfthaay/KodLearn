/// Integer expressions as C evaluates them (docs/lessons-plan.md, Phase 8,
/// operator precedence): numbers, parentheses, unary minus, * / %, + -,
/// < <= > >=, == !=. Same rules as content/playgrounds.mjs.
class ExprNode {
  /// Null for a number; "neg" for unary minus; otherwise the operator.
  final String? op;
  final int? value;
  final List<ExprNode> kids;

  /// Written inside parentheses.
  final bool paren;
  ExprNode? parent;

  ExprNode.number(this.value, {this.paren = false}) : op = null, kids = const [];
  ExprNode.op(this.op, this.kids, {this.paren = false}) : value = null {
    for (final k in kids) {
      k.parent = this;
    }
  }

  ExprNode withParen() => op == null ? ExprNode.number(value, paren: true) : ExprNode.op(op, kids, paren: true);

  bool get isNumber => op == null;

  /// 0: == !=, 1: < <= > >=, 2: + -, 3: * / %, 4: unary minus.
  int get level => switch (op) {
    '==' || '!=' => 0,
    '<' || '<=' || '>' || '>=' => 1,
    '+' || '-' => 2,
    '*' || '/' || '%' => 3,
    _ => 4,
  };
}

class ParsedExpr {
  final ExprNode root;

  /// The operations in the order C does them.
  final List<ExprNode> order;

  /// Each operation's result, until a division by zero (then shorter).
  final Map<ExprNode, int> results;
  final bool divisionByZero;

  ParsedExpr._(this.root, this.order, this.results, this.divisionByZero);

  int? get value => divisionByZero ? null : (root.isNumber ? root.value : results[root]);

  /// Null when [text] isn't an expression this can show.
  static ParsedExpr? parse(String text) {
    final tokens = RegExp(r'\d+|<=|>=|==|!=|[-+*/%()<>]|\S').allMatches(text).map((m) => m.group(0)!).toList();
    if (tokens.isEmpty || tokens.any((t) => !RegExp(r'^(\d+|<=|>=|==|!=|[-+*/%()<>])$').hasMatch(t))) return null;
    var i = 0;
    const levels = [
      ['==', '!='],
      ['<', '<=', '>', '>='],
      ['+', '-'],
      ['*', '/', '%'],
    ];
    late ExprNode? Function(int) binary;
    ExprNode? unary() {
      if (i >= tokens.length) return null;
      final t = tokens[i];
      if (t == '-') {
        i++;
        final inner = unary();
        return inner == null ? null : ExprNode.op('neg', [inner]);
      }
      if (t == '(') {
        i++;
        final inner = binary(0);
        if (inner == null || i >= tokens.length || tokens[i] != ')') return null;
        i++;
        return inner.withParen();
      }
      final n = int.tryParse(t);
      if (n == null) return null;
      i++;
      return ExprNode.number(n);
    }

    binary = (level) {
      if (level == levels.length) return unary();
      var left = binary(level + 1);
      while (left != null && i < tokens.length && levels[level].contains(tokens[i])) {
        final op = tokens[i++];
        final right = binary(level + 1);
        if (right == null) return null;
        left = ExprNode.op(op, [left, right]);
      }
      return left;
    };
    final root = binary(0);
    if (root == null || i != tokens.length) return null;

    final order = <ExprNode>[];
    void visit(ExprNode n) {
      for (final k in n.kids) {
        visit(k);
      }
      if (!n.isNumber) order.add(n);
    }

    visit(root);
    final results = <ExprNode, int>{};
    int valueOf(ExprNode n) => n.isNumber ? n.value! : results[n]!;
    for (final n in order) {
      final a = valueOf(n.kids[0]);
      if (n.op == 'neg') {
        results[n] = (-a).toSigned(32);
        continue;
      }
      final b = valueOf(n.kids[1]);
      if ((n.op == '/' || n.op == '%') && b == 0) return ParsedExpr._(root, order, results, true);
      results[n] = switch (n.op) {
        '*' => (a * b).toSigned(32),
        '/' => a ~/ b,
        '%' => a.remainder(b),
        '+' => (a + b).toSigned(32),
        '-' => (a - b).toSigned(32),
        '<' => a < b ? 1 : 0,
        '<=' => a <= b ? 1 : 0,
        '>' => a > b ? 1 : 0,
        '>=' => a >= b ? 1 : 0,
        '==' => a == b ? 1 : 0,
        _ => a != b ? 1 : 0,
      };
    }
    return ParsedExpr._(root, order, results, false);
  }

  /// The expression after [done] operations, and where the next one is
  /// (start, end) so it can be highlighted.
  (String, int?, int?) render(int done) {
    final finished = order.take(done).toSet();
    final next = done < order.length ? order[done] : null;
    final out = StringBuffer();
    int? start, end;
    void write(ExprNode n) {
      if (finished.contains(n)) {
        out.write(results[n]);
        return;
      }
      final mark = identical(n, next);
      if (mark) start = out.length;
      if (n.paren && !n.isNumber) out.write('(');
      if (n.isNumber) {
        out.write(n.value);
      } else if (n.op == 'neg') {
        out.write('-');
        write(n.kids[0]);
      } else {
        write(n.kids[0]);
        out.write(' ${n.op} ');
        write(n.kids[1]);
      }
      if (n.paren && !n.isNumber) out.write(')');
      if (mark) end = out.length;
    }

    write(root);
    return (out.toString(), start, end);
  }

  /// Why [n] comes before the other operations still waiting.
  ExprReason reasonFor(int done) {
    final n = order[done];
    final waiting = order.skip(done + 1);
    for (ExprNode? p = n; p != null; p = p.parent) {
      final group = p;
      if (group.paren && !group.isNumber && waiting.any((w) => !_inside(w, group))) return ExprReason.parentheses;
    }
    if (waiting.any((w) => w.level < n.level && !_inside(w, n))) {
      return switch (n.level) {
        4 => ExprReason.unary,
        3 => ExprReason.multiply,
        2 => ExprReason.add,
        _ => ExprReason.compare,
      };
    }
    if (waiting.any((w) => w.level == n.level)) return ExprReason.leftToRight;
    return ExprReason.none;
  }

  static bool _inside(ExprNode n, ExprNode ancestor) {
    for (ExprNode? p = n; p != null; p = p.parent) {
      if (identical(p, ancestor)) return true;
    }
    return false;
  }
}

enum ExprReason { parentheses, unary, multiply, add, compare, leftToRight, none }
