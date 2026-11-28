# Course content — Türkçe ↔ Deutsch (review)

**Status:** draft by Claude, waiting for Yusuf's review · **Plan:** `docs/i18n-plan.md`, Phase 2 (decision 3)

## How to review

Read the Deutsch column next to the Turkish. Write corrections or notes straight into this file (any format, e.g. **NOTE:** under a row) or tell Claude in chat. The source is `content/de.json`; this file is generated from it by `node content/generate.mjs`, so Claude carries your notes into the JSON and regenerates.

**How the draft was written:**
- Same rules as the Turkish steps: one job per step, says *what* to do and which C feature to use, never gives the solution, plain sentences.
- Output words follow the language (decision 5) and stay ASCII: German writes `Uebung`, not `Übung`, because it is program output.
- Function, struct and file names are translated where they are only suggestions (`factorial`, `Student`, `result.txt`). `veri.txt` stays: the runner creates that file.
- `KodLearn`, `FizzBuzz`, `Bench Press` and C keywords are not translated.
- Starter code: a problem the learner hasn't touched opens with its steps as numbered comments in the learner's language (no solution), so reviewing the steps also reviews the templates.

---

## Chapters

| # | Türkçe | Deutsch |
|---|---|---|
| 1 | 1. Bölüm : C Diline Giriş | Kapitel 1: Einführung in C |
| 2 | 2. Bölüm : Akış Kontrolü | Kapitel 2: Kontrollfluss |
| 3 | 3. Bölüm : Fonksiyonlar | Kapitel 3: Funktionen |
| 4 | 4. Bölüm : Diziler | Kapitel 4: Arrays |
| 5 | 5. Bölüm : İşaretçiler | Kapitel 5: Zeiger |
| 6 | 6. Bölüm : Yapı ve Dosya | Kapitel 6: Strukturen und Dateien |

## Topics

| Id | Türkçe | Deutsch |
|---|---|---|
| ch1-t1 | C Dilini Tanıyalım | C kennenlernen |
| ch1-t2 | C Anahtar Kelimeler ve Tanımlayıcılar | Schlüsselwörter und Bezeichner in C |
| ch1-t3 | Değişkenler ve Sabitler | Variablen und Konstanten |
| ch1-t4 | C Veri Tipleri | Datentypen in C |
| ch1-t5 | C Giriş / Çıkış | Ein- und Ausgabe in C |
| ch1-t6 | C Operatörleri | Operatoren in C |
| ch1-t7 | C Programlamaya Giriş Örnekleri | Einführende Beispiele in C |
| ch2-t1 | C if else | C if else |
| ch2-t2 | C For Döngüsü | Die for-Schleife in C |
| ch2-t3 | C While ve do…While | while und do…while in C |
| ch2-t4 | C break ve continue | break und continue in C |
| ch2-t5 | C switch … case | switch … case in C |
| ch2-t6 | C goto | goto in C |
| ch2-t7 | Karar Verme Yapıları ve Örnekler | Entscheidungen und Beispiele |
| ch3-t1 | C ile Fonksiyonlara Giriş | Einführung in Funktionen in C |
| ch3-t2 | C ile Kullanıcı tanımlı fonksiyonlar | Eigene Funktionen in C |
| ch3-t3 | C Fonksiyon Türleri | Arten von Funktionen in C |
| ch3-t4 | C Özyineleme | Rekursion in C |
| ch3-t5 | C Depolama Sınıfı | Speicherklassen in C |
| ch3-t6 | C Fonksiyon Örnekleri | Beispiele für Funktionen in C |
| ch4-t1 | Diziler | Arrays |
| ch4-t2 | Çok Boyutlu Diziler | Mehrdimensionale Arrays |
| ch4-t3 | Diziler ve Fonksiyonlar | Arrays und Funktionen |
| ch4-t4 | Dizi Örnekleri | Beispiele für Arrays |
| ch5-t1 | C İşaretçiler (Pointers) | Zeiger in C (Pointer) |
| ch5-t2 | C İşaretçiler ve Diziler | Zeiger und Arrays in C |
| ch5-t3 | C İşaretçiler ve Fonksiyonlar | Zeiger und Funktionen in C |
| ch5-t4 | C Bellek Ayırma | Speicherreservierung in C |
| ch5-t5 | C İşaretçi Örnekler | Beispiele für Zeiger in C |
| ch6-t1 | C Yapılar | Strukturen in C |
| ch6-t2 | C Yapılar ve İşaretçiler | Strukturen und Zeiger in C |
| ch6-t3 | C Yapılar ve Fonksiyonlar | Strukturen und Funktionen in C |
| ch6-t4 | C Unions | Unions in C |
| ch6-t5 | C Yapı (Struct) Örnekleri | Beispiele für Strukturen (struct) in C |
| ch6-t6 | C Dosya İşleme | Dateien in C |
| ch6-t7 | C Dosya Örnekleri | Beispiele für Dateien in C |

## Problem topics

| Türkçe | Deutsch |
|---|---|
| Temel Giriş/Çıkış | Ein- und Ausgabe |
| Değişkenler | Variablen |
| Matematiksel İşlem | Rechnen |
| Tip Dönüşümü | Typumwandlung |
| Çıktı Formatlama | Ausgabeformat |
| Döngüler | Schleifen |
| Koşullar | Bedingungen |
| Fonksiyonlar | Funktionen |
| Diziler | Arrays |
| İşaretçiler | Zeiger |
| Yapı ve Dosya | Strukturen und Dateien |

---

## Kapitel 1: Einführung in C

