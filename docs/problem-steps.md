# Adım Adım Problemler — taslak (gözden geçirme için)

**Durum:** Yusuf tarafından onaylandı · 2026-11-26 — uygulamadaki kaynak bu dosya (`frontend/lib/data/problem_steps.dart` buradan üretilir)
**Plan:** `docs/accessibility-plan.md`, Phase 5 (karar 3: Claude yazar, Yusuf gözden geçirir)

## Nasıl gözden geçirilir

Bu dosyayı doğrudan düzenleyebilirsin: adımları değiştir, sil, ekle ya da yanına not yaz. Onaylandıktan sonra adımlar `frontend/lib/data/problems.dart` içine taşınacak ve editörde işaretlenebilir bir kontrol listesi olarak görünecek.

**Yazım kuralları (taslağı bunlara göre yazdım):**
- Her problem 3–5 adım; her adım tek bir iş.
- Adım, *ne* yapılacağını ve hangi C özelliğinin kullanılacağını söyler; çözüm kodunu vermez.
- Çıktı biçimi önemliyse (boşluk, iki nokta, ondalık) son adım bunu açıkça söyler — Phase 3'teki karşılaştırmada en sık görülen hatalar bunlar.
- Dil sade: kısa, düz cümleler; deyim ya da emoji yok.

**Gözden geçirmede verilen kararlar:**
- Problem 3: formül verilmez ("formülü hatırla"), problem 5 ile aynı kural.
- Problem 10: kontrol sırası adımda kalır.
- Problem 15: adım olduğu gibi kalır; `%d` hatasını Koda ve karşılaştırma yakalar.

---

## 1. Bölüm: C Diline Giriş

**1 · Merhaba Dünya** (Kolay) — beklenen: `Merhaba Dunya!`
1. `stdio.h` kütüphanesini ekle.
2. `main` fonksiyonunu yaz.
3. `printf` ile "Merhaba Dunya!" metnini ve satır sonunu yazdır.
4. `main` fonksiyonundan 0 döndür.

**2 · Toplama İşlemi** (Kolay) — beklenen: `12` (girdi `5 7`; ayrıca gizli testler)
1. İki `int` değişken tanımla.
2. `scanf` ile klavyeden iki sayı oku (değişkenlerin adresini `&` ile ver).
3. Toplamlarını üçüncü bir değişkende hesapla.
4. Sadece toplamı `%d` ile yazdır.

**3 · Dairenin Alanı** (Orta) — beklenen: `78.50` (girdi `5`; ayrıca gizli testler)
1. pi değerini (3.14) bir sabit ya da `float` değişken olarak tanımla.
2. Yarıçap için bir `float` değişken tanımla ve `scanf` ile oku (`%f`).
3. Dairenin alan formülünü hatırla ve alanı hesapla.
4. Sonucu iki ondalık basamakla yazdır (`%.2f`).

**4 · Celsius'tan Fahrenheit'a** (Orta) — beklenen: `68` (girdi `20`; ayrıca gizli testler)
1. Celsius değerini `scanf` ile klavyeden oku ve bir değişkende tut.
2. Fahrenheit'ı problemdeki formülle hesapla (F = C × 1.8 + 32).
3. Sonucu tam sayıya çevir (tip dönüşümü).
4. `%d` ile yazdır.

**5 · Dikdörtgen Çevresi** (Zor) — beklenen: `Cevre: 22` (girdi `4 7`; ayrıca gizli testler)
1. Kısa ve uzun kenar için iki değişken tanımla ve `scanf` ile oku.
2. Dikdörtgenin çevre formülünü hatırla ve çevreyi hesapla.
3. Çıktıyı tam olarak `Cevre: 22` biçiminde yazdır — iki noktadan sonra bir boşluk var.

## 2. Bölüm: Akış Kontrolü

