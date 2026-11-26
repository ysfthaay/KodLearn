import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/logic/output_diff.dart';

void main() {
  test('one wrong line: says which line, "Neredeyse!"', () {
    final d = OutputDiff.compare('5 x 1 = 5\n5 x 2 = 10\n5 x 3 = 15\n', '5 x 1 = 5\n5 x 2 = 11\n5 x 3 = 15\n');
    expect(d.summary(), 'Neredeyse! 2. satırda fark var.');
    expect(d.detail(), '10. karakterde "0" yerine "1" var.');
    expect(d.lines[1].status, LineStatus.changed);
    expect(d.lines[0].status, LineStatus.same);
  });

  test('missing space is named as such', () {
    final d = OutputDiff.compare('Cevre: 22\n', 'Cevre:22\n');
    expect(d.summary(), 'Neredeyse! 1. satırda fark var.');
    expect(d.detail(), '7. karakterde boşluk eksik.');
  });

  test('missing and extra text at the end of a line', () {
    expect(describeLineDifference('Bulundu: 2', 'Bulundu:'), 'Satırın sonunda " 2" eksik.');
    expect(describeLineDifference('Asal', 'Asal Degil'), 'Satırın sonunda fazladan " Degil" var.');
    expect(describeLineDifference('Ad: Ali, Not: 85.50', 'Ad: Ali, Not: 85.5'), 'Satırın sonunda "0" eksik.');
  });

  test('differences the grader forgives are not flagged', () {
    final d = OutputDiff.compare('1 2 3 \n', '1  2 3\r\n\n');
    expect(d.hasDifferences, isFalse);
    expect(OutputDiff.compare('Cift\n', 'CİFT'.replaceAll('İ', 'I')).hasDifferences, isTrue); // cıft ≠ cift
    expect(OutputDiff.compare('İyi\n', 'iyi').hasDifferences, isFalse);
  });

  test('missing and extra lines are counted', () {
    final missing = OutputDiff.compare('a\nb\nc\n', 'a\n');
    expect(missing.summary(), 'Çıktında 2 satır eksik.');
    final extra = OutputDiff.compare('a\n', 'a\nb\n');
    expect(extra.summary(), 'Neredeyse! Çıktında fazladan 1 satır var.');
    expect(extra.lines[1].status, LineStatus.extra);
  });

  test('several changed lines point at the first one', () {
    final d = OutputDiff.compare('a\nb\nc\nd\n', 'a\nx\ny\nd\n');
    expect(d.summary(), '2 satırda fark var, ilki 2. satırda.');
  });

  test('no output at all', () {
    final d = OutputDiff.compare('12\n', '');
    expect(d.noOutput, isTrue);
    expect(d.summary(), 'Programın hiçbir şey yazdırmadı.');
    expect(d.detail(), isNull);
  });
}