### 1 · Hallo Welt (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Merhaba Dünya | Hallo Welt |
| Summary | printf ile "Merhaba Dunya!" yazdır. | Gib mit printf "Hallo Welt!" aus. |
| Task | printf fonksiyonu ile ekrana "Merhaba Dunya!" yazdır. | Gib mit der Funktion printf "Hallo Welt!" auf dem Bildschirm aus. |
| Expected output | `Merhaba Dunya!` | `Hallo Welt!` |
| Concepts (for Koda) | printf, stdio.h, main fonksiyonu | printf, stdio.h, die main-Funktion |
| Step 1 | `stdio.h` kütüphanesini ekle. | Binde die Bibliothek `stdio.h` ein. |
| Step 2 | `main` fonksiyonunu yaz. | Schreib die Funktion `main`. |
| Step 3 | `printf` ile "Merhaba Dunya!" metnini ve satır sonunu yazdır. | Gib mit `printf` den Text "Hallo Welt!" und einen Zeilenumbruch aus. |
| Step 4 | `main` fonksiyonundan 0 döndür. | Gib aus `main` 0 zurück. |

### 2 · Addition (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Toplama İşlemi | Addition |
| Summary | 5 ve 7'yi topla, sonucu yazdır. | Addiere 5 und 7 und gib das Ergebnis aus. |
| Task | 5 ve 7 sayılarını topla, sonucu ekrana yazdır. | Addiere die Zahlen 5 und 7 und gib das Ergebnis aus. |
| Expected output | `12` | `12` (same) |
| Concepts (for Koda) | değişkenler, aritmetik operatörler, int | Variablen, arithmetische Operatoren, int |
| Step 1 | İki `int` değişken tanımla; değerleri 5 ve 7 olsun. | Lege zwei `int`-Variablen mit den Werten 5 und 7 an. |
| Step 2 | Toplamlarını üçüncü bir değişkende hesapla. | Berechne ihre Summe in einer dritten Variable. |
| Step 3 | Sonucu `%d` ile yazdır. | Gib das Ergebnis mit `%d` aus. |

