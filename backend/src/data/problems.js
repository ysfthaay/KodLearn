// Single source of truth for the backend's problem catalog. The grader
// (routes/code.js), the unlock logic (CHAPTERS) and Koda's prompts
// (services/aiTutor.js) all read from here.
//
// Ids must stay in sync with frontend/lib/data/problems.dart.
//
// `expectedOutput` is exactly what a correct program prints, trailing
// newline included. `chapter` is 0-based.

const PROBLEMS = [
  // ── Bölüm 1: C Diline Giriş ──
  {
    id: '1', chapter: 0, difficulty: 'Kolay', topic: 'Temel Giriş/Çıkış',
    title: 'Merhaba Dünya',
    description: 'printf fonksiyonu ile ekrana "Merhaba Dunya!" yazdır.',
    expectedOutput: 'Merhaba Dunya!\n',
    concepts: ['printf', 'stdio.h', 'main fonksiyonu'],
  },
  {
    id: '2', chapter: 0, difficulty: 'Kolay', topic: 'Değişkenler',
    title: 'Toplama İşlemi',
    description: '5 ve 7 sayılarını topla, sonucu ekrana yazdır.',
    expectedOutput: '12\n',
    concepts: ['değişkenler', 'aritmetik operatörler', 'int'],
  },
  {
    id: '3', chapter: 0, difficulty: 'Orta', topic: 'Matematiksel İşlem',
    title: 'Dairenin Alanı',
    description: 'Yarıçapı 5 olan dairenin alanını hesapla (pi=3.14), ondalıklı yazdır.',
    expectedOutput: '78.50\n',
    concepts: ['float', 'sabitler (#define veya const)', 'matematiksel işlemler'],
  },
  {
    id: '4', chapter: 0, difficulty: 'Orta', topic: 'Tip Dönüşümü',
    title: "Celsius'tan Fahrenheit'a",
    description: "20°C'yi Fahrenheit'a çevir (F = C * 1.8 + 32), tam sayı olarak yazdır.",
    expectedOutput: '68\n',
    concepts: ['tip dönüşümü', 'temel matematik', 'printf format'],
  },
  {
    id: '5', chapter: 0, difficulty: 'Zor', topic: 'Çıktı Formatlama',
    title: 'Dikdörtgen Çevresi',
    description: 'Kısa kenarı 4, uzun kenarı 7 olan dikdörtgenin çevresini "Cevre: 22" şeklinde yazdır.',
    expectedOutput: 'Cevre: 22\n',
    concepts: ['değişkenler', 'temel matematik', 'çıktı formatlama'],
  },

  // ── Bölüm 2: Akış Kontrolü ──
  {
    id: '6', chapter: 1, difficulty: 'Kolay', topic: 'Döngüler',
    title: "1'den 10'a Sayma",
    description: "1'den 10'a kadar sayıları aralarında boşluk bırakarak yazdır.",
    expectedOutput: '1 2 3 4 5 6 7 8 9 10 \n',
    concepts: ['for döngüsü', 'sayaç değişkenleri'],
  },
  {
    id: '7', chapter: 1, difficulty: 'Kolay', topic: 'Koşullar',
    title: 'Tek mi Çift mi?',
    description: '14 sayısının tek mi çift mi olduğunu kontrol et; "Tek" veya "Cift" yazdır.',
    expectedOutput: 'Cift\n',
    concepts: ['if-else', 'mod alma operatörü (%)'],
  },
  {
    id: '8', chapter: 1, difficulty: 'Orta', topic: 'Döngüler',
    title: 'Çarpım Tablosu (5ler)',
    description: "5'in çarpım tablosunu 1'den 10'a kadar \"5 x 1 = 5\" formatında yazdır.",
    expectedOutput: '5 x 1 = 5\n5 x 2 = 10\n5 x 3 = 15\n5 x 4 = 20\n5 x 5 = 25\n5 x 6 = 30\n5 x 7 = 35\n5 x 8 = 40\n5 x 9 = 45\n5 x 10 = 50\n',
    concepts: ['for döngüsü', 'formatlı string (%d)'],
  },
  {
    id: '9', chapter: 1, difficulty: 'Orta', topic: 'Koşullar',
    title: 'Geçme Notu',
    description: 'Vize 45 (%40), final 70 (%60); ortalama ≥60 → "Gecti", değilse "Kaldi".',
    expectedOutput: 'Gecti\n',
    concepts: ['if-else', 'ağırlıklı ortalama', 'koşullu ifadeler'],
  },
  {
    id: '10', chapter: 1, difficulty: 'Zor', topic: 'Döngüler',
    title: 'FizzBuzz',
    description: "1'den 15'e: 3'ün katı→Fizz, 5'in katı→Buzz, ikisinin katı→FizzBuzz, diğerleri→sayı. Boşluklu yaz.",
    expectedOutput: '1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz \n',
    concepts: ['if-else if-else', 'mantıksal operatörler (&&)', 'döngüler'],
  },

  // ── Bölüm 3: Fonksiyonlar ──
  {
    id: '11', chapter: 2, difficulty: 'Kolay', topic: 'Fonksiyonlar',
    title: 'Faktöriyel Hesaplama',
    description: '"faktoriyel" fonksiyonu yaz, 5 ile çağır, sonucu yazdır.',
    expectedOutput: '120\n',
    concepts: ['fonksiyon tanımlama', 'parametreler', 'return ifadesi'],
  },
  {
    id: '12', chapter: 2, difficulty: 'Kolay', topic: 'Fonksiyonlar',
    title: 'Maksimum Bulma',
    description: '"maxBul" fonksiyonu yaz; 15 ve 25 gönder, büyüğünü yazdır.',
    expectedOutput: '25\n',
    concepts: ['fonksiyonlar', 'if-else', 'return mekanizması'],
  },
  {
    id: '13', chapter: 2, difficulty: 'Orta', topic: 'Fonksiyonlar',
    title: 'Asal Sayı Kontrolü',
    description: '17 için asal kontrolü yapan fonksiyon yaz; "Asal" veya "Asal Degil" yazdır.',
    expectedOutput: 'Asal\n',
    concepts: ['yardımcı fonksiyonlar', 'döngü ile bölünebilme kontrolü', 'boolean mantığı'],
  },
  {
    id: '14', chapter: 2, difficulty: 'Orta', topic: 'Fonksiyonlar',
    title: 'Üs Alma',
    description: 'Taban=2, üs=3 için sonucu döndüren fonksiyon yaz.',
    expectedOutput: '8\n',
    concepts: ['fonksiyon argümanları', 'döngü ile hesaplama'],
  },
  {
    id: '15', chapter: 2, difficulty: 'Zor', topic: 'Fonksiyonlar',
    title: 'Protein Hedefi',
    description: '70 kg × 2.0 g/kg → günlük protein ihtiyacını hesapla ve yazdır.',
    expectedOutput: '140\n',
    concepts: ['fonksiyon parametreleri', 'float', 'return'],
  },

  // ── Bölüm 4: Diziler ──
  {
    id: '16', chapter: 3, difficulty: 'Kolay', topic: 'Diziler',
    title: 'En Büyük Elemanı Bulma',
    description: '{12,45,7,89,23} dizisindeki en büyük sayıyı bul ve yazdır.',
    expectedOutput: '89\n',
    concepts: ['dizilerde gezinme', 'maksimum değer bulma algoritması'],
  },
  {
    id: '17', chapter: 3, difficulty: 'Kolay', topic: 'Diziler',
    title: 'Dizide Eleman Arama',
    description: '{10,25,30,45,50} dizisinde 30\'un indeksini bul; "Bulundu: 2" yazdır.',
    expectedOutput: 'Bulundu: 2\n',
    concepts: ['diziler', 'lineer arama (linear search)', 'break deyimi'],
  },
  {
    id: '18', chapter: 3, difficulty: 'Orta', topic: 'Diziler',
    title: 'Dizi Sıralama',
    description: '{5,2,8,1,3} dizisini küçükten büyüğe sırala, boşluk bırakarak yazdır.',
    expectedOutput: '1 2 3 5 8 \n',
    concepts: ['diziler', 'iç içe döngüler', 'Bubble Sort mantığı'],
  },
  {
    id: '19', chapter: 3, difficulty: 'Orta', topic: 'Diziler',
    title: 'String Ters Çevirme',
    description: '"KodLearn" stringini tersine çevir ve yazdır.',
    expectedOutput: 'nraeLdoK\n',
    concepts: ['char array', 'string.h', 'indeks manipülasyonu'],
  },
  {
    id: '20', chapter: 3, difficulty: 'Zor', topic: 'Diziler',
    title: 'Satranç Piyon Terfisi',
    description: '{0,0,0,0,0,0,0,1} dizisinde piyon indeks 7\'deyse "Terfi", değilse "Devam" yazdır.',
    expectedOutput: 'Terfi\n',
    concepts: ['diziler', 'indeks kontrolü', 'koşullu ifadeler'],
  },

  // ── Bölüm 5: İşaretçiler ──
  {
    id: '21', chapter: 4, difficulty: 'Kolay', topic: 'İşaretçiler',
    title: 'Pointer Değerini Güncelleme',
    description: 'int değişkene 50 ata, pointer aracılığıyla 100 yap ve yazdır.',
    expectedOutput: '100\n',
    concepts: ['pointer ile atama (*ptr = x)', 'bellek manipülasyonu'],
  },
  {
    id: '22', chapter: 4, difficulty: 'Kolay', topic: 'İşaretçiler',
    title: 'Karakter Karakter Yazdırma',
    description: '"C Programlama" stringini char pointer + döngü ile \\0\'a kadar yazdır.',
    expectedOutput: 'C Programlama\n',
    concepts: ['char pointer', 'null terminator (\\0)'],
  },
  {
    id: '23', chapter: 4, difficulty: 'Orta', topic: 'İşaretçiler',
    title: 'Pointer ile Dizi Toplamı',
    description: '{1,2,3,4,5} toplamını sadece pointer aritmetiğiyle (ptr++) hesapla.',
    expectedOutput: '15\n',
    concepts: ['pointer aritmetiği', 'diziler ve pointer ilişkisi'],
  },
  {
    id: '24', chapter: 4, difficulty: 'Orta', topic: 'İşaretçiler',
    title: 'Pointer ile String Uzunluğu',
    description: '"KodLearn" uzunluğunu strlen kullanmadan pointer ile hesapla.',
    expectedOutput: '8\n',
    concepts: ['pointer aritmetiği', 'string döngüleri'],
  },
  {
    id: '25', chapter: 4, difficulty: 'Zor', topic: 'İşaretçiler',
    title: 'Pointer ile Yer Değiştirme',
    description: 'a=10, b=20 değişkenlerini pointer kullanan swap fonksiyonuyla değiştir; önce a sonra boşluk b yazdır.',
    expectedOutput: '20 10\n',
    concepts: ['pointer (*)', 'adres operatörü (&)', 'pass by reference'],
  },

  // ── Bölüm 6: Yapı ve Dosya ──
  {
    id: '26', chapter: 5, difficulty: 'Kolay', topic: 'Yapı ve Dosya',
    title: 'Öğrenci Not Kaydı',
    description: '"Ogrenci" struct: ad, yaş, not. Ali/20/85.5 ile "Ad: Ali, Not: 85.50" yazdır.',
    expectedOutput: 'Ad: Ali, Not: 85.50\n',
    concepts: ['struct', 'typedef', 'nokta operatörü (.)'],
  },
  {
    id: '27', chapter: 5, difficulty: 'Kolay', topic: 'Yapı ve Dosya',
    title: 'Antrenman Kaydı',
    description: '"Antrenman" struct: hareket, set, tekrar. "Bench Press"/4/10 ile "Hareket: Bench Press, Set: 4, Tekrar: 10" yazdır.',
    expectedOutput: 'Hareket: Bench Press, Set: 4, Tekrar: 10\n',
    concepts: ['struct', 'strcpy'],
  },
  {
    id: '28', chapter: 5, difficulty: 'Orta', topic: 'Yapı ve Dosya',
    title: 'İki Nokta Arası Mesafe',
    description: '"Nokta" struct ile (0,0)-(3,4) mesafesini hesapla; "5.00" yazdır.',
    expectedOutput: '5.00\n',
    concepts: ['math.h (sqrt, pow)', 'struct', 'fonksiyon argümanı'],
  },
  {
    id: '29', chapter: 5, difficulty: 'Orta', topic: 'Yapı ve Dosya',
    title: 'Dosyaya Metin Yazma',
    description: '"sonuc.txt" aç, "Test basarili" yaz, kapat. Ekrana "Dosya yazildi" yazdır.',
    expectedOutput: 'Dosya yazildi\n',
    concepts: ['fopen', 'fprintf', 'fclose', 'w modu'],
  },
  {
    id: '30', chapter: 5, difficulty: 'Zor', topic: 'Yapı ve Dosya',
    title: 'Dosyadan Veri Okuma',
    description: '"veri.txt" dosyasını oku (içinde "KodLearn" var), ekrana yazdır.',
    expectedOutput: 'KodLearn\n',
    concepts: ['fopen', 'fscanf', 'fclose', 'r modu'],
  },
];