**6 · 1'den n'ye Sayma** (Kolay) — beklenen: `1 2 3 4 5 6 7 8 9 10 ` (girdi `10`; ayrıca gizli testler)
1. n'i `scanf` ile oku; 1'den başlayıp n'de biten bir `for` döngüsü kur.
2. Döngüde her sayıyı ve ardından bir boşluk yazdır.
3. Döngü bittikten sonra satır sonu yazdır.

**7 · Tek mi Çift mi?** (Kolay) — beklenen: `Cift` (girdi `14`; ayrıca gizli testler)
1. Sayıyı `scanf` ile klavyeden oku.
2. `%` operatörüyle sayının 2'ye bölümünden kalanı bul.
3. `if-else` ile kalan 0 ise "Cift", değilse "Tek" yazdır.

**8 · Çarpım Tablosu** (Orta) — beklenen: `n x 1 = …` … `n x 10 = …` (10 satır; girdi `5` için `5 x 1 = 5` … `5 x 10 = 50`)
1. n'i `scanf` ile oku; 1'den 10'a giden bir `for` döngüsü kur.
2. Her adımda n ile döngü değişkenini çarp.
3. Her satırı `n x i = sonuç` biçiminde yazdır ve satır sonu ekle — `x` işaretinin iki yanında birer boşluk var.

**9 · Geçme Notu** (Orta) — beklenen: `Gecti` (girdi `50 70`; ayrıca gizli testler)
1. Vize ve final notlarını `scanf` ile oku.
2. Ortalamayı hesapla: vizenin %40'ı ile finalin %60'ının toplamı.
3. Ortalama 60 ya da üstüyse "Gecti", değilse "Kaldi" yazdır.

**10 · FizzBuzz** (Zor) — beklenen: `1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz ` (girdi `15`; ayrıca gizli testler)
1. n'i `scanf` ile oku; 1'den n'e giden bir `for` döngüsü kur.
2. Sayının hem 3'e hem 5'e bölünüp bölünmediğini kontrol et ("FizzBuzz").
3. Sonra yalnız 3'e ("Fizz") ve yalnız 5'e ("Buzz") bölünmeyi kontrol et.
4. Hiçbiri değilse sayının kendisini yazdır.
5. Her çıktıdan sonra bir boşluk bırak.

## 3. Bölüm: Fonksiyonlar

**11 · Faktöriyel Hesaplama** (Kolay) — beklenen: `120` (girdi `5`; ayrıca gizli testler)
1. `int` alan ve `int` döndüren `faktoriyel` adlı bir fonksiyon tanımla.
2. Fonksiyonun içinde 1'den n'ye kadar çarpan bir döngü kur (ya da özyineleme kullan).
3. Sonucu `return` ile döndür.
4. `main` içinde n'i `scanf` ile oku ve `faktoriyel(n)` sonucunu yazdır.

**12 · Maksimum Bulma** (Kolay) — beklenen: `25` (girdi `15 25`; ayrıca gizli testler)
1. İki `int` parametre alan `maxBul` adlı bir fonksiyon tanımla.
2. `if-else` ile büyük olanı `return` et.
3. `main` içinde iki sayıyı `scanf` ile oku ve `maxBul` sonucunu yazdır.

**13 · Asal Sayı Kontrolü** (Orta) — beklenen: `Asal` (girdi `17`; ayrıca gizli testler)
1. Bir sayının asal olup olmadığını söyleyen bir fonksiyon tanımla.
2. 2'den başlayarak sayıyı bölen bir sayı olup olmadığını döngüyle kontrol et.
3. Bölen bulursan "asal değil", bulamazsan "asal" sonucunu döndür.
4. `main` içinde sayıyı `scanf` ile oku, fonksiyonu çağır; sonuca göre "Asal" ya da "Asal Degil" yazdır.

**14 · Üs Alma** (Orta) — beklenen: `8` (girdi `2 3`; ayrıca gizli testler)
1. Taban ve üs parametrelerini alan bir fonksiyon tanımla.
2. Sonucu 1'den başlat; döngüde üs kadar kez tabanla çarp.
3. Sonucu döndür; `main` içinde taban ve üssü `scanf` ile okuyup sonucu yazdır.

