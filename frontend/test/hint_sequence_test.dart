import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/logic/hint_sequence.dart';

void main() {
  test('goes 1 → 2 → 3 while the code is unchanged, then stops', () {
    final h = HintSequence();
    expect(h.nextLevel('a'), 1);
    expect(h.previousFor(1), isEmpty);
    h.record(code: 'a', level: 1, hint: 'Formülü düşün.', hasMore: true);
    expect(h.canContinue('a'), isTrue);
    expect(h.nextLevel('a'), 2);
    expect(h.previousFor(2), ['Formülü düşün.']);
    h.record(code: 'a', level: 2, hint: '5. satıra bak.', hasMore: true);
    h.record(code: 'a', level: 3, hint: 'Çarpım eksik.', hasMore: true);
    expect(h.canContinue('a'), isFalse); // 3 is the last level
    expect(h.nextLevel('a'), 1);
  });

  test('editing the code starts a fresh sequence', () {
    final h = HintSequence();
    h.record(code: 'a', level: 1, hint: 'x', hasMore: true);
    expect(h.nextLevel('a b'), 1);
    h.record(code: 'a b', level: 1, hint: 'y', hasMore: true);
    expect(h.hints, ['y']);
  });

  test('no more levels once the backend says the code is correct', () {
    final h = HintSequence();
    h.record(code: 'a', level: 1, hint: 'Doğru görünüyor.', hasMore: false);
    expect(h.canContinue('a'), isFalse);
  });
}
