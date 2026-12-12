// Single source of truth for the backend's problem catalog. The grader
// (routes/code.js), the unlock logic (CHAPTERS) and Koda's prompts
// (services/aiTutor.js) all read from here.
//
// Ids must stay in sync with frontend/lib/data/problems.dart.
//
// `expectedOutput` is exactly what a correct program prints, trailing
// newline included. `chapter` is 0-based.
//
// `tests` (optional): the program is run once per test with `input` on stdin
// and graded against `output`, so a program that only prints the expected
// answer (printf("12")) doesn't pass. The problem is solved only when every
// test passes. `hidden: true` tests are never shown to the learner or Koda;
// only whether they passed. When a problem has tests, `expectedOutput` is the
// first test's output (shown in places that expect a single answer).
// A test's `output` can be { tr, en, de } when the answer is a word; a test
// can give `files` ({ 'veri.txt': '...' }) instead of `input`, for problems
// that read a file.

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
    description: 'Klavyeden iki tam sayı oku (scanf), toplamlarını ekrana yazdır. Sadece toplamı yazdır. Çalıştırınca terminale iki sayı yazıp Enter\'a bas, örneğin: 5 7',
    expectedOutput: '12\n',
    tests: [
      { input: '5 7\n', output: '12\n' },
      { input: '-3 10\n', output: '7\n' },
      { input: '0 0\n', output: '0\n', hidden: true },
      { input: '1250 -480\n', output: '770\n', hidden: true },
      { input: '-20 -22\n', output: '-42\n', hidden: true },
    ],
    concepts: ['değişkenler', 'scanf', 'aritmetik operatörler', 'int'],
  },
  {
    id: '3', chapter: 0, difficulty: 'Orta', topic: 'Matematiksel İşlem',
    title: 'Dairenin Alanı',
    description: 'Klavyeden dairenin yarıçapını oku (ondalıklı olabilir), alanını hesapla (pi=3.14) ve iki ondalık basamakla yazdır.',
    expectedOutput: '78.50\n',
    tests: [
      { input: '5\n', output: '78.50\n' },
      { input: '2\n', output: '12.56\n' },
      { input: '10\n', output: '314.00\n', hidden: true },
      { input: '0\n', output: '0.00\n', hidden: true },
      { input: '7\n', output: '153.86\n', hidden: true },
    ],
    concepts: ['float', 'sabitler (#define veya const)', 'matematiksel işlemler', 'scanf'],
  },
  {
    id: '4', chapter: 0, difficulty: 'Orta', topic: 'Tip Dönüşümü',
    title: "Celsius'tan Fahrenheit'a",
    description: 'Klavyeden bir Celsius sıcaklığı (tam sayı) oku, Fahrenheit\'a çevir (F = C * 1.8 + 32) ve tam sayı olarak yazdır.',
    expectedOutput: '68\n',
    tests: [
      { input: '20\n', output: '68\n' },
      { input: '0\n', output: '32\n' },
      { input: '100\n', output: '212\n', hidden: true },
      { input: '-40\n', output: '-40\n', hidden: true },
      { input: '35\n', output: '95\n', hidden: true },
    ],
    concepts: ['tip dönüşümü', 'temel matematik', 'printf format', 'scanf'],
  },
  {
    id: '5', chapter: 0, difficulty: 'Zor', topic: 'Çıktı Formatlama',
    title: 'Dikdörtgen Çevresi',
    description: 'Klavyeden dikdörtgenin kısa ve uzun kenarını (iki tam sayı) oku, çevresini hesapla ve "Cevre: X" şeklinde yazdır (örneğin 4 ve 7 için "Cevre: 22").',
    expectedOutput: 'Cevre: 22\n',
    tests: [
      { input: '4 7\n', output: { tr: 'Cevre: 22\n', en: 'Perimeter: 22\n', de: 'Umfang: 22\n' } },
      { input: '1 1\n', output: { tr: 'Cevre: 4\n', en: 'Perimeter: 4\n', de: 'Umfang: 4\n' } },
      { input: '10 3\n', output: { tr: 'Cevre: 26\n', en: 'Perimeter: 26\n', de: 'Umfang: 26\n' }, hidden: true },
      { input: '0 5\n', output: { tr: 'Cevre: 10\n', en: 'Perimeter: 10\n', de: 'Umfang: 10\n' }, hidden: true },
      { input: '12 30\n', output: { tr: 'Cevre: 84\n', en: 'Perimeter: 84\n', de: 'Umfang: 84\n' }, hidden: true },
    ],
    concepts: ['değişkenler', 'temel matematik', 'çıktı formatlama', 'scanf'],
  },

  // ── Bölüm 2: Akış Kontrolü ──
  {
    id: '6', chapter: 1, difficulty: 'Kolay', topic: 'Döngüler',
    title: '1\'den n\'ye Sayma',
    description: 'Klavyeden bir tam sayı (n) oku, 1\'den n\'ye kadar sayıları aralarında boşluk bırakarak yazdır.',
    expectedOutput: '1 2 3 4 5 6 7 8 9 10 \n',
    tests: [
      { input: '10\n', output: '1 2 3 4 5 6 7 8 9 10 \n' },
      { input: '3\n', output: '1 2 3 \n' },
      { input: '1\n', output: '1 \n', hidden: true },
      { input: '7\n', output: '1 2 3 4 5 6 7 \n', hidden: true },
      { input: '15\n', output: '1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 \n', hidden: true },
    ],
    concepts: ['for döngüsü', 'sayaç değişkenleri', 'scanf'],
  },
  {
    id: '7', chapter: 1, difficulty: 'Kolay', topic: 'Koşullar',
    title: 'Tek mi Çift mi?',
    description: 'Klavyeden bir tam sayı oku; çiftse "Cift", tekse "Tek" yazdır.',
    expectedOutput: 'Cift\n',
    tests: [
      { input: '14\n', output: { tr: 'Cift\n', en: 'Even\n', de: 'Gerade\n' } },
      { input: '7\n', output: { tr: 'Tek\n', en: 'Odd\n', de: 'Ungerade\n' } },
      { input: '0\n', output: { tr: 'Cift\n', en: 'Even\n', de: 'Gerade\n' }, hidden: true },
      { input: '-3\n', output: { tr: 'Tek\n', en: 'Odd\n', de: 'Ungerade\n' }, hidden: true },
      { input: '100\n', output: { tr: 'Cift\n', en: 'Even\n', de: 'Gerade\n' }, hidden: true },
    ],
    concepts: ['if-else', 'mod alma operatörü (%)', 'scanf'],
  },
  {
    id: '8', chapter: 1, difficulty: 'Orta', topic: 'Döngüler',
    title: 'Çarpım Tablosu',
    description: 'Klavyeden bir tam sayı (n) oku, n\'in çarpım tablosunu 1\'den 10\'a kadar "n x 1 = sonuç" formatında yazdır (örneğin 5 için ilk satır "5 x 1 = 5").',
    expectedOutput: '5 x 1 = 5\n5 x 2 = 10\n5 x 3 = 15\n5 x 4 = 20\n5 x 5 = 25\n5 x 6 = 30\n5 x 7 = 35\n5 x 8 = 40\n5 x 9 = 45\n5 x 10 = 50\n',
    tests: [
      { input: '5\n', output: '5 x 1 = 5\n5 x 2 = 10\n5 x 3 = 15\n5 x 4 = 20\n5 x 5 = 25\n5 x 6 = 30\n5 x 7 = 35\n5 x 8 = 40\n5 x 9 = 45\n5 x 10 = 50\n' },
      { input: '3\n', output: '3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15\n3 x 6 = 18\n3 x 7 = 21\n3 x 8 = 24\n3 x 9 = 27\n3 x 10 = 30\n' },
      { input: '7\n', output: '7 x 1 = 7\n7 x 2 = 14\n7 x 3 = 21\n7 x 4 = 28\n7 x 5 = 35\n7 x 6 = 42\n7 x 7 = 49\n7 x 8 = 56\n7 x 9 = 63\n7 x 10 = 70\n', hidden: true },
      { input: '1\n', output: '1 x 1 = 1\n1 x 2 = 2\n1 x 3 = 3\n1 x 4 = 4\n1 x 5 = 5\n1 x 6 = 6\n1 x 7 = 7\n1 x 8 = 8\n1 x 9 = 9\n1 x 10 = 10\n', hidden: true },
      { input: '12\n', output: '12 x 1 = 12\n12 x 2 = 24\n12 x 3 = 36\n12 x 4 = 48\n12 x 5 = 60\n12 x 6 = 72\n12 x 7 = 84\n12 x 8 = 96\n12 x 9 = 108\n12 x 10 = 120\n', hidden: true },
    ],
    concepts: ['for döngüsü', 'formatlı string (%d)', 'scanf'],
  },
  {
    id: '9', chapter: 1, difficulty: 'Orta', topic: 'Koşullar',
    title: 'Geçme Notu',
    description: 'Klavyeden vize ve final notunu (tam sayı) oku. Ortalama = vize × %40 + final × %60; ortalama ≥ 60 ise "Gecti", değilse "Kaldi" yazdır.',
    expectedOutput: 'Gecti\n',
    tests: [
      { input: '50 70\n', output: { tr: 'Gecti\n', en: 'Passed\n', de: 'Bestanden\n' } },
      { input: '30 50\n', output: { tr: 'Kaldi\n', en: 'Failed\n', de: 'Durchgefallen\n' } },
      { input: '100 100\n', output: { tr: 'Gecti\n', en: 'Passed\n', de: 'Bestanden\n' }, hidden: true },
      { input: '60 55\n', output: { tr: 'Kaldi\n', en: 'Failed\n', de: 'Durchgefallen\n' }, hidden: true },
      { input: '40 80\n', output: { tr: 'Gecti\n', en: 'Passed\n', de: 'Bestanden\n' }, hidden: true },
    ],
    concepts: ['if-else', 'ağırlıklı ortalama', 'koşullu ifadeler', 'scanf'],
  },
  {
    id: '10', chapter: 1, difficulty: 'Zor', topic: 'Döngüler',
    title: 'FizzBuzz',
    description: 'Klavyeden bir tam sayı (n) oku. 1\'den n\'e kadar: 3\'ün katı→Fizz, 5\'in katı→Buzz, ikisinin katı→FizzBuzz, diğerleri→sayı. Boşluklu yaz.',
    expectedOutput: '1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz \n',
    tests: [
      { input: '15\n', output: '1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz \n' },
      { input: '5\n', output: '1 2 Fizz 4 Buzz \n' },
      { input: '1\n', output: '1 \n', hidden: true },
      { input: '3\n', output: '1 2 Fizz \n', hidden: true },
      { input: '30\n', output: '1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz 16 17 Fizz 19 Buzz Fizz 22 23 Fizz Buzz 26 Fizz 28 29 FizzBuzz \n', hidden: true },
    ],
    concepts: ['if-else if-else', 'mantıksal operatörler (&&)', 'döngüler', 'scanf'],
  },

  // ── Bölüm 3: Fonksiyonlar ──
  {
    id: '11', chapter: 2, difficulty: 'Kolay', topic: 'Fonksiyonlar',
    title: 'Faktöriyel Hesaplama',
    description: '"faktoriyel" fonksiyonu yaz; klavyeden bir tam sayı (n, 0–10 arası) oku, faktoriyel(n) sonucunu yazdır.',
    expectedOutput: '120\n',
    tests: [
      { input: '5\n', output: '120\n' },
      { input: '3\n', output: '6\n' },
      { input: '0\n', output: '1\n', hidden: true },
      { input: '1\n', output: '1\n', hidden: true },
      { input: '10\n', output: '3628800\n', hidden: true },
    ],
    concepts: ['fonksiyon tanımlama', 'parametreler', 'return ifadesi', 'scanf'],
  },
  {
    id: '12', chapter: 2, difficulty: 'Kolay', topic: 'Fonksiyonlar',
    title: 'Maksimum Bulma',
    description: '"maxBul" fonksiyonu yaz; klavyeden iki tam sayı oku, büyüğünü yazdır.',
    expectedOutput: '25\n',
    tests: [
      { input: '15 25\n', output: '25\n' },
      { input: '8 3\n', output: '8\n' },
      { input: '-5 -2\n', output: '-2\n', hidden: true },
      { input: '7 7\n', output: '7\n', hidden: true },
      { input: '0 -1\n', output: '0\n', hidden: true },
    ],
    concepts: ['fonksiyonlar', 'if-else', 'return mekanizması', 'scanf'],
  },
  {
    id: '13', chapter: 2, difficulty: 'Orta', topic: 'Fonksiyonlar',
    title: 'Asal Sayı Kontrolü',
    description: 'Asal kontrolü yapan bir fonksiyon yaz; klavyeden bir tam sayı oku, "Asal" veya "Asal Degil" yazdır.',
    expectedOutput: 'Asal\n',
    tests: [
      { input: '17\n', output: { tr: 'Asal\n', en: 'Prime\n', de: 'Primzahl\n' } },
      { input: '15\n', output: { tr: 'Asal Degil\n', en: 'Not Prime\n', de: 'Keine Primzahl\n' } },
      { input: '2\n', output: { tr: 'Asal\n', en: 'Prime\n', de: 'Primzahl\n' }, hidden: true },
      { input: '1\n', output: { tr: 'Asal Degil\n', en: 'Not Prime\n', de: 'Keine Primzahl\n' }, hidden: true },
      { input: '97\n', output: { tr: 'Asal\n', en: 'Prime\n', de: 'Primzahl\n' }, hidden: true },
    ],
    concepts: ['yardımcı fonksiyonlar', 'döngü ile bölünebilme kontrolü', 'boolean mantığı', 'scanf'],
  },
  {
    id: '14', chapter: 2, difficulty: 'Orta', topic: 'Fonksiyonlar',
    title: 'Üs Alma',
    description: 'Taban ve üssü parametre alan, sonucu döndüren bir fonksiyon yaz; klavyeden taban ve üssü (tam sayı, üs ≥ 0) oku, sonucu yazdır.',
    expectedOutput: '8\n',
    tests: [
      { input: '2 3\n', output: '8\n' },
      { input: '3 2\n', output: '9\n' },
      { input: '5 0\n', output: '1\n', hidden: true },
      { input: '2 10\n', output: '1024\n', hidden: true },
      { input: '-2 3\n', output: '-8\n', hidden: true },
    ],
    concepts: ['fonksiyon argümanları', 'döngü ile hesaplama', 'scanf'],
  },
  {
    id: '15', chapter: 2, difficulty: 'Zor', topic: 'Fonksiyonlar',
    title: 'Protein Hedefi',
    description: 'Kilo ve kilo başına gramı alıp çarpan bir fonksiyon yaz; klavyeden kilo ve katsayıyı (ondalıklı olabilir) oku, günlük protein ihtiyacını ondalıksız yazdır (örneğin 70 ve 2.0 için 140).',
    expectedOutput: '140\n',
    tests: [
      { input: '70 2.0\n', output: '140\n' },
      { input: '50 1.6\n', output: '80\n' },
      { input: '80 2.2\n', output: '176\n', hidden: true },
      { input: '60 1.5\n', output: '90\n', hidden: true },
      { input: '90 1.8\n', output: '162\n', hidden: true },
    ],
    concepts: ['fonksiyon parametreleri', 'float', 'return', 'scanf'],
  },

  // ── Bölüm 4: Diziler ──
  {
    id: '16', chapter: 3, difficulty: 'Kolay', topic: 'Diziler',
    title: 'En Büyük Elemanı Bulma',
    description: 'Klavyeden 5 tam sayı oku, bir diziye koy ve en büyüğünü yazdır.',
    expectedOutput: '89\n',
    tests: [
      { input: '12 45 7 89 23\n', output: '89\n' },
      { input: '1 2 3 4 5\n', output: '5\n' },
      { input: '-1 -5 -3 -2 -4\n', output: '-1\n', hidden: true },
      { input: '9 9 9 9 9\n', output: '9\n', hidden: true },
      { input: '100 0 50 25 75\n', output: '100\n', hidden: true },
    ],
    concepts: ['dizilerde gezinme', 'maksimum değer bulma algoritması', 'scanf'],
  },
  {
    id: '17', chapter: 3, difficulty: 'Kolay', topic: 'Diziler',
    title: 'Dizide Eleman Arama',
    description: 'Klavyeden 5 farklı tam sayı, ardından aranacak sayıyı oku. Aranan sayı dizinin hangi indeksindeyse "Bulundu: indeks" yazdır (aranan sayı dizide mutlaka var).',
    expectedOutput: 'Bulundu: 2\n',
    tests: [
      { input: '10 25 30 45 50 30\n', output: { tr: 'Bulundu: 2\n', en: 'Found: 2\n', de: 'Gefunden: 2\n' } },
      { input: '7 3 9 1 5 7\n', output: { tr: 'Bulundu: 0\n', en: 'Found: 0\n', de: 'Gefunden: 0\n' } },
      { input: '5 4 3 2 1 1\n', output: { tr: 'Bulundu: 4\n', en: 'Found: 4\n', de: 'Gefunden: 4\n' }, hidden: true },
      { input: '-3 8 -1 6 2 -1\n', output: { tr: 'Bulundu: 2\n', en: 'Found: 2\n', de: 'Gefunden: 2\n' }, hidden: true },
      { input: '11 22 33 44 55 44\n', output: { tr: 'Bulundu: 3\n', en: 'Found: 3\n', de: 'Gefunden: 3\n' }, hidden: true },
    ],
    concepts: ['diziler', 'lineer arama (linear search)', 'break deyimi', 'scanf'],
  },
  {
    id: '18', chapter: 3, difficulty: 'Orta', topic: 'Diziler',
    title: 'Dizi Sıralama',
    description: 'Klavyeden 5 tam sayı oku, küçükten büyüğe sırala ve aralarında boşluk bırakarak yazdır.',
    expectedOutput: '1 2 3 5 8 \n',
    tests: [
      { input: '5 2 8 1 3\n', output: '1 2 3 5 8 \n' },
      { input: '9 7 5 3 1\n', output: '1 3 5 7 9 \n' },
      { input: '-2 0 -5 4 1\n', output: '-5 -2 0 1 4 \n', hidden: true },
      { input: '4 4 2 2 1\n', output: '1 2 2 4 4 \n', hidden: true },
      { input: '100 50 75 25 0\n', output: '0 25 50 75 100 \n', hidden: true },
    ],
    concepts: ['diziler', 'iç içe döngüler', 'Bubble Sort mantığı', 'scanf'],
  },
  {
    id: '19', chapter: 3, difficulty: 'Orta', topic: 'Diziler',
    title: 'String Ters Çevirme',
    description: 'Klavyeden bir metin oku (tek kelime, boşluksuz, en fazla 50 karakter), tersine çevir ve yazdır.',
    expectedOutput: 'nraeLdoK\n',
    tests: [
      { input: 'KodLearn\n', output: 'nraeLdoK\n' },
      { input: 'abc\n', output: 'cba\n' },
      { input: 'Merhaba\n', output: 'abahreM\n', hidden: true },
      { input: 'C\n', output: 'C\n', hidden: true },
      { input: 'Programlama\n', output: 'amalmargorP\n', hidden: true },
    ],
    concepts: ['char array', 'string.h', 'indeks manipülasyonu', 'scanf'],
  },
  {
    id: '20', chapter: 3, difficulty: 'Zor', topic: 'Diziler',
    title: 'Satranç Piyon Terfisi',
    description: 'Klavyeden 8 tam sayı (0 ya da 1) oku: piyonun bulunduğu kare 1, diğerleri 0. Piyon son karedeyse (indeks 7) "Terfi", değilse "Devam" yazdır.',
    expectedOutput: 'Terfi\n',
    tests: [
      { input: '0 0 0 0 0 0 0 1\n', output: { tr: 'Terfi\n', en: 'Promote\n', de: 'Umwandlung\n' } },
      { input: '1 0 0 0 0 0 0 0\n', output: { tr: 'Devam\n', en: 'Continue\n', de: 'Weiter\n' } },
      { input: '0 0 0 0 0 0 1 0\n', output: { tr: 'Devam\n', en: 'Continue\n', de: 'Weiter\n' }, hidden: true },
      { input: '0 0 0 1 0 0 0 0\n', output: { tr: 'Devam\n', en: 'Continue\n', de: 'Weiter\n' }, hidden: true },
      { input: '0 0 0 0 0 0 0 1\n', output: { tr: 'Terfi\n', en: 'Promote\n', de: 'Umwandlung\n' }, hidden: true },
    ],
    concepts: ['diziler', 'indeks kontrolü', 'koşullu ifadeler', 'scanf'],
  },

  // ── Bölüm 5: İşaretçiler ──
  {
    id: '21', chapter: 4, difficulty: 'Kolay', topic: 'İşaretçiler',
    title: 'Pointer Değerini Güncelleme',
    description: 'Bir int değişkene 50 ata. Klavyeden yeni bir değer oku ve bu değeri değişkene pointer aracılığıyla yaz (*ptr). Değişkenin son değerini yazdır.',
    expectedOutput: '100\n',
    tests: [
      { input: '100\n', output: '100\n' },
      { input: '7\n', output: '7\n' },
      { input: '0\n', output: '0\n', hidden: true },
      { input: '-15\n', output: '-15\n', hidden: true },
      { input: '2024\n', output: '2024\n', hidden: true },
    ],
    concepts: ['pointer ile atama (*ptr = x)', 'bellek manipülasyonu', 'scanf'],
  },
  {
    id: '22', chapter: 4, difficulty: 'Kolay', topic: 'İşaretçiler',
    title: 'Karakter Karakter Yazdırma',
    description: 'Klavyeden bir metin oku (tek kelime, boşluksuz, en fazla 50 karakter) ve char pointer + döngü ile \\0\'a kadar karakter karakter yazdır.',
    expectedOutput: 'Programlama\n',
    tests: [
      { input: 'Programlama\n', output: 'Programlama\n' },
      { input: 'KodLearn\n', output: 'KodLearn\n' },
      { input: 'C\n', output: 'C\n', hidden: true },
      { input: 'Merhaba\n', output: 'Merhaba\n', hidden: true },
      { input: 'abc123\n', output: 'abc123\n', hidden: true },
    ],
    concepts: ['char pointer', 'null terminator (\\0)', 'scanf'],
  },
  {
    id: '23', chapter: 4, difficulty: 'Orta', topic: 'İşaretçiler',
    title: 'Pointer ile Dizi Toplamı',
    description: 'Klavyeden 5 tam sayı oku, bir diziye koy ve toplamını sadece pointer aritmetiğiyle (ptr++) hesapla.',
    expectedOutput: '15\n',
    tests: [
      { input: '1 2 3 4 5\n', output: '15\n' },
      { input: '10 20 30 40 50\n', output: '150\n' },
      { input: '-1 -2 -3 -4 -5\n', output: '-15\n', hidden: true },
      { input: '0 0 0 0 7\n', output: '7\n', hidden: true },
      { input: '100 -100 5 5 5\n', output: '15\n', hidden: true },
    ],
    concepts: ['pointer aritmetiği', 'diziler ve pointer ilişkisi', 'scanf'],
  },
  {
    id: '24', chapter: 4, difficulty: 'Orta', topic: 'İşaretçiler',
    title: 'Pointer ile String Uzunluğu',
    description: 'Klavyeden bir metin oku (tek kelime, boşluksuz, en fazla 50 karakter) ve uzunluğunu strlen kullanmadan pointer ile hesapla.',
    expectedOutput: '8\n',
    tests: [
      { input: 'KodLearn\n', output: '8\n' },
      { input: 'C\n', output: '1\n' },
      { input: 'Merhaba\n', output: '7\n', hidden: true },
      { input: 'Programlama\n', output: '11\n', hidden: true },
      { input: 'abc\n', output: '3\n', hidden: true },
    ],
    concepts: ['pointer aritmetiği', 'string döngüleri', 'scanf'],
  },
  {
    id: '25', chapter: 4, difficulty: 'Zor', topic: 'İşaretçiler',
    title: 'Pointer ile Yer Değiştirme',
    description: 'Pointer kullanan bir swap fonksiyonu yaz; klavyeden a ve b\'yi (tam sayı) oku, swap ile yer değiştir; önce a sonra boşluk b yazdır.',
    expectedOutput: '20 10\n',
    tests: [
      { input: '10 20\n', output: '20 10\n' },
      { input: '1 2\n', output: '2 1\n' },
      { input: '-5 7\n', output: '7 -5\n', hidden: true },
      { input: '0 0\n', output: '0 0\n', hidden: true },
      { input: '123 -45\n', output: '-45 123\n', hidden: true },
    ],
    concepts: ['pointer (*)', 'adres operatörü (&)', 'pass by reference', 'scanf'],
  },

  // ── Bölüm 6: Yapı ve Dosya ──
  {
    id: '26', chapter: 5, difficulty: 'Kolay', topic: 'Yapı ve Dosya',
    title: 'Öğrenci Not Kaydı',
    description: '"Ogrenci" struct: ad, yaş, not. Klavyeden ad (tek kelime), yaş ve notu oku, struct\'a kaydet ve "Ad: Ali, Not: 85.50" biçiminde yazdır.',
    expectedOutput: 'Ad: Ali, Not: 85.50\n',
    tests: [
      { input: 'Ali 20 85.5\n', output: { tr: 'Ad: Ali, Not: 85.50\n', en: 'Name: Ali, Grade: 85.50\n', de: 'Name: Ali, Note: 85.50\n' } },
      { input: 'Ayse 19 92\n', output: { tr: 'Ad: Ayse, Not: 92.00\n', en: 'Name: Ayse, Grade: 92.00\n', de: 'Name: Ayse, Note: 92.00\n' } },
      { input: 'Mehmet 21 70.25\n', output: { tr: 'Ad: Mehmet, Not: 70.25\n', en: 'Name: Mehmet, Grade: 70.25\n', de: 'Name: Mehmet, Note: 70.25\n' }, hidden: true },
      { input: 'Zeynep 22 100\n', output: { tr: 'Ad: Zeynep, Not: 100.00\n', en: 'Name: Zeynep, Grade: 100.00\n', de: 'Name: Zeynep, Note: 100.00\n' }, hidden: true },
      { input: 'Can 18 0\n', output: { tr: 'Ad: Can, Not: 0.00\n', en: 'Name: Can, Grade: 0.00\n', de: 'Name: Can, Note: 0.00\n' }, hidden: true },
    ],
    concepts: ['struct', 'typedef', 'nokta operatörü (.)', 'scanf'],
  },
  {
    id: '27', chapter: 5, difficulty: 'Kolay', topic: 'Yapı ve Dosya',
    title: 'Antrenman Kaydı',
    description: '"Antrenman" struct: hareket, set, tekrar. Hareket "Bench Press" olsun; klavyeden set ve tekrar sayısını oku ve "Hareket: Bench Press, Set: 4, Tekrar: 10" biçiminde yazdır.',
    expectedOutput: 'Hareket: Bench Press, Set: 4, Tekrar: 10\n',
    tests: [
      { input: '4 10\n', output: { tr: 'Hareket: Bench Press, Set: 4, Tekrar: 10\n', en: 'Exercise: Bench Press, Sets: 4, Reps: 10\n', de: 'Uebung: Bench Press, Saetze: 4, Wiederholungen: 10\n' } },
      { input: '3 12\n', output: { tr: 'Hareket: Bench Press, Set: 3, Tekrar: 12\n', en: 'Exercise: Bench Press, Sets: 3, Reps: 12\n', de: 'Uebung: Bench Press, Saetze: 3, Wiederholungen: 12\n' } },
      { input: '5 5\n', output: { tr: 'Hareket: Bench Press, Set: 5, Tekrar: 5\n', en: 'Exercise: Bench Press, Sets: 5, Reps: 5\n', de: 'Uebung: Bench Press, Saetze: 5, Wiederholungen: 5\n' }, hidden: true },
      { input: '1 20\n', output: { tr: 'Hareket: Bench Press, Set: 1, Tekrar: 20\n', en: 'Exercise: Bench Press, Sets: 1, Reps: 20\n', de: 'Uebung: Bench Press, Saetze: 1, Wiederholungen: 20\n' }, hidden: true },
      { input: '10 8\n', output: { tr: 'Hareket: Bench Press, Set: 10, Tekrar: 8\n', en: 'Exercise: Bench Press, Sets: 10, Reps: 8\n', de: 'Uebung: Bench Press, Saetze: 10, Wiederholungen: 8\n' }, hidden: true },
    ],
    concepts: ['struct', 'strcpy', 'scanf'],
  },
  {
    id: '28', chapter: 5, difficulty: 'Orta', topic: 'Yapı ve Dosya',
    title: 'İki Nokta Arası Mesafe',
    description: '"Nokta" struct ile iki nokta arasındaki mesafeyi hesapla: klavyeden x1 y1 x2 y2 (tam sayı) oku, mesafeyi iki ondalık basamakla yazdır.',
    expectedOutput: '5.00\n',
    tests: [
      { input: '0 0 3 4\n', output: '5.00\n' },
      { input: '1 1 1 1\n', output: '0.00\n' },
      { input: '-1 -1 2 3\n', output: '5.00\n', hidden: true },
      { input: '0 0 5 12\n', output: '13.00\n', hidden: true },
      { input: '2 3 2 10\n', output: '7.00\n', hidden: true },
    ],
    concepts: ['math.h (sqrt, pow)', 'struct', 'fonksiyon argümanı', 'scanf'],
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
    description: '"veri.txt" dosyasını oku (içinde tek bir kelime var) ve o kelimeyi ekrana yazdır. Dosyanın içeriği her testte farklıdır; örneğin içinde "KodLearn" varsa "KodLearn" yazdır.',
    expectedOutput: 'KodLearn\n',
    tests: [
      { files: { 'veri.txt': 'KodLearn\n' }, output: 'KodLearn\n' },
      { files: { 'veri.txt': 'Merhaba\n' }, output: 'Merhaba\n' },
      { files: { 'veri.txt': 'C\n' }, output: 'C\n', hidden: true },
      { files: { 'veri.txt': 'Programlama\n' }, output: 'Programlama\n', hidden: true },
      { files: { 'veri.txt': 'Istanbul\n' }, output: 'Istanbul\n', hidden: true },
    ],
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

// A test's `output` is either one string (numbers, the same in every language)
// or { tr, en, de } when the answer is a word ("Cift" / "Even" / "Gerade").
function _localTests(tests, lang) {
  if (!tests) return tests;
  return Object.freeze(tests.map((x) => Object.freeze({
    ...x,
    output: typeof x.output === 'string' ? x.output : x.output[lang] ?? x.output.tr,
  })));
}

/**
 * Returns the problem with this id in `lang` ('tr' when omitted or unknown),
 * or null. Safe for any input type.
 */
function getProblem(id, lang = 'tr') {
  const base = typeof id === 'string' ? _byId.get(id) || null : null;
  if (!base) return null;
  const t = _translations[lang] && _translations[lang][id];
  if (!t && !base.tests) return base;
  const key = `${t ? lang : 'tr'}:${id}`;
  if (!_localized.has(key)) {
    const tests = _localTests(base.tests, t ? lang : 'tr');
    _localized.set(key, Object.freeze({
      ...base,
      ...(t ? { title: t.title, description: t.description, concepts: t.concepts, lang } : {}),
      // With tests, the single answer shown in places that expect one is the
      // first test's output, in this language.
      expectedOutput: tests ? tests[0].output : (t && t.expectedOutput) || base.expectedOutput,
      tests,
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