**15 · Protein Hedefi** (Zor) — beklenen: `140` (girdi `70 2.0`; ayrıca gizli testler)
1. Kilo ve kilo başına gram değerlerini parametre olarak alan bir fonksiyon tanımla.
2. İkisini çarpıp sonucu döndür.
3. `main` içinde kilo ve katsayıyı `scanf` ile oku ve fonksiyonu çağır.
4. Sonucu ondalıksız yazdır — örneğin 70 ve 2.0 için `140`.

## 4. Bölüm: Diziler

**16 · En Büyük Elemanı Bulma** (Kolay) — beklenen: `89` (girdi `12 45 7 89 23`; ayrıca gizli testler)
1. 5 elemanlı bir dizi tanımla ve elemanları döngüde `scanf` ile oku.
2. En büyük değeri tutacak değişkeni dizinin ilk elemanıyla başlat.
3. Diziyi döngüyle gez; daha büyük bir eleman görürsen değişkeni güncelle.
4. Sonucu yazdır.

**17 · Dizide Eleman Arama** (Kolay) — beklenen: `Bulundu: 2` (girdi `10 25 30 45 50 30`; ayrıca gizli testler)
1. 5 elemanlı bir dizi tanımla; elemanları ve aranacak sayıyı `scanf` ile oku.
2. Diziyi döngüyle gez ve her elemanı aranan sayıyla karşılaştır.
3. Bulduğunda indeksi `Bulundu: indeks` biçiminde yazdır ve döngüden çık (`break`).

**18 · Dizi Sıralama** (Orta) — beklenen: `1 2 3 5 8 ` (girdi `5 2 8 1 3`; ayrıca gizli testler)
1. 5 elemanlı bir dizi tanımla ve elemanları `scanf` ile oku.
2. İç içe iki döngü kur (Bubble Sort).
3. Yan yana iki eleman yanlış sıradaysa yerlerini değiştir.
4. Sıralanmış diziyi elemanlar arasında boşlukla yazdır.

**19 · String Ters Çevirme** (Orta) — beklenen: `nraeLdoK` (girdi `KodLearn`; ayrıca gizli testler)
1. Metni bir `char` dizisine `scanf("%s", ...)` ile oku.
2. Metnin uzunluğunu bul (`strlen`).
3. Son karakterden ilk karaktere doğru giden bir döngü kur.
4. Karakterleri bu sırayla yazdır ve sonda satır sonu ekle.

**20 · Satranç Piyon Terfisi** (Zor) — beklenen: `Terfi` (girdi `0 0 0 0 0 0 0 1`; ayrıca gizli testler)
1. 8 elemanlı bir dizi tanımla ve elemanları `scanf` ile oku.
2. 7. indeksteki değeri kontrol et.
3. Piyon oradaysa (değer 1) "Terfi", değilse "Devam" yazdır.

## 5. Bölüm: İşaretçiler

**21 · Pointer Değerini Güncelleme** (Kolay) — beklenen: `100` (girdi `100`; ayrıca gizli testler)
1. Bir `int` değişken tanımla ve 50 değerini ver.
2. Bu değişkenin adresini tutan bir pointer tanımla (`&`).
3. Klavyeden yeni değeri `scanf` ile oku ve pointer üzerinden değişkene yaz (`*ptr`).
4. Değişkenin değerini yazdır.

**22 · Karakter Karakter Yazdırma** (Kolay) — beklenen: `Programlama` (girdi `Programlama`; ayrıca gizli testler)
1. Metni bir `char` dizisine `scanf("%s", ...)` ile oku ve başını gösteren bir `char` pointer tanımla.
2. Pointer'ın gösterdiği karakter `'\0'` olana kadar dönen bir döngü kur.
3. Her adımda karakteri yazdır ve pointer'ı bir ilerlet.
4. Sonda satır sonu yazdır.

