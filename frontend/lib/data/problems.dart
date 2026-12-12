/// Canonical problem catalog — single source of truth for the dashboard
/// problem list, profile per-chapter progress, and the command palette.
///
/// Ids match the backend's problem ids in `backend/src/routes/code.js`.

import 'content_translation.dart';

class CourseProblem {
  /// Backend id (stringified integer).
  final String id;

  /// Short Turkish title shown in cards and search results.
  final String title;

  /// Difficulty tier: `Kolay` | `Orta` | `Zor`.
  final String difficulty;

  /// Sub-topic label inside the chapter, e.g. "Döngüler".
  final String topic;

  /// 0-based chapter index — aligns with kCourseContent ordering.
  final int chapterIndex;

  /// One-line task summary shown under the title in the editor navbar.
  final String summary;

  const CourseProblem({
    required this.id,
    required this.title,
    required this.difficulty,
    required this.topic,
    required this.chapterIndex,
    required this.summary,
  });

  /// Map shape used by the dashboard/profile/editor widgets.
  Map<String, dynamic> toMap() => <String, dynamic>{
        'id': id,
        'title': title,
        'difficulty': difficulty,
        'topic': topic,
        'chapterIndex': chapterIndex,
        'summary': summary,
      };
}

/// Turkish source catalog. Read [kProblems] for the app's language.
const List<CourseProblem> kProblemsTr = [
  // ── Bölüm 0: C Diline Giriş ──
  CourseProblem(id: '1',  title: 'Merhaba Dünya',                difficulty: 'Kolay', topic: 'Temel Giriş/Çıkış',  chapterIndex: 0, summary: 'printf ile "Merhaba Dunya!" yazdır.'),
  CourseProblem(id: '2',  title: 'Toplama İşlemi',               difficulty: 'Kolay', topic: 'Değişkenler',         chapterIndex: 0, summary: 'İki sayı oku, toplamlarını yazdır.'),
  CourseProblem(id: '3',  title: 'Dairenin Alanı',               difficulty: 'Orta',  topic: 'Matematiksel İşlem',  chapterIndex: 0, summary: 'Yarıçapı oku, dairenin alanını hesapla (pi=3.14).'),
  CourseProblem(id: '4',  title: "Celsius'tan Fahrenheit'a",     difficulty: 'Orta',  topic: 'Tip Dönüşümü',        chapterIndex: 0, summary: "Celsius'u oku, Fahrenheit'a çevir."),
  CourseProblem(id: '5',  title: 'Dikdörtgen Çevresi',           difficulty: 'Zor',   topic: 'Çıktı Formatlama',    chapterIndex: 0, summary: 'Kenarları oku, dikdörtgenin çevresini yazdır.'),

  // ── Bölüm 1: Akış Kontrolü ──
  CourseProblem(id: '6',  title: "1'den n'ye Sayma",             difficulty: 'Kolay', topic: 'Döngüler',            chapterIndex: 1, summary: "n'i oku, 1'den n'ye kadar boşluklu yazdır."),
  CourseProblem(id: '7',  title: 'Tek mi Çift mi?',              difficulty: 'Kolay', topic: 'Koşullar',            chapterIndex: 1, summary: 'Okunan sayı tek mi çift mi?'),
  CourseProblem(id: '8',  title: 'Çarpım Tablosu',               difficulty: 'Orta',  topic: 'Döngüler',            chapterIndex: 1, summary: "n'i oku, çarpım tablosunu yazdır."),
  CourseProblem(id: '9',  title: 'Geçme Notu',                   difficulty: 'Orta',  topic: 'Koşullar',            chapterIndex: 1, summary: 'Vize ve finali oku → geçti mi?'),
  CourseProblem(id: '10', title: 'FizzBuzz',                     difficulty: 'Zor',   topic: 'Döngüler',            chapterIndex: 1, summary: "n'e kadar FizzBuzz."),

  // ── Bölüm 2: Fonksiyonlar ──
  CourseProblem(id: '11', title: 'Faktöriyel Hesaplama',         difficulty: 'Kolay', topic: 'Fonksiyonlar',        chapterIndex: 2, summary: "n'i oku, faktoriyel(n) fonksiyonu yaz."),
  CourseProblem(id: '12', title: 'Maksimum Bulma',               difficulty: 'Kolay', topic: 'Fonksiyonlar',        chapterIndex: 2, summary: 'İki sayı oku, maxBul fonksiyonu yaz.'),
  CourseProblem(id: '13', title: 'Asal Sayı Kontrolü',           difficulty: 'Orta',  topic: 'Fonksiyonlar',        chapterIndex: 2, summary: 'Okunan sayı asal mı?'),
  CourseProblem(id: '14', title: 'Üs Alma',                      difficulty: 'Orta',  topic: 'Fonksiyonlar',        chapterIndex: 2, summary: 'Taban ve üssü oku, üssü hesapla.'),
  CourseProblem(id: '15', title: 'Protein Hedefi',               difficulty: 'Zor',   topic: 'Fonksiyonlar',        chapterIndex: 2, summary: 'Kilo ve katsayıyı oku, protein hesapla.'),

  // ── Bölüm 3: Diziler ──
  CourseProblem(id: '16', title: 'En Büyük Elemanı Bulma',       difficulty: 'Kolay', topic: 'Diziler',             chapterIndex: 3, summary: '5 sayı oku, en büyüğünü bul.'),
  CourseProblem(id: '17', title: 'Dizide Eleman Arama',          difficulty: 'Kolay', topic: 'Diziler',             chapterIndex: 3, summary: '5 sayı ve aranan sayıyı oku, indeksini bul.'),
  CourseProblem(id: '18', title: 'Dizi Sıralama',                difficulty: 'Orta',  topic: 'Diziler',             chapterIndex: 3, summary: '5 sayı oku, sırala.'),
  CourseProblem(id: '19', title: 'String Ters Çevirme',          difficulty: 'Orta',  topic: 'Diziler',             chapterIndex: 3, summary: 'Kelimeyi oku, tersine çevir.'),
  CourseProblem(id: '20', title: 'Satranç Piyon Terfisi',        difficulty: 'Zor',   topic: 'Diziler',             chapterIndex: 3, summary: '8 kareyi oku; piyon son karede mi?'),

  // ── Bölüm 4: İşaretçiler ──
  CourseProblem(id: '21', title: 'Pointer Değerini Güncelleme',  difficulty: 'Kolay', topic: 'İşaretçiler',         chapterIndex: 4, summary: 'Yeni değeri oku, pointer ile değişkene yaz.'),
  CourseProblem(id: '22', title: 'Karakter Karakter Yazdırma',   difficulty: 'Kolay', topic: 'İşaretçiler',         chapterIndex: 4, summary: 'Kelimeyi oku, char pointer ile yazdır.'),
  CourseProblem(id: '23', title: 'Pointer ile Dizi Toplamı',     difficulty: 'Orta',  topic: 'İşaretçiler',         chapterIndex: 4, summary: '5 sayı oku, toplamını pointer ile hesapla.'),
  CourseProblem(id: '24', title: 'Pointer ile String Uzunluğu',  difficulty: 'Orta',  topic: 'İşaretçiler',         chapterIndex: 4, summary: 'Kelimeyi oku, uzunluğunu pointer ile bul.'),
  CourseProblem(id: '25', title: 'Pointer ile Yer Değiştirme',   difficulty: 'Zor',   topic: 'İşaretçiler',         chapterIndex: 4, summary: "a ve b'yi oku, pointer ile swap et."),

  // ── Bölüm 5: Yapı ve Dosya ──
  CourseProblem(id: '26', title: 'Öğrenci Not Kaydı',            difficulty: 'Kolay', topic: 'Yapı ve Dosya',       chapterIndex: 5, summary: 'Ad, yaş ve notu oku; Ogrenci struct ile yazdır.'),
  CourseProblem(id: '27', title: 'Antrenman Kaydı',              difficulty: 'Kolay', topic: 'Yapı ve Dosya',       chapterIndex: 5, summary: 'Set ve tekrarı oku, Antrenman struct ile yazdır.'),
  CourseProblem(id: '28', title: 'İki Nokta Arası Mesafe',       difficulty: 'Orta',  topic: 'Yapı ve Dosya',       chapterIndex: 5, summary: 'İki noktayı oku, aradaki mesafeyi hesapla.'),
  CourseProblem(id: '29', title: 'Dosyaya Metin Yazma',          difficulty: 'Orta',  topic: 'Yapı ve Dosya',       chapterIndex: 5, summary: '"sonuc.txt"e yaz, "Dosya yazildi" yazdır.'),
  CourseProblem(id: '30', title: 'Dosyadan Veri Okuma',          difficulty: 'Zor',   topic: 'Yapı ve Dosya',       chapterIndex: 5, summary: '"veri.txt" dosyasından oku ve yazdır.'),
];

/// The catalog in the app's language (see content_translation.dart).
List<CourseProblem> get kProblems => localizedProblems();

/// Returns the problem with this id, or null.
CourseProblem? findProblemById(String? id) {
  for (final p in kProblems) {
    if (p.id == id) return p;
  }
  return null;
}

/// Convert the typed catalog into the `Map<String, dynamic>` shape that the
/// dashboard/profile widgets consume.
List<Map<String, dynamic>> kProblemsAsLegacyMap() {
  return kProblems.map((p) => p.toMap()).toList(growable: false);
}
