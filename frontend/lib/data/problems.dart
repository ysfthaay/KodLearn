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
  CourseProblem(id: '2',  title: 'Toplama İşlemi',               difficulty: 'Kolay', topic: 'Değişkenler',         chapterIndex: 0, summary: '5 ve 7\'yi topla, sonucu yazdır.'),
  CourseProblem(id: '3',  title: 'Dairenin Alanı',               difficulty: 'Orta',  topic: 'Matematiksel İşlem',  chapterIndex: 0, summary: 'Yarıçapı 5 olan dairenin alanını hesapla (pi=3.14).'),
  CourseProblem(id: '4',  title: "Celsius'tan Fahrenheit'a",     difficulty: 'Orta',  topic: 'Tip Dönüşümü',        chapterIndex: 0, summary: '20°C\'yi Fahrenheit\'a çevir.'),
  CourseProblem(id: '5',  title: 'Dikdörtgen Çevresi',           difficulty: 'Zor',   topic: 'Çıktı Formatlama',    chapterIndex: 0, summary: 'Kenarları 4 ve 7 olan dikdörtgenin çevresini yazdır.'),

  // ── Bölüm 1: Akış Kontrolü ──
  CourseProblem(id: '6',  title: "1'den 10'a Sayma",             difficulty: 'Kolay', topic: 'Döngüler',            chapterIndex: 1, summary: '1\'den 10\'a kadar boşluklu yazdır.'),
  CourseProblem(id: '7',  title: 'Tek mi Çift mi?',              difficulty: 'Kolay', topic: 'Koşullar',            chapterIndex: 1, summary: '14 sayısı tek mi çift mi?'),
  CourseProblem(id: '8',  title: 'Çarpım Tablosu (5ler)',        difficulty: 'Orta',  topic: 'Döngüler',            chapterIndex: 1, summary: '5\'in çarpım tablosunu yazdır.'),
  CourseProblem(id: '9',  title: 'Geçme Notu',                   difficulty: 'Orta',  topic: 'Koşullar',            chapterIndex: 1, summary: 'Vize 45, final 70 → geçti mi?'),
  CourseProblem(id: '10', title: 'FizzBuzz',                     difficulty: 'Zor',   topic: 'Döngüler',            chapterIndex: 1, summary: '1-15 arası FizzBuzz.'),

  // ── Bölüm 2: Fonksiyonlar ──
  CourseProblem(id: '11', title: 'Faktöriyel Hesaplama',         difficulty: 'Kolay', topic: 'Fonksiyonlar',        chapterIndex: 2, summary: 'faktoriyel(5) fonksiyonu yaz.'),
  CourseProblem(id: '12', title: 'Maksimum Bulma',               difficulty: 'Kolay', topic: 'Fonksiyonlar',        chapterIndex: 2, summary: 'maxBul(15, 25) fonksiyonu yaz.'),
  CourseProblem(id: '13', title: 'Asal Sayı Kontrolü',           difficulty: 'Orta',  topic: 'Fonksiyonlar',        chapterIndex: 2, summary: '17 asal mı?'),
  CourseProblem(id: '14', title: 'Üs Alma',                      difficulty: 'Orta',  topic: 'Fonksiyonlar',        chapterIndex: 2, summary: '2 üzeri 3\'ü hesapla.'),
  CourseProblem(id: '15', title: 'Protein Hedefi',               difficulty: 'Zor',   topic: 'Fonksiyonlar',        chapterIndex: 2, summary: '70 kg için günlük protein hesapla.'),

  // ── Bölüm 3: Diziler ──
  CourseProblem(id: '16', title: 'En Büyük Elemanı Bulma',       difficulty: 'Kolay', topic: 'Diziler',             chapterIndex: 3, summary: '{12,45,7,89,23} içinde en büyüğü bul.'),
  CourseProblem(id: '17', title: 'Dizide Eleman Arama',          difficulty: 'Kolay', topic: 'Diziler',             chapterIndex: 3, summary: '{10,25,30,45,50} içinde 30\'u ara.'),
  CourseProblem(id: '18', title: 'Dizi Sıralama',                difficulty: 'Orta',  topic: 'Diziler',             chapterIndex: 3, summary: '{5,2,8,1,3} dizisini sırala.'),
  CourseProblem(id: '19', title: 'String Ters Çevirme',          difficulty: 'Orta',  topic: 'Diziler',             chapterIndex: 3, summary: '"KodLearn" stringini tersine çevir.'),
  CourseProblem(id: '20', title: 'Satranç Piyon Terfisi',        difficulty: 'Zor',   topic: 'Diziler',             chapterIndex: 3, summary: 'Piyon indeks 7\'de mi? Terfi!'),

  // ── Bölüm 4: İşaretçiler ──
  CourseProblem(id: '21', title: 'Pointer Değerini Güncelleme',  difficulty: 'Kolay', topic: 'İşaretçiler',         chapterIndex: 4, summary: 'Pointer ile değişkeni 100 yap.'),
  CourseProblem(id: '22', title: 'Karakter Karakter Yazdırma',   difficulty: 'Kolay', topic: 'İşaretçiler',         chapterIndex: 4, summary: '"C Programlama"yı char pointer ile yazdır.'),
  CourseProblem(id: '23', title: 'Pointer ile Dizi Toplamı',     difficulty: 'Orta',  topic: 'İşaretçiler',         chapterIndex: 4, summary: '{1,2,3,4,5} toplamını pointer ile hesapla.'),
  CourseProblem(id: '24', title: 'Pointer ile String Uzunluğu',  difficulty: 'Orta',  topic: 'İşaretçiler',         chapterIndex: 4, summary: '"KodLearn" uzunluğunu pointer ile bul.'),
  CourseProblem(id: '25', title: 'Pointer ile Yer Değiştirme',   difficulty: 'Zor',   topic: 'İşaretçiler',         chapterIndex: 4, summary: 'a=10, b=20\'yi pointer ile swap et.'),

  // ── Bölüm 5: Yapı ve Dosya ──
  CourseProblem(id: '26', title: 'Öğrenci Not Kaydı',            difficulty: 'Kolay', topic: 'Yapı ve Dosya',       chapterIndex: 5, summary: 'Ogrenci struct: Ali, 20, 85.5 yazdır.'),
  CourseProblem(id: '27', title: 'Antrenman Kaydı',              difficulty: 'Kolay', topic: 'Yapı ve Dosya',       chapterIndex: 5, summary: 'Antrenman struct: Bench Press, 4, 10 yazdır.'),
  CourseProblem(id: '28', title: 'İki Nokta Arası Mesafe',       difficulty: 'Orta',  topic: 'Yapı ve Dosya',       chapterIndex: 5, summary: '(0,0) ile (3,4) arası mesafeyi hesapla.'),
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
