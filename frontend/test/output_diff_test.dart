import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';
import 'package:frontend/data/content_translation.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/logic/output_diff.dart';

final tr = lookupAppLocalizations(const Locale('tr'));
final en = lookupAppLocalizations(const Locale('en'));
final de = lookupAppLocalizations(const Locale('de'));

void main() {
  test('one wrong line: says which line, "Neredeyse!"', () {
    final d = OutputDiff.compare('5 x 1 = 5\n5 x 2 = 10\n5 x 3 = 15\n', '5 x 1 = 5\n5 x 2 = 11\n5 x 3 = 15\n');
    expect(d.summary(tr), 'Neredeyse! 2. satırda fark var.');
    expect(d.detail(tr), '10. karakterde "0" yerine "1" var.');
    expect(d.lines[1].status, LineStatus.changed);
    expect(d.lines[0].status, LineStatus.same);
  });

  test('missing space is named as such', () {
    final d = OutputDiff.compare('Cevre: 22\n', 'Cevre:22\n');
    expect(d.summary(tr), 'Neredeyse! 1. satırda fark var.');
    expect(d.detail(tr), '7. karakterde boşluk eksik.');
  });

  test('missing and extra text at the end of a line', () {
    expect(describeLineDifference('Bulundu: 2', 'Bulundu:', tr), 'Satırın sonunda " 2" eksik.');
    expect(describeLineDifference('Asal', 'Asal Degil', tr), 'Satırın sonunda fazladan " Degil" var.');
    expect(describeLineDifference('Ad: Ali, Not: 85.50', 'Ad: Ali, Not: 85.5', tr), 'Satırın sonunda "0" eksik.');
  });

  test('differences the grader forgives are not flagged', () {
    final d = OutputDiff.compare('1 2 3 \n', '1  2 3\r\n\n');
    expect(d.hasDifferences, isFalse);
    expect(OutputDiff.compare('Cift\n', 'CİFT'.replaceAll('İ', 'I')).hasDifferences, isTrue); // cıft ≠ cift
    expect(OutputDiff.compare('İyi\n', 'iyi').hasDifferences, isFalse);
  });

  test('missing and extra lines are counted', () {
    final missing = OutputDiff.compare('a\nb\nc\n', 'a\n');
    expect(missing.summary(tr), 'Çıktında 2 satır eksik.');
    final extra = OutputDiff.compare('a\n', 'a\nb\n');
    expect(extra.summary(tr), 'Neredeyse! Çıktında fazladan 1 satır var.');
    expect(extra.lines[1].status, LineStatus.extra);
  });

  test('several changed lines point at the first one', () {
    final d = OutputDiff.compare('a\nb\nc\nd\n', 'a\nx\ny\nd\n');
    expect(d.summary(tr), '2 satırda fark var, ilki 2. satırda.');
  });

  test('no output at all', () {
    final d = OutputDiff.compare('12\n', '');
    expect(d.noOutput, isTrue);
    expect(d.summary(tr), 'Programın hiçbir şey yazdırmadı.');
    expect(d.detail(tr), isNull);
  });

  test('the explanations follow the app language', () {
    final d = OutputDiff.compare('5 x 1 = 5\n5 x 2 = 10\n', '5 x 1 = 5\n5 x 2 = 11\n');
    expect(d.summary(en), 'Almost! Line 2 is different.');
    expect(d.detail(en), 'At character 10 there is "1" instead of "0".');
    expect(d.summary(de), 'Fast! Zeile 2 ist anders.');
    expect(OutputDiff.compare('a\nb\nc\n', 'a\n').summary(en), 'Your output is missing 2 lines.');
    expect(OutputDiff.compare('a\n', 'a\nb\n').summary(de), 'Fast! Deine Ausgabe hat 1 Zeile zu viel.');
    expect(describeLineDifference('Cevre: 22', 'Cevre:22', en), 'A space is missing at character 7.');
  });

  test('case is folded like the grader: Turkish I → ı only in Turkish', () {
    addTearDown(() => contentLanguage = 'tr');
    contentLanguage = 'en';
    expect(OutputDiff.compare('File written\n', 'FILE WRITTEN\n').firstDifference, isNull);
    contentLanguage = 'tr';
    expect(OutputDiff.compare('Cift\n', 'CİFT\n').firstDifference, isNull);
  });
}