### 3 · Kreisfläche (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Dairenin Alanı | Kreisfläche |
| Summary | Yarıçapı 5 olan dairenin alanını hesapla (pi=3.14). | Berechne die Fläche eines Kreises mit Radius 5 (pi=3.14). |
| Task | Yarıçapı 5 olan dairenin alanını hesapla (pi=3.14), ondalıklı yazdır. | Berechne die Fläche eines Kreises mit Radius 5 (pi=3.14) und gib sie mit Nachkommastellen aus. |
| Expected output | `78.50` | `78.50` (same) |
| Concepts (for Koda) | float, sabitler (#define veya const), matematiksel işlemler | float, Konstanten (#define oder const), Rechnen |
| Step 1 | pi değerini (3.14) bir sabit ya da `float` değişken olarak tanımla. | Lege pi (3.14) als Konstante oder als `float`-Variable an. |
| Step 2 | Yarıçap için 5 değerinde bir `float` değişken tanımla. | Lege für den Radius eine `float`-Variable mit dem Wert 5 an. |
| Step 3 | Dairenin alan formülünü hatırla ve alanı hesapla. | Erinnere dich an die Formel für die Kreisfläche und berechne die Fläche. |
| Step 4 | Sonucu iki ondalık basamakla yazdır (`%.2f`). | Gib das Ergebnis mit zwei Nachkommastellen aus (`%.2f`). |

### 4 · Celsius in Fahrenheit (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Celsius'tan Fahrenheit'a | Celsius in Fahrenheit |
| Summary | 20°C'yi Fahrenheit'a çevir. | Rechne 20 °C in Fahrenheit um. |
| Task | 20°C'yi Fahrenheit'a çevir (F = C * 1.8 + 32), tam sayı olarak yazdır. | Rechne 20 °C in Fahrenheit um (F = C * 1.8 + 32) und gib das Ergebnis als ganze Zahl aus. |
| Expected output | `68` | `68` (same) |
| Concepts (for Koda) | tip dönüşümü, temel matematik, printf format | Typumwandlung, einfache Mathematik, printf-Formate |
| Step 1 | Celsius değerini (20) bir değişkende tut. | Speichere den Celsius-Wert (20) in einer Variable. |
| Step 2 | Fahrenheit'ı problemdeki formülle hesapla (F = C × 1.8 + 32). | Berechne Fahrenheit mit der Formel aus der Aufgabe (F = C × 1.8 + 32). |
| Step 3 | Sonucu tam sayıya çevir (tip dönüşümü). | Wandle das Ergebnis in eine ganze Zahl um (Typumwandlung). |
| Step 4 | `%d` ile yazdır. | Gib es mit `%d` aus. |

### 5 · Umfang eines Rechtecks (Zor)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Dikdörtgen Çevresi | Umfang eines Rechtecks |
| Summary | Kenarları 4 ve 7 olan dikdörtgenin çevresini yazdır. | Gib den Umfang eines Rechtecks mit den Seiten 4 und 7 aus. |
| Task | Kısa kenarı 4, uzun kenarı 7 olan dikdörtgenin çevresini "Cevre: 22" şeklinde yazdır. | Gib den Umfang eines Rechtecks mit der kurzen Seite 4 und der langen Seite 7 in der Form "Umfang: 22" aus. |
| Expected output | `Cevre: 22` | `Umfang: 22` |
| Concepts (for Koda) | değişkenler, temel matematik, çıktı formatlama | Variablen, einfache Mathematik, Ausgabeformat |
| Step 1 | Kısa ve uzun kenar için iki değişken tanımla (4 ve 7). | Lege zwei Variablen für die kurze und die lange Seite an (4 und 7). |
| Step 2 | Dikdörtgenin çevre formülünü hatırla ve çevreyi hesapla. | Erinnere dich an die Formel für den Umfang eines Rechtecks und berechne ihn. |
| Step 3 | Çıktıyı tam olarak `Cevre: 22` biçiminde yazdır — iki noktadan sonra bir boşluk var. | Gib die Ausgabe genau als `Umfang: 22` aus — nach dem Doppelpunkt steht ein Leerzeichen. |

## Kapitel 2: Kontrollfluss

### 6 · Von 1 bis 10 zählen (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | 1'den 10'a Sayma | Von 1 bis 10 zählen |
| Summary | 1'den 10'a kadar boşluklu yazdır. | Gib 1 bis 10 mit Leerzeichen aus. |
| Task | 1'den 10'a kadar sayıları aralarında boşluk bırakarak yazdır. | Gib die Zahlen von 1 bis 10 mit einem Leerzeichen dazwischen aus. |
| Expected output | `1 2 3 4 5 6 7 8 9 10 ` | `1 2 3 4 5 6 7 8 9 10 ` (same) |
| Concepts (for Koda) | for döngüsü, sayaç değişkenleri | for-Schleife, Zählvariablen |
| Step 1 | 1'den başlayıp 10'da biten bir `for` döngüsü kur. | Schreib eine `for`-Schleife, die bei 1 beginnt und bei 10 endet. |
| Step 2 | Döngüde her sayıyı ve ardından bir boşluk yazdır. | Gib in der Schleife jede Zahl und danach ein Leerzeichen aus. |
| Step 3 | Döngü bittikten sonra satır sonu yazdır. | Gib nach der Schleife einen Zeilenumbruch aus. |

### 7 · Gerade oder ungerade? (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Tek mi Çift mi? | Gerade oder ungerade? |
| Summary | 14 sayısı tek mi çift mi? | Ist die Zahl 14 gerade oder ungerade? |
| Task | 14 sayısının tek mi çift mi olduğunu kontrol et; "Tek" veya "Cift" yazdır. | Prüfe, ob die Zahl 14 gerade oder ungerade ist; gib "Ungerade" oder "Gerade" aus. |
| Expected output | `Cift` | `Gerade` |
| Concepts (for Koda) | if-else, mod alma operatörü (%) | if-else, der Modulo-Operator (%) |
| Step 1 | Sayıyı (14) bir değişkende tut. | Speichere die Zahl (14) in einer Variable. |
| Step 2 | `%` operatörüyle sayının 2'ye bölümünden kalanı bul. | Bestimme mit dem Operator `%` den Rest bei der Division durch 2. |
| Step 3 | `if-else` ile kalan 0 ise "Cift", değilse "Tek" yazdır. | Gib mit `if-else` "Gerade" aus, wenn der Rest 0 ist, sonst "Ungerade". |

### 8 · Einmaleins (5er-Reihe) (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Çarpım Tablosu (5ler) | Einmaleins (5er-Reihe) |
| Summary | 5'in çarpım tablosunu yazdır. | Gib die 5er-Reihe aus. |
| Task | 5'in çarpım tablosunu 1'den 10'a kadar "5 x 1 = 5" formatında yazdır. | Gib die 5er-Reihe von 1 bis 10 in der Form "5 x 1 = 5" aus. |
| Expected output | `5 x 1 = 5↵5 x 2 = 10↵5 x 3 = 15↵5 x 4 = 20↵5 x 5 = 25↵5 x 6 = 30↵5 x 7 = 35↵5 x 8 = 40↵5 x 9 = 45↵5 x 10 = 50` | `5 x 1 = 5↵5 x 2 = 10↵5 x 3 = 15↵5 x 4 = 20↵5 x 5 = 25↵5 x 6 = 30↵5 x 7 = 35↵5 x 8 = 40↵5 x 9 = 45↵5 x 10 = 50` (same) |
| Concepts (for Koda) | for döngüsü, formatlı string (%d) | for-Schleife, formatierte Strings (%d) |
| Step 1 | 1'den 10'a giden bir `for` döngüsü kur. | Schreib eine `for`-Schleife von 1 bis 10. |
| Step 2 | Her adımda 5 ile döngü değişkenini çarp. | Multipliziere in jedem Schritt 5 mit der Schleifenvariable. |
| Step 3 | Her satırı `5 x i = sonuç` biçiminde yazdır ve satır sonu ekle — `x` işaretinin iki yanında birer boşluk var. | Gib jede Zeile als `5 x i = Ergebnis` mit Zeilenumbruch aus — links und rechts vom `x` steht je ein Leerzeichen. |

### 9 · Bestanden? (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Geçme Notu | Bestanden? |
| Summary | Vize 45, final 70 → geçti mi? | Zwischenprüfung 45, Abschlussprüfung 70 → bestanden? |
| Task | Vize 45 (%40), final 70 (%60); ortalama ≥60 → "Gecti", değilse "Kaldi". | Zwischenprüfung 45 (40 %), Abschlussprüfung 70 (60 %); Durchschnitt ≥ 60 → "Bestanden", sonst "Durchgefallen". |
| Expected output | `Gecti` | `Bestanden` |
| Concepts (for Koda) | if-else, ağırlıklı ortalama, koşullu ifadeler | if-else, gewichteter Durchschnitt, bedingte Ausdrücke |
| Step 1 | Vize (45) ve final (70) notlarını değişkenlerde tut. | Speichere die Noten der Zwischenprüfung (45) und der Abschlussprüfung (70) in Variablen. |
| Step 2 | Ortalamayı hesapla: vizenin %40'ı ile finalin %60'ının toplamı. | Berechne den Durchschnitt: 40 % der Zwischenprüfung plus 60 % der Abschlussprüfung. |
| Step 3 | Ortalama 60 ya da üstüyse "Gecti", değilse "Kaldi" yazdır. | Gib "Bestanden" aus, wenn der Durchschnitt 60 oder mehr ist, sonst "Durchgefallen". |

### 10 · FizzBuzz (Zor)

| | Türkçe | Deutsch |
|---|---|---|
| Title | FizzBuzz | FizzBuzz |
| Summary | 1-15 arası FizzBuzz. | FizzBuzz von 1 bis 15. |
| Task | 1'den 15'e: 3'ün katı→Fizz, 5'in katı→Buzz, ikisinin katı→FizzBuzz, diğerleri→sayı. Boşluklu yaz. | Von 1 bis 15: Vielfache von 3 → Fizz, Vielfache von 5 → Buzz, Vielfache von beiden → FizzBuzz, alle anderen → die Zahl. Trenne sie mit Leerzeichen. |
| Expected output | `1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz ` | `1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz ` (same) |
| Concepts (for Koda) | if-else if-else, mantıksal operatörler (&&), döngüler | if-else if-else, logische Operatoren (&&), Schleifen |
| Step 1 | 1'den 15'e giden bir `for` döngüsü kur. | Schreib eine `for`-Schleife von 1 bis 15. |
| Step 2 | Sayının hem 3'e hem 5'e bölünüp bölünmediğini kontrol et ("FizzBuzz"). | Prüfe, ob die Zahl durch 3 und durch 5 teilbar ist ("FizzBuzz"). |
| Step 3 | Sonra yalnız 3'e ("Fizz") ve yalnız 5'e ("Buzz") bölünmeyi kontrol et. | Prüfe danach, ob sie nur durch 3 ("Fizz") oder nur durch 5 ("Buzz") teilbar ist. |
| Step 4 | Hiçbiri değilse sayının kendisini yazdır. | Trifft nichts davon zu, gib die Zahl selbst aus. |
| Step 5 | Her çıktıdan sonra bir boşluk bırak. | Lass nach jeder Ausgabe ein Leerzeichen. |

## Kapitel 3: Funktionen

### 11 · Fakultät berechnen (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Faktöriyel Hesaplama | Fakultät berechnen |
| Summary | faktoriyel(5) fonksiyonu yaz. | Schreib eine Funktion fakultaet(5). |
| Task | "faktoriyel" fonksiyonu yaz, 5 ile çağır, sonucu yazdır. | Schreib eine Funktion "fakultaet", ruf sie mit 5 auf und gib das Ergebnis aus. |
| Expected output | `120` | `120` (same) |
| Concepts (for Koda) | fonksiyon tanımlama, parametreler, return ifadesi | Funktionen definieren, Parameter, die return-Anweisung |
| Step 1 | `int` alan ve `int` döndüren `faktoriyel` adlı bir fonksiyon tanımla. | Definiere eine Funktion `fakultaet`, die einen `int` bekommt und einen `int` zurückgibt. |
| Step 2 | Fonksiyonun içinde 1'den n'ye kadar çarpan bir döngü kur (ya da özyineleme kullan). | Schreib in der Funktion eine Schleife, die von 1 bis n multipliziert (oder nutze Rekursion). |
| Step 3 | Sonucu `return` ile döndür. | Gib das Ergebnis mit `return` zurück. |
| Step 4 | `main` içinde `faktoriyel(5)` sonucunu yazdır. | Gib in `main` das Ergebnis von `fakultaet(5)` aus. |

### 12 · Maximum finden (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Maksimum Bulma | Maximum finden |
| Summary | maxBul(15, 25) fonksiyonu yaz. | Schreib eine Funktion findeMax(15, 25). |
| Task | "maxBul" fonksiyonu yaz; 15 ve 25 gönder, büyüğünü yazdır. | Schreib eine Funktion "findeMax"; übergib ihr 15 und 25 und gib die größere Zahl aus. |
| Expected output | `25` | `25` (same) |
| Concepts (for Koda) | fonksiyonlar, if-else, return mekanizması | Funktionen, if-else, wie return funktioniert |
| Step 1 | İki `int` parametre alan `maxBul` adlı bir fonksiyon tanımla. | Definiere eine Funktion `findeMax` mit zwei `int`-Parametern. |
| Step 2 | `if-else` ile büyük olanı `return` et. | Gib mit `if-else` die größere Zahl per `return` zurück. |
| Step 3 | `main` içinde `maxBul(15, 25)` sonucunu yazdır. | Gib in `main` das Ergebnis von `findeMax(15, 25)` aus. |

### 13 · Primzahltest (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Asal Sayı Kontrolü | Primzahltest |
| Summary | 17 asal mı? | Ist 17 eine Primzahl? |
| Task | 17 için asal kontrolü yapan fonksiyon yaz; "Asal" veya "Asal Degil" yazdır. | Schreib eine Funktion, die prüft, ob 17 eine Primzahl ist; gib "Primzahl" oder "Keine Primzahl" aus. |
| Expected output | `Asal` | `Primzahl` |
| Concepts (for Koda) | yardımcı fonksiyonlar, döngü ile bölünebilme kontrolü, boolean mantığı | Hilfsfunktionen, Teilbarkeit mit einer Schleife prüfen, boolesche Logik |
| Step 1 | Bir sayının asal olup olmadığını söyleyen bir fonksiyon tanımla. | Definiere eine Funktion, die sagt, ob eine Zahl eine Primzahl ist. |
| Step 2 | 2'den başlayarak sayıyı bölen bir sayı olup olmadığını döngüyle kontrol et. | Prüfe ab 2 mit einer Schleife, ob eine Zahl sie ohne Rest teilt. |
| Step 3 | Bölen bulursan "asal değil", bulamazsan "asal" sonucunu döndür. | Findest du einen Teiler, gib "keine Primzahl" zurück, sonst "Primzahl". |
| Step 4 | `main` içinde 17 için çağır; sonuca göre "Asal" ya da "Asal Degil" yazdır. | Ruf sie in `main` für 17 auf und gib je nach Ergebnis "Primzahl" oder "Keine Primzahl" aus. |

### 14 · Potenzieren (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Üs Alma | Potenzieren |
| Summary | 2 üzeri 3'ü hesapla. | Berechne 2 hoch 3. |
| Task | Taban=2, üs=3 için sonucu döndüren fonksiyon yaz. | Schreib eine Funktion, die das Ergebnis für Basis=2 und Exponent=3 zurückgibt. |
| Expected output | `8` | `8` (same) |
| Concepts (for Koda) | fonksiyon argümanları, döngü ile hesaplama | Funktionsargumente, mit einer Schleife rechnen |
| Step 1 | Taban ve üs parametrelerini alan bir fonksiyon tanımla. | Definiere eine Funktion mit den Parametern Basis und Exponent. |
| Step 2 | Sonucu 1'den başlat; döngüde üs kadar kez tabanla çarp. | Beginne das Ergebnis bei 1; multipliziere es in einer Schleife so oft mit der Basis, wie der Exponent angibt. |
| Step 3 | Sonucu döndür; `main` içinde taban 2, üs 3 için yazdır. | Gib das Ergebnis zurück; gib es in `main` für Basis 2 und Exponent 3 aus. |

### 15 · Proteinziel (Zor)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Protein Hedefi | Proteinziel |
| Summary | 70 kg için günlük protein hesapla. | Berechne den täglichen Proteinbedarf für 70 kg. |
| Task | 70 kg × 2.0 g/kg → günlük protein ihtiyacını hesapla ve yazdır. | 70 kg × 2,0 g/kg → berechne den täglichen Proteinbedarf und gib ihn aus. |
| Expected output | `140` | `140` (same) |
| Concepts (for Koda) | fonksiyon parametreleri, float, return | Funktionsparameter, float, return |
| Step 1 | Kilo ve kilo başına gram değerlerini parametre olarak alan bir fonksiyon tanımla. | Definiere eine Funktion, die das Körpergewicht und die Gramm pro Kilo als Parameter bekommt. |
| Step 2 | İkisini çarpıp sonucu döndür. | Multipliziere beide und gib das Ergebnis zurück. |
| Step 3 | `main` içinde 70 ve 2.0 ile çağır. | Ruf sie in `main` mit 70 und 2.0 auf. |
| Step 4 | Sonucu ondalıksız yazdır — beklenen çıktı `140`. | Gib das Ergebnis ohne Nachkommastellen aus — die erwartete Ausgabe ist `140`. |

## Kapitel 4: Arrays

### 16 · Größtes Element finden (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | En Büyük Elemanı Bulma | Größtes Element finden |
| Summary | {12,45,7,89,23} içinde en büyüğü bul. | Finde das größte Element in {12,45,7,89,23}. |
| Task | {12,45,7,89,23} dizisindeki en büyük sayıyı bul ve yazdır. | Finde die größte Zahl im Array {12,45,7,89,23} und gib sie aus. |
| Expected output | `89` | `89` (same) |
| Concepts (for Koda) | dizilerde gezinme, maksimum değer bulma algoritması | Arrays durchlaufen, der Algorithmus für das Maximum |
| Step 1 | Diziyi `{12, 45, 7, 89, 23}` değerleriyle tanımla. | Lege das Array mit den Werten `{12, 45, 7, 89, 23}` an. |
| Step 2 | En büyük değeri tutacak değişkeni dizinin ilk elemanıyla başlat. | Beginne die Variable für den größten Wert mit dem ersten Element des Arrays. |
| Step 3 | Diziyi döngüyle gez; daha büyük bir eleman görürsen değişkeni güncelle. | Durchlaufe das Array mit einer Schleife; findest du ein größeres Element, aktualisiere die Variable. |
| Step 4 | Sonucu yazdır. | Gib das Ergebnis aus. |

### 17 · Element im Array suchen (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Dizide Eleman Arama | Element im Array suchen |
| Summary | {10,25,30,45,50} içinde 30'u ara. | Suche 30 in {10,25,30,45,50}. |
| Task | {10,25,30,45,50} dizisinde 30'un indeksini bul; "Bulundu: 2" yazdır. | Finde den Index von 30 im Array {10,25,30,45,50}; gib "Gefunden: 2" aus. |
| Expected output | `Bulundu: 2` | `Gefunden: 2` |
| Concepts (for Koda) | diziler, lineer arama (linear search), break deyimi | Arrays, lineare Suche, die break-Anweisung |
| Step 1 | Diziyi `{10, 25, 30, 45, 50}` değerleriyle tanımla. | Lege das Array mit den Werten `{10, 25, 30, 45, 50}` an. |
| Step 2 | Diziyi döngüyle gez ve her elemanı 30 ile karşılaştır. | Durchlaufe das Array mit einer Schleife und vergleiche jedes Element mit 30. |
| Step 3 | Bulduğunda indeksi `Bulundu: indeks` biçiminde yazdır ve döngüden çık (`break`). | Hast du es gefunden, gib den Index als `Gefunden: Index` aus und verlasse die Schleife (`break`). |

### 18 · Array sortieren (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Dizi Sıralama | Array sortieren |
| Summary | {5,2,8,1,3} dizisini sırala. | Sortiere das Array {5,2,8,1,3}. |
| Task | {5,2,8,1,3} dizisini küçükten büyüğe sırala, boşluk bırakarak yazdır. | Sortiere das Array {5,2,8,1,3} aufsteigend und gib es mit Leerzeichen aus. |
| Expected output | `1 2 3 5 8 ` | `1 2 3 5 8 ` (same) |
| Concepts (for Koda) | diziler, iç içe döngüler, Bubble Sort mantığı | Arrays, verschachtelte Schleifen, die Idee von Bubble Sort |
| Step 1 | Diziyi `{5, 2, 8, 1, 3}` değerleriyle tanımla. | Lege das Array mit den Werten `{5, 2, 8, 1, 3}` an. |
| Step 2 | İç içe iki döngü kur (Bubble Sort). | Schreib zwei verschachtelte Schleifen (Bubble Sort). |
| Step 3 | Yan yana iki eleman yanlış sıradaysa yerlerini değiştir. | Stehen zwei benachbarte Elemente in der falschen Reihenfolge, vertausche sie. |
| Step 4 | Sıralanmış diziyi elemanlar arasında boşlukla yazdır. | Gib das sortierte Array mit Leerzeichen zwischen den Elementen aus. |

### 19 · String umdrehen (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | String Ters Çevirme | String umdrehen |
| Summary | "KodLearn" stringini tersine çevir. | Dreh den String "KodLearn" um. |
| Task | "KodLearn" stringini tersine çevir ve yazdır. | Dreh den String "KodLearn" um und gib ihn aus. |
| Expected output | `nraeLdoK` | `nraeLdoK` (same) |
| Concepts (for Koda) | char array, string.h, indeks manipülasyonu | char-Arrays, string.h, mit Indizes arbeiten |
| Step 1 | "KodLearn" metnini bir `char` dizisinde tut. | Speichere den Text "KodLearn" in einem `char`-Array. |
| Step 2 | Metnin uzunluğunu bul (`strlen`). | Bestimme die Länge des Textes (`strlen`). |
| Step 3 | Son karakterden ilk karaktere doğru giden bir döngü kur. | Schreib eine Schleife, die vom letzten bis zum ersten Zeichen läuft. |
| Step 4 | Karakterleri bu sırayla yazdır ve sonda satır sonu ekle. | Gib die Zeichen in dieser Reihenfolge aus und am Ende einen Zeilenumbruch. |

### 20 · Bauernumwandlung im Schach (Zor)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Satranç Piyon Terfisi | Bauernumwandlung im Schach |
| Summary | Piyon indeks 7'de mi? Terfi! | Steht der Bauer auf Index 7? Umwandlung! |
| Task | {0,0,0,0,0,0,0,1} dizisinde piyon indeks 7'deyse "Terfi", değilse "Devam" yazdır. | Gib im Array {0,0,0,0,0,0,0,1} "Umwandlung" aus, wenn der Bauer auf Index 7 steht, sonst "Weiter". |
| Expected output | `Terfi` | `Umwandlung` |
| Concepts (for Koda) | diziler, indeks kontrolü, koşullu ifadeler | Arrays, einen Index prüfen, bedingte Ausdrücke |
| Step 1 | Diziyi `{0, 0, 0, 0, 0, 0, 0, 1}` değerleriyle tanımla. | Lege das Array mit den Werten `{0, 0, 0, 0, 0, 0, 0, 1}` an. |
| Step 2 | 7. indeksteki değeri kontrol et. | Prüfe den Wert an Index 7. |
| Step 3 | Piyon oradaysa (değer 1) "Terfi", değilse "Devam" yazdır. | Steht der Bauer dort (Wert 1), gib "Umwandlung" aus, sonst "Weiter". |

## Kapitel 5: Zeiger

### 21 · Wert über einen Zeiger ändern (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Pointer Değerini Güncelleme | Wert über einen Zeiger ändern |
| Summary | Pointer ile değişkeni 100 yap. | Setze die Variable über einen Zeiger auf 100. |
| Task | int değişkene 50 ata, pointer aracılığıyla 100 yap ve yazdır. | Weise einer int-Variable 50 zu, ändere sie über einen Zeiger auf 100 und gib sie aus. |
| Expected output | `100` | `100` (same) |
| Concepts (for Koda) | pointer ile atama (*ptr = x), bellek manipülasyonu | Zuweisung über einen Zeiger (*ptr = x), mit Speicher arbeiten |
| Step 1 | Bir `int` değişken tanımla ve 50 değerini ver. | Lege eine `int`-Variable an und gib ihr den Wert 50. |
| Step 2 | Bu değişkenin adresini tutan bir pointer tanımla (`&`). | Lege einen Zeiger an, der die Adresse dieser Variable enthält (`&`). |
| Step 3 | Pointer üzerinden değeri 100 yap (`*ptr`). | Setze den Wert über den Zeiger auf 100 (`*ptr`). |
| Step 4 | Değişkenin değerini yazdır. | Gib den Wert der Variable aus. |

### 22 · Zeichen für Zeichen ausgeben (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Karakter Karakter Yazdırma | Zeichen für Zeichen ausgeben |
| Summary | "C Programlama"yı char pointer ile yazdır. | Gib "C Programmierung" mit einem char-Zeiger aus. |
| Task | "C Programlama" stringini char pointer + döngü ile \0'a kadar yazdır. | Gib den String "C Programmierung" mit einem char-Zeiger und einer Schleife bis \0 aus. |
| Expected output | `C Programlama` | `C Programmierung` |
| Concepts (for Koda) | char pointer, null terminator (\0) | char-Zeiger, der Nullterminator (\0) |
| Step 1 | "C Programlama" metnini gösteren bir `char` pointer tanımla. | Lege einen `char`-Zeiger an, der auf den Text "C Programmierung" zeigt. |
| Step 2 | Pointer'ın gösterdiği karakter `'\0'` olana kadar dönen bir döngü kur. | Schreib eine Schleife, die läuft, bis das Zeichen unter dem Zeiger `'\0'` ist. |
| Step 3 | Her adımda karakteri yazdır ve pointer'ı bir ilerlet. | Gib in jedem Schritt das Zeichen aus und setze den Zeiger eins weiter. |
| Step 4 | Sonda satır sonu yazdır. | Gib am Ende einen Zeilenumbruch aus. |

### 23 · Array-Summe mit einem Zeiger (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Pointer ile Dizi Toplamı | Array-Summe mit einem Zeiger |
| Summary | {1,2,3,4,5} toplamını pointer ile hesapla. | Summiere {1,2,3,4,5} mit einem Zeiger. |
| Task | {1,2,3,4,5} toplamını sadece pointer aritmetiğiyle (ptr++) hesapla. | Berechne die Summe von {1,2,3,4,5} nur mit Zeigerarithmetik (ptr++). |
| Expected output | `15` | `15` (same) |
| Concepts (for Koda) | pointer aritmetiği, diziler ve pointer ilişkisi | Zeigerarithmetik, wie Arrays und Zeiger zusammenhängen |
| Step 1 | Diziyi `{1, 2, 3, 4, 5}` ile tanımla ve ilk elemanını gösteren bir pointer oluştur. | Lege das Array mit `{1, 2, 3, 4, 5}` an und einen Zeiger auf sein erstes Element. |
| Step 2 | Toplamı 0'dan başlat. | Beginne die Summe bei 0. |
| Step 3 | Döngüde pointer'ın gösterdiği değeri topla ve pointer'ı ilerlet (`ptr++`). | Addiere in einer Schleife den Wert unter dem Zeiger und setze den Zeiger weiter (`ptr++`). |
| Step 4 | Toplamı yazdır. | Gib die Summe aus. |

### 24 · String-Länge mit einem Zeiger (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Pointer ile String Uzunluğu | String-Länge mit einem Zeiger |
| Summary | "KodLearn" uzunluğunu pointer ile bul. | Bestimme die Länge von "KodLearn" mit einem Zeiger. |
| Task | "KodLearn" uzunluğunu strlen kullanmadan pointer ile hesapla. | Berechne die Länge von "KodLearn" mit einem Zeiger, ohne strlen zu benutzen. |
| Expected output | `8` | `8` (same) |
| Concepts (for Koda) | pointer aritmetiği, string döngüleri | Zeigerarithmetik, Schleifen über Strings |
| Step 1 | "KodLearn" metnini gösteren bir `char` pointer tanımla. | Lege einen `char`-Zeiger an, der auf den Text "KodLearn" zeigt. |
| Step 2 | Bir sayaç değişkenini 0'dan başlat. | Beginne eine Zählvariable bei 0. |
| Step 3 | `'\0'` karakterine ulaşana kadar pointer'ı ilerlet ve sayacı artır. | Setze den Zeiger weiter und erhöhe den Zähler, bis du das Zeichen `'\0'` erreichst. |
| Step 4 | Sayacı yazdır. | Gib den Zähler aus. |

### 25 · Vertauschen mit Zeigern (Zor)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Pointer ile Yer Değiştirme | Vertauschen mit Zeigern |
| Summary | a=10, b=20'yi pointer ile swap et. | Vertausche a=10 und b=20 mit Zeigern. |
| Task | a=10, b=20 değişkenlerini pointer kullanan swap fonksiyonuyla değiştir; önce a sonra boşluk b yazdır. | Vertausche die Variablen a=10 und b=20 mit einer swap-Funktion, die Zeiger benutzt; gib a, ein Leerzeichen und dann b aus. |
| Expected output | `20 10` | `20 10` (same) |
| Concepts (for Koda) | pointer (*), adres operatörü (&), pass by reference | Zeiger (*), der Adressoperator (&), Übergabe per Referenz |
| Step 1 | İki `int` pointer parametresi alan bir `swap` fonksiyonu tanımla. | Definiere eine Funktion `swap` mit zwei `int`-Zeigern als Parametern. |
| Step 2 | Fonksiyonda geçici bir değişken kullanarak iki değerin yerini değiştir. | Vertausche in der Funktion die beiden Werte mit einer Hilfsvariable. |
| Step 3 | `main` içinde a = 10, b = 20 tanımla ve `swap` fonksiyonuna adreslerini (`&a`, `&b`) gönder. | Lege in `main` a = 10 und b = 20 an und übergib `swap` ihre Adressen (`&a`, `&b`). |
| Step 4 | a ve b'yi aralarında bir boşlukla yazdır. | Gib a und b mit einem Leerzeichen dazwischen aus. |

## Kapitel 6: Strukturen und Dateien

### 26 · Notenliste (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Öğrenci Not Kaydı | Notenliste |
| Summary | Ogrenci struct: Ali, 20, 85.5 yazdır. | Gib eine Struktur Schueler aus: "Name: Ali, Note: 85.50". |
| Task | "Ogrenci" struct: ad, yaş, not. Ali/20/85.5 ile "Ad: Ali, Not: 85.50" yazdır. | Eine Struktur "Schueler": Name, Alter, Note. Gib mit Ali/20/85.5 "Name: Ali, Note: 85.50" aus. |
| Expected output | `Ad: Ali, Not: 85.50` | `Name: Ali, Note: 85.50` |
| Concepts (for Koda) | struct, typedef, nokta operatörü (.) | struct, typedef, der Punktoperator (.) |
| Step 1 | Ad, yaş ve not alanları olan `Ogrenci` adlı bir `struct` tanımla. | Definiere eine `struct` namens `Schueler` mit den Feldern Name, Alter und Note. |
| Step 2 | Ali, 20 ve 85.5 değerleriyle bir değişken oluştur. | Lege eine Variable mit den Werten Ali, 20 und 85.5 an. |
| Step 3 | Alanlara nokta operatörüyle (`.`) eriş. | Greif mit dem Punktoperator (`.`) auf die Felder zu. |
| Step 4 | `Ad: Ali, Not: 85.50` biçiminde yazdır — not için `%.2f` kullan. | Gib sie als `Name: Ali, Note: 85.50` aus — nutze `%.2f` für die Note. |

### 27 · Trainingsprotokoll (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Antrenman Kaydı | Trainingsprotokoll |
| Summary | Antrenman struct: Bench Press, 4, 10 yazdır. | Gib eine Struktur Training aus: Uebung, Saetze, Wiederholungen. |
| Task | "Antrenman" struct: hareket, set, tekrar. "Bench Press"/4/10 ile "Hareket: Bench Press, Set: 4, Tekrar: 10" yazdır. | Eine Struktur "Training": Uebung, Saetze, Wiederholungen. Gib mit "Bench Press"/4/10 "Uebung: Bench Press, Saetze: 4, Wiederholungen: 10" aus. |
| Expected output | `Hareket: Bench Press, Set: 4, Tekrar: 10` | `Uebung: Bench Press, Saetze: 4, Wiederholungen: 10` |
| Concepts (for Koda) | struct, strcpy | struct, strcpy |
| Step 1 | Hareket (metin), set ve tekrar alanları olan `Antrenman` adlı bir `struct` tanımla. | Definiere eine `struct` namens `Training` mit den Feldern Uebung (Text), Saetze und Wiederholungen. |
| Step 2 | Bir değişken oluştur; metni `strcpy` ile, sayıları atamayla doldur. | Lege eine Variable an; fülle den Text mit `strcpy` und die Zahlen per Zuweisung. |
| Step 3 | `Hareket: Bench Press, Set: 4, Tekrar: 10` biçiminde yazdır. | Gib sie als `Uebung: Bench Press, Saetze: 4, Wiederholungen: 10` aus. |

### 28 · Abstand zweier Punkte (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | İki Nokta Arası Mesafe | Abstand zweier Punkte |
| Summary | (0,0) ile (3,4) arası mesafeyi hesapla. | Abstand zwischen (0,0) und (3,4) mit einer Struktur Punkt. |
| Task | "Nokta" struct ile (0,0)-(3,4) mesafesini hesapla; "5.00" yazdır. | Berechne mit einer Struktur "Punkt" den Abstand zwischen (0,0) und (3,4); gib "5.00" aus. |
| Expected output | `5.00` | `5.00` (same) |
| Concepts (for Koda) | math.h (sqrt, pow), struct, fonksiyon argümanı | math.h (sqrt, pow), struct, Funktionsargumente |
| Step 1 | x ve y alanları olan `Nokta` adlı bir `struct` tanımla. | Definiere eine `struct` namens `Punkt` mit den Feldern x und y. |
| Step 2 | (0, 0) ve (3, 4) için iki nokta oluştur. | Lege zwei Punkte für (0, 0) und (3, 4) an. |
| Step 3 | İki nokta arasındaki mesafeyi `sqrt` ve `pow` ile hesaplayan bir fonksiyon yaz (`math.h`). | Schreib eine Funktion, die den Abstand zweier Punkte mit `sqrt` und `pow` berechnet (`math.h`). |
| Step 4 | Sonucu iki ondalık basamakla yazdır (`%.2f`). | Gib das Ergebnis mit zwei Nachkommastellen aus (`%.2f`). |

### 29 · Text in eine Datei schreiben (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Dosyaya Metin Yazma | Text in eine Datei schreiben |
| Summary | "sonuc.txt"e yaz, "Dosya yazildi" yazdır. | Schreib in "ergebnis.txt", gib "Datei geschrieben" aus. |
| Task | "sonuc.txt" aç, "Test basarili" yaz, kapat. Ekrana "Dosya yazildi" yazdır. | Öffne "ergebnis.txt", schreib "Test erfolgreich" hinein und schließe die Datei. Gib "Datei geschrieben" auf dem Bildschirm aus. |
| Expected output | `Dosya yazildi` | `Datei geschrieben` |
| Concepts (for Koda) | fopen, fprintf, fclose, w modu | fopen, fprintf, fclose, der Modus w |
| Step 1 | "sonuc.txt" dosyasını yazma modunda (`"w"`) aç. | Öffne die Datei "ergebnis.txt" im Schreibmodus (`"w"`). |
| Step 2 | Dosyaya `fprintf` ile "Test basarili" yaz. | Schreib mit `fprintf` "Test erfolgreich" in die Datei. |
| Step 3 | Dosyayı `fclose` ile kapat. | Schließe die Datei mit `fclose`. |
| Step 4 | Ekrana "Dosya yazildi" yazdır. | Gib "Datei geschrieben" auf dem Bildschirm aus. |

### 30 · Daten aus einer Datei lesen (Zor)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Dosyadan Veri Okuma | Daten aus einer Datei lesen |
| Summary | "veri.txt" dosyasından oku ve yazdır. | Lies aus "veri.txt" und gib es aus. |
| Task | "veri.txt" dosyasını oku (içinde "KodLearn" var), ekrana yazdır. | Lies die Datei "veri.txt" (sie enthält "KodLearn") und gib den Inhalt auf dem Bildschirm aus. |
| Expected output | `KodLearn` | `KodLearn` (same) |
| Concepts (for Koda) | fopen, fscanf, fclose, r modu | fopen, fscanf, fclose, der Modus r |
| Step 1 | "veri.txt" dosyasını okuma modunda (`"r"`) aç. | Öffne die Datei "veri.txt" im Lesemodus (`"r"`). |
| Step 2 | Dosya açılamadıysa (`NULL`) bir hata mesajı yazdırıp programı bitir. | Konnte die Datei nicht geöffnet werden (`NULL`), gib eine Fehlermeldung aus und beende das Programm. |
| Step 3 | Dosyadaki kelimeyi `fscanf` ile bir `char` dizisine oku. | Lies das Wort aus der Datei mit `fscanf` in ein `char`-Array. |
| Step 4 | Dosyayı kapat ve okuduğun kelimeyi yazdır. | Schließe die Datei und gib das gelesene Wort aus. |

---

**Total:** 30 problems, 110 steps, 6 chapters, 36 topics.