const _byId = new Map(PROBLEMS.map((p) => [p.id, p]));

// Translations (docs/i18n-plan.md, Phase 3): copies of content/<lang>.json,
// written by `node content/generate.mjs`. Ids, chapter and difficulty never
// change; title, description, expected output and concepts follow the
// learner's language, so grading checks "Even" in English and "Gerade" in
// German (decision 5).
const _translations = {};
for (const lang of ['en', 'de']) {
  try {
    _translations[lang] = require(`./l10n/${lang}.json`).problems;
  } catch (_) {
    console.error(`Problem translations for "${lang}" are missing; run node content/generate.mjs`);
  }
}
const _localized = new Map();

/**
 * Returns the problem with this id in `lang` ('tr' when omitted or unknown),
 * or null. Safe for any input type.
 */
function getProblem(id, lang = 'tr') {
  const base = typeof id === 'string' ? _byId.get(id) || null : null;
  const t = base && _translations[lang] && _translations[lang][id];
  if (!t) return base;
  const key = `${lang}:${id}`;
  if (!_localized.has(key)) {
    _localized.set(key, Object.freeze({
      ...base,
      title: t.title,
      description: t.description,
      expectedOutput: t.expectedOutput || base.expectedOutput,
      concepts: t.concepts,
      lang,
    }));
  }
  return _localized.get(key);
}

// Per-chapter, per-difficulty id lists used by the unlock logic:
// [{ Kolay: ['1','2'], Orta: ['3','4'], Zor: ['5'] }, ...]
const CHAPTERS = [];
for (const p of PROBLEMS) {
  const ch = (CHAPTERS[p.chapter] ||= { Kolay: [], Orta: [], Zor: [] });
  ch[p.difficulty].push(p.id);
}

module.exports = { PROBLEMS, CHAPTERS, getProblem };