**23 · Pointer ile Dizi Toplamı** (Orta) — beklenen: `15` (girdi `1 2 3 4 5`; ayrıca gizli testler)
1. 5 elemanlı bir dizi tanımla, elemanları `scanf` ile oku ve ilk elemanını gösteren bir pointer oluştur.
2. Toplamı 0'dan başlat.
3. Döngüde pointer'ın gösterdiği değeri topla ve pointer'ı ilerlet (`ptr++`).
4. Toplamı yazdır.

**24 · Pointer ile String Uzunluğu** (Orta) — beklenen: `8` (girdi `KodLearn`; ayrıca gizli testler)
1. Metni bir `char` dizisine `scanf("%s", ...)` ile oku ve başını gösteren bir `char` pointer tanımla.
2. Bir sayaç değişkenini 0'dan başlat.
3. `'\0'` karakterine ulaşana kadar pointer'ı ilerlet ve sayacı artır.
4. Sayacı yazdır.

**25 · Pointer ile Yer Değiştirme** (Zor) — beklenen: `20 10` (girdi `10 20`; ayrıca gizli testler)
1. İki `int` pointer parametresi alan bir `swap` fonksiyonu tanımla.
2. Fonksiyonda geçici bir değişken kullanarak iki değerin yerini değiştir.
3. `main` içinde a ve b'yi `scanf` ile oku ve `swap` fonksiyonuna adreslerini (`&a`, `&b`) gönder.
4. a ve b'yi aralarında bir boşlukla yazdır.

## 6. Bölüm: Yapı ve Dosya

**26 · Öğrenci Not Kaydı** (Kolay) — beklenen: `Ad: Ali, Not: 85.50` (girdi `Ali 20 85.5`; ayrıca gizli testler)
1. Ad, yaş ve not alanları olan `Ogrenci` adlı bir `struct` tanımla.
2. Klavyeden ad, yaş ve notu `scanf` ile okuyup struct değişkenine kaydet.
3. Alanlara nokta operatörüyle (`.`) eriş.
4. `Ad: Ali, Not: 85.50` biçiminde yazdır — not için `%.2f` kullan.

**27 · Antrenman Kaydı** (Kolay) — beklenen: `Hareket: Bench Press, Set: 4, Tekrar: 10` (girdi `4 10`; ayrıca gizli testler)
1. Hareket (metin), set ve tekrar alanları olan `Antrenman` adlı bir `struct` tanımla.
2. Bir değişken oluştur; metni `strcpy` ile doldur, set ve tekrarı `scanf` ile oku.
3. `Hareket: Bench Press, Set: 4, Tekrar: 10` biçiminde yazdır.

**28 · İki Nokta Arası Mesafe** (Orta) — beklenen: `5.00` (girdi `0 0 3 4`; ayrıca gizli testler)
1. x ve y alanları olan `Nokta` adlı bir `struct` tanımla.
2. İki noktanın koordinatlarını (`x1 y1 x2 y2`) `scanf` ile okuyup iki nokta oluştur.
3. İki nokta arasındaki mesafeyi `sqrt` ve `pow` ile hesaplayan bir fonksiyon yaz (`math.h`).
4. Sonucu iki ondalık basamakla yazdır (`%.2f`).

**29 · Dosyaya Metin Yazma** (Orta) — beklenen: `Dosya yazildi`
1. "sonuc.txt" dosyasını yazma modunda (`"w"`) aç.
2. Dosyaya `fprintf` ile "Test basarili" yaz.
3. Dosyayı `fclose` ile kapat.
4. Ekrana "Dosya yazildi" yazdır.

**30 · Dosyadan Veri Okuma** (Zor) — beklenen: `KodLearn` (veri.txt: `KodLearn`; ayrıca gizli testler)
1. "veri.txt" dosyasını okuma modunda (`"r"`) aç.
2. Dosya açılamadıysa (`NULL`) bir hata mesajı yazdırıp programı bitir.
3. Dosyadaki kelimeyi `fscanf` ile bir `char` dizisine oku.
4. Dosyayı kapat ve okuduğun kelimeyi yazdır.

---

**Toplam:** 30 problem, 110 adım.
