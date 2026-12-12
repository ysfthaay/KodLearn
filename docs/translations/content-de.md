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
| Summary | İki sayı oku, toplamlarını yazdır. | Lies zwei Zahlen ein und gib ihre Summe aus. |
| Task | Klavyeden iki tam sayı oku (scanf), toplamlarını ekrana yazdır. Sadece toplamı yazdır. Çalıştırınca terminale iki sayı yazıp Enter'a bas, örneğin: 5 7 | Lies zwei ganze Zahlen von der Tastatur ein (scanf) und gib ihre Summe aus. Gib nur die Summe aus. Tippe beim Ausführen zwei Zahlen ins Terminal und drücke Enter, zum Beispiel: 5 7 |
| Expected output | `12` | `12` (same) |
| Concepts (for Koda) | değişkenler, scanf, aritmetik operatörler, int | Variablen, scanf, arithmetische Operatoren, int |
| Step 1 | İki `int` değişken tanımla. | Lege zwei `int`-Variablen an. |
| Step 2 | `scanf` ile klavyeden iki sayı oku (değişkenlerin adresini `&` ile ver). | Lies mit `scanf` zwei Zahlen von der Tastatur ein (übergib die Adressen der Variablen mit `&`). |
| Step 3 | Toplamlarını üçüncü bir değişkende hesapla. | Berechne ihre Summe in einer dritten Variable. |
| Step 4 | Sadece toplamı `%d` ile yazdır. | Gib nur die Summe mit `%d` aus. |

### 3 · Kreisfläche (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Dairenin Alanı | Kreisfläche |
| Summary | Yarıçapı oku, dairenin alanını hesapla (pi=3.14). | Lies den Radius ein und berechne die Kreisfläche (pi=3.14). |
| Task | Klavyeden dairenin yarıçapını oku (ondalıklı olabilir), alanını hesapla (pi=3.14) ve iki ondalık basamakla yazdır. | Lies den Radius eines Kreises von der Tastatur ein (er kann Nachkommastellen haben), berechne die Fläche (pi=3.14) und gib sie mit zwei Nachkommastellen aus. |
| Expected output | `78.50` | `78.50` (same) |
| Concepts (for Koda) | float, sabitler (#define veya const), matematiksel işlemler, scanf | float, Konstanten (#define oder const), Rechnen, scanf |
| Step 1 | pi değerini (3.14) bir sabit ya da `float` değişken olarak tanımla. | Lege pi (3.14) als Konstante oder als `float`-Variable an. |
| Step 2 | Yarıçap için bir `float` değişken tanımla ve `scanf` ile oku (`%f`). | Lege für den Radius eine `float`-Variable an und lies sie mit `scanf` ein (`%f`). |
| Step 3 | Dairenin alan formülünü hatırla ve alanı hesapla. | Erinnere dich an die Formel für die Kreisfläche und berechne die Fläche. |
| Step 4 | Sonucu iki ondalık basamakla yazdır (`%.2f`). | Gib das Ergebnis mit zwei Nachkommastellen aus (`%.2f`). |

### 4 · Celsius in Fahrenheit (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Celsius'tan Fahrenheit'a | Celsius in Fahrenheit |
| Summary | Celsius'u oku, Fahrenheit'a çevir. | Lies Celsius ein und rechne in Fahrenheit um. |
| Task | Klavyeden bir Celsius sıcaklığı (tam sayı) oku, Fahrenheit'a çevir (F = C * 1.8 + 32) ve tam sayı olarak yazdır. | Lies eine Celsius-Temperatur (ganze Zahl) von der Tastatur ein, rechne sie in Fahrenheit um (F = C * 1.8 + 32) und gib sie als ganze Zahl aus. |
| Expected output | `68` | `68` (same) |
| Concepts (for Koda) | tip dönüşümü, temel matematik, printf format, scanf | Typumwandlung, einfache Mathematik, printf-Formate, scanf |
| Step 1 | Celsius değerini `scanf` ile klavyeden oku ve bir değişkende tut. | Lies den Celsius-Wert mit `scanf` von der Tastatur ein und speichere ihn in einer Variable. |
| Step 2 | Fahrenheit'ı problemdeki formülle hesapla (F = C × 1.8 + 32). | Berechne Fahrenheit mit der Formel aus der Aufgabe (F = C × 1.8 + 32). |
| Step 3 | Sonucu tam sayıya çevir (tip dönüşümü). | Wandle das Ergebnis in eine ganze Zahl um (Typumwandlung). |
| Step 4 | `%d` ile yazdır. | Gib es mit `%d` aus. |

### 5 · Umfang eines Rechtecks (Zor)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Dikdörtgen Çevresi | Umfang eines Rechtecks |
| Summary | Kenarları oku, dikdörtgenin çevresini yazdır. | Lies die Seiten ein und gib den Umfang des Rechtecks aus. |
| Task | Klavyeden dikdörtgenin kısa ve uzun kenarını (iki tam sayı) oku, çevresini hesapla ve "Cevre: X" şeklinde yazdır (örneğin 4 ve 7 için "Cevre: 22"). | Lies die kurze und die lange Seite eines Rechtecks (zwei ganze Zahlen) von der Tastatur ein, berechne den Umfang und gib ihn als "Umfang: X" aus (für 4 und 7: "Umfang: 22"). |
| Expected output | `Cevre: 22` | `Umfang: 22` |
| Concepts (for Koda) | değişkenler, temel matematik, çıktı formatlama, scanf | Variablen, einfache Mathematik, Ausgabeformat, scanf |
| Step 1 | Kısa ve uzun kenar için iki değişken tanımla ve `scanf` ile oku. | Lege zwei Variablen für die kurze und die lange Seite an und lies sie mit `scanf` ein. |
| Step 2 | Dikdörtgenin çevre formülünü hatırla ve çevreyi hesapla. | Erinnere dich an die Formel für den Umfang eines Rechtecks und berechne ihn. |
| Step 3 | Çıktıyı tam olarak `Cevre: 22` biçiminde yazdır — iki noktadan sonra bir boşluk var. | Gib die Ausgabe genau als `Umfang: 22` aus — nach dem Doppelpunkt steht ein Leerzeichen. |

## Kapitel 2: Kontrollfluss

### 6 · Zählen von 1 bis n (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | 1'den n'ye Sayma | Zählen von 1 bis n |
| Summary | n'i oku, 1'den n'ye kadar boşluklu yazdır. | Lies n ein, gib 1 bis n mit Leerzeichen aus. |
| Task | Klavyeden bir tam sayı (n) oku, 1'den n'ye kadar sayıları aralarında boşluk bırakarak yazdır. | Lies eine ganze Zahl (n) von der Tastatur ein und gib die Zahlen von 1 bis n mit Leerzeichen dazwischen aus. |
| Expected output | `1 2 3 4 5 6 7 8 9 10 ` | `1 2 3 4 5 6 7 8 9 10 ` (same) |
| Concepts (for Koda) | for döngüsü, sayaç değişkenleri, scanf | for-Schleife, Zählvariablen, scanf |
| Step 1 | n'i `scanf` ile oku; 1'den başlayıp n'de biten bir `for` döngüsü kur. | Lies n mit `scanf` ein; schreib eine `for`-Schleife, die bei 1 beginnt und bei n endet. |
| Step 2 | Döngüde her sayıyı ve ardından bir boşluk yazdır. | Gib in der Schleife jede Zahl und danach ein Leerzeichen aus. |
| Step 3 | Döngü bittikten sonra satır sonu yazdır. | Gib nach der Schleife einen Zeilenumbruch aus. |

### 7 · Gerade oder ungerade? (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Tek mi Çift mi? | Gerade oder ungerade? |
| Summary | Okunan sayı tek mi çift mi? | Ist die eingelesene Zahl gerade oder ungerade? |
| Task | Klavyeden bir tam sayı oku; çiftse "Cift", tekse "Tek" yazdır. | Lies eine ganze Zahl von der Tastatur ein; gib "Gerade" aus, wenn sie gerade ist, und "Ungerade", wenn sie ungerade ist. |
| Expected output | `Cift` | `Gerade` |
| Concepts (for Koda) | if-else, mod alma operatörü (%), scanf | if-else, der Modulo-Operator (%), scanf |
| Step 1 | Sayıyı `scanf` ile klavyeden oku. | Lies die Zahl mit `scanf` von der Tastatur ein. |
| Step 2 | `%` operatörüyle sayının 2'ye bölümünden kalanı bul. | Bestimme mit dem Operator `%` den Rest bei der Division durch 2. |
| Step 3 | `if-else` ile kalan 0 ise "Cift", değilse "Tek" yazdır. | Gib mit `if-else` "Gerade" aus, wenn der Rest 0 ist, sonst "Ungerade". |

### 8 · Einmaleins (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Çarpım Tablosu | Einmaleins |
| Summary | n'i oku, çarpım tablosunu yazdır. | Lies n ein und gib seine Einmaleins-Reihe aus. |
| Task | Klavyeden bir tam sayı (n) oku, n'in çarpım tablosunu 1'den 10'a kadar "n x 1 = sonuç" formatında yazdır (örneğin 5 için ilk satır "5 x 1 = 5"). | Lies eine ganze Zahl (n) von der Tastatur ein und gib ihre Einmaleins-Reihe von 1 bis 10 im Format "n x 1 = Ergebnis" aus (für 5 ist die erste Zeile "5 x 1 = 5"). |
| Expected output | `5 x 1 = 5↵5 x 2 = 10↵5 x 3 = 15↵5 x 4 = 20↵5 x 5 = 25↵5 x 6 = 30↵5 x 7 = 35↵5 x 8 = 40↵5 x 9 = 45↵5 x 10 = 50` | `5 x 1 = 5↵5 x 2 = 10↵5 x 3 = 15↵5 x 4 = 20↵5 x 5 = 25↵5 x 6 = 30↵5 x 7 = 35↵5 x 8 = 40↵5 x 9 = 45↵5 x 10 = 50` (same) |
| Concepts (for Koda) | for döngüsü, formatlı string (%d), scanf | for-Schleife, formatierte Strings (%d), scanf |
| Step 1 | n'i `scanf` ile oku; 1'den 10'a giden bir `for` döngüsü kur. | Lies n mit `scanf` ein; schreib eine `for`-Schleife von 1 bis 10. |
| Step 2 | Her adımda n ile döngü değişkenini çarp. | Multipliziere in jedem Schritt n mit der Schleifenvariable. |
| Step 3 | Her satırı `n x i = sonuç` biçiminde yazdır ve satır sonu ekle — `x` işaretinin iki yanında birer boşluk var. | Gib jede Zeile als `n x i = Ergebnis` mit Zeilenumbruch aus — links und rechts vom `x` steht je ein Leerzeichen. |

### 9 · Bestanden? (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Geçme Notu | Bestanden? |
| Summary | Vize ve finali oku → geçti mi? | Lies Zwischen- und Abschlussprüfung ein → bestanden? |
| Task | Klavyeden vize ve final notunu (tam sayı) oku. Ortalama = vize × %40 + final × %60; ortalama ≥ 60 ise "Gecti", değilse "Kaldi" yazdır. | Lies die Noten der Zwischen- und Abschlussprüfung (ganze Zahlen) von der Tastatur ein. Durchschnitt = Zwischenprüfung × 40 % + Abschlussprüfung × 60 %; gib "Bestanden" aus, wenn er 60 oder mehr ist, sonst "Durchgefallen". |
| Expected output | `Gecti` | `Bestanden` |
| Concepts (for Koda) | if-else, ağırlıklı ortalama, koşullu ifadeler, scanf | if-else, gewichteter Durchschnitt, bedingte Ausdrücke, scanf |
| Step 1 | Vize ve final notlarını `scanf` ile oku. | Lies die Noten der Zwischen- und Abschlussprüfung mit `scanf` ein. |
| Step 2 | Ortalamayı hesapla: vizenin %40'ı ile finalin %60'ının toplamı. | Berechne den Durchschnitt: 40 % der Zwischenprüfung plus 60 % der Abschlussprüfung. |
| Step 3 | Ortalama 60 ya da üstüyse "Gecti", değilse "Kaldi" yazdır. | Gib "Bestanden" aus, wenn der Durchschnitt 60 oder mehr ist, sonst "Durchgefallen". |

### 10 · FizzBuzz (Zor)

| | Türkçe | Deutsch |
|---|---|---|
| Title | FizzBuzz | FizzBuzz |
| Summary | n'e kadar FizzBuzz. | FizzBuzz bis n. |
| Task | Klavyeden bir tam sayı (n) oku. 1'den n'e kadar: 3'ün katı→Fizz, 5'in katı→Buzz, ikisinin katı→FizzBuzz, diğerleri→sayı. Boşluklu yaz. | Lies eine ganze Zahl (n) von der Tastatur ein. Von 1 bis n: Vielfaches von 3→Fizz, Vielfaches von 5→Buzz, Vielfaches von beiden→FizzBuzz, sonst→die Zahl. Mit Leerzeichen trennen. |
| Expected output | `1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz ` | `1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz ` (same) |
| Concepts (for Koda) | if-else if-else, mantıksal operatörler (&&), döngüler, scanf | if-else if-else, logische Operatoren (&&), Schleifen, scanf |
| Step 1 | n'i `scanf` ile oku; 1'den n'e giden bir `for` döngüsü kur. | Lies n mit `scanf` ein; schreib eine `for`-Schleife von 1 bis n. |
| Step 2 | Sayının hem 3'e hem 5'e bölünüp bölünmediğini kontrol et ("FizzBuzz"). | Prüfe, ob die Zahl durch 3 und durch 5 teilbar ist ("FizzBuzz"). |
| Step 3 | Sonra yalnız 3'e ("Fizz") ve yalnız 5'e ("Buzz") bölünmeyi kontrol et. | Prüfe danach, ob sie nur durch 3 ("Fizz") oder nur durch 5 ("Buzz") teilbar ist. |
| Step 4 | Hiçbiri değilse sayının kendisini yazdır. | Trifft nichts davon zu, gib die Zahl selbst aus. |
| Step 5 | Her çıktıdan sonra bir boşluk bırak. | Lass nach jeder Ausgabe ein Leerzeichen. |

## Kapitel 3: Funktionen

### 11 · Fakultät berechnen (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Faktöriyel Hesaplama | Fakultät berechnen |
| Summary | n'i oku, faktoriyel(n) fonksiyonu yaz. | Lies n ein, schreib eine Funktion fakultaet(n). |
| Task | "faktoriyel" fonksiyonu yaz; klavyeden bir tam sayı (n, 0–10 arası) oku, faktoriyel(n) sonucunu yazdır. | Schreib eine Funktion "fakultaet"; lies eine ganze Zahl (n, zwischen 0 und 10) von der Tastatur ein und gib fakultaet(n) aus. |
| Expected output | `120` | `120` (same) |
| Concepts (for Koda) | fonksiyon tanımlama, parametreler, return ifadesi, scanf | Funktionen definieren, Parameter, die return-Anweisung, scanf |
| Step 1 | `int` alan ve `int` döndüren `faktoriyel` adlı bir fonksiyon tanımla. | Definiere eine Funktion `fakultaet`, die einen `int` bekommt und einen `int` zurückgibt. |
| Step 2 | Fonksiyonun içinde 1'den n'ye kadar çarpan bir döngü kur (ya da özyineleme kullan). | Schreib in der Funktion eine Schleife, die von 1 bis n multipliziert (oder nutze Rekursion). |
| Step 3 | Sonucu `return` ile döndür. | Gib das Ergebnis mit `return` zurück. |
| Step 4 | `main` içinde n'i `scanf` ile oku ve `faktoriyel(n)` sonucunu yazdır. | Lies in `main` n mit `scanf` ein und gib das Ergebnis von `fakultaet(n)` aus. |

### 12 · Maximum finden (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Maksimum Bulma | Maximum finden |
| Summary | İki sayı oku, maxBul fonksiyonu yaz. | Lies zwei Zahlen ein, schreib eine Funktion findeMax. |
| Task | "maxBul" fonksiyonu yaz; klavyeden iki tam sayı oku, büyüğünü yazdır. | Schreib eine Funktion "findeMax"; lies zwei ganze Zahlen von der Tastatur ein und gib die größere aus. |
| Expected output | `25` | `25` (same) |
| Concepts (for Koda) | fonksiyonlar, if-else, return mekanizması, scanf | Funktionen, if-else, wie return funktioniert, scanf |
| Step 1 | İki `int` parametre alan `maxBul` adlı bir fonksiyon tanımla. | Definiere eine Funktion `findeMax` mit zwei `int`-Parametern. |
| Step 2 | `if-else` ile büyük olanı `return` et. | Gib mit `if-else` die größere Zahl per `return` zurück. |
| Step 3 | `main` içinde iki sayıyı `scanf` ile oku ve `maxBul` sonucunu yazdır. | Lies in `main` zwei Zahlen mit `scanf` ein und gib das Ergebnis von `findeMax` aus. |

### 13 · Primzahltest (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Asal Sayı Kontrolü | Primzahltest |
| Summary | Okunan sayı asal mı? | Ist die eingelesene Zahl eine Primzahl? |
| Task | Asal kontrolü yapan bir fonksiyon yaz; klavyeden bir tam sayı oku, "Asal" veya "Asal Degil" yazdır. | Schreib eine Funktion, die auf Primzahlen prüft; lies eine ganze Zahl von der Tastatur ein und gib "Primzahl" oder "Keine Primzahl" aus. |
| Expected output | `Asal` | `Primzahl` |
| Concepts (for Koda) | yardımcı fonksiyonlar, döngü ile bölünebilme kontrolü, boolean mantığı, scanf | Hilfsfunktionen, Teilbarkeit mit einer Schleife prüfen, boolesche Logik, scanf |
| Step 1 | Bir sayının asal olup olmadığını söyleyen bir fonksiyon tanımla. | Definiere eine Funktion, die sagt, ob eine Zahl eine Primzahl ist. |
| Step 2 | 2'den başlayarak sayıyı bölen bir sayı olup olmadığını döngüyle kontrol et. | Prüfe ab 2 mit einer Schleife, ob eine Zahl sie ohne Rest teilt. |
| Step 3 | Bölen bulursan "asal değil", bulamazsan "asal" sonucunu döndür. | Findest du einen Teiler, gib "keine Primzahl" zurück, sonst "Primzahl". |
| Step 4 | `main` içinde sayıyı `scanf` ile oku, fonksiyonu çağır; sonuca göre "Asal" ya da "Asal Degil" yazdır. | Lies in `main` die Zahl mit `scanf` ein, ruf die Funktion auf und gib je nach Ergebnis "Primzahl" oder "Keine Primzahl" aus. |

### 14 · Potenzieren (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Üs Alma | Potenzieren |
| Summary | Taban ve üssü oku, üssü hesapla. | Lies Basis und Exponent ein, berechne die Potenz. |
| Task | Taban ve üssü parametre alan, sonucu döndüren bir fonksiyon yaz; klavyeden taban ve üssü (tam sayı, üs ≥ 0) oku, sonucu yazdır. | Schreib eine Funktion, die Basis und Exponent bekommt und das Ergebnis zurückgibt; lies Basis und Exponent (ganze Zahlen, Exponent ≥ 0) von der Tastatur ein und gib das Ergebnis aus. |
| Expected output | `8` | `8` (same) |
| Concepts (for Koda) | fonksiyon argümanları, döngü ile hesaplama, scanf | Funktionsargumente, mit einer Schleife rechnen, scanf |
| Step 1 | Taban ve üs parametrelerini alan bir fonksiyon tanımla. | Definiere eine Funktion mit den Parametern Basis und Exponent. |
| Step 2 | Sonucu 1'den başlat; döngüde üs kadar kez tabanla çarp. | Beginne das Ergebnis bei 1; multipliziere es in einer Schleife so oft mit der Basis, wie der Exponent angibt. |
| Step 3 | Sonucu döndür; `main` içinde taban ve üssü `scanf` ile okuyup sonucu yazdır. | Gib das Ergebnis zurück; lies in `main` Basis und Exponent mit `scanf` ein und gib das Ergebnis aus. |

### 15 · Proteinziel (Zor)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Protein Hedefi | Proteinziel |
| Summary | Kilo ve katsayıyı oku, protein hesapla. | Lies Gewicht und Faktor ein, berechne den Proteinbedarf. |
| Task | Kilo ve kilo başına gramı alıp çarpan bir fonksiyon yaz; klavyeden kilo ve katsayıyı (ondalıklı olabilir) oku, günlük protein ihtiyacını ondalıksız yazdır (örneğin 70 ve 2.0 için 140). | Schreib eine Funktion, die das Körpergewicht mit den Gramm pro Kilo multipliziert; lies Gewicht und Faktor (sie können Nachkommastellen haben) von der Tastatur ein und gib den täglichen Proteinbedarf ohne Nachkommastellen aus (für 70 und 2.0: 140). |
| Expected output | `140` | `140` (same) |
| Concepts (for Koda) | fonksiyon parametreleri, float, return, scanf | Funktionsparameter, float, return, scanf |
| Step 1 | Kilo ve kilo başına gram değerlerini parametre olarak alan bir fonksiyon tanımla. | Definiere eine Funktion, die das Körpergewicht und die Gramm pro Kilo als Parameter bekommt. |
| Step 2 | İkisini çarpıp sonucu döndür. | Multipliziere beide und gib das Ergebnis zurück. |
| Step 3 | `main` içinde kilo ve katsayıyı `scanf` ile oku ve fonksiyonu çağır. | Lies in `main` Gewicht und Faktor mit `scanf` ein und ruf die Funktion auf. |
| Step 4 | Sonucu ondalıksız yazdır — örneğin 70 ve 2.0 için `140`. | Gib das Ergebnis ohne Nachkommastellen aus — für 70 und 2.0: `140`. |

## Kapitel 4: Arrays

### 16 · Größtes Element finden (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | En Büyük Elemanı Bulma | Größtes Element finden |
| Summary | 5 sayı oku, en büyüğünü bul. | Lies 5 Zahlen ein, finde die größte. |
| Task | Klavyeden 5 tam sayı oku, bir diziye koy ve en büyüğünü yazdır. | Lies 5 ganze Zahlen von der Tastatur ein, speichere sie in einem Array und gib die größte aus. |
| Expected output | `89` | `89` (same) |
| Concepts (for Koda) | dizilerde gezinme, maksimum değer bulma algoritması, scanf | Arrays durchlaufen, der Algorithmus für das Maximum, scanf |
| Step 1 | 5 elemanlı bir dizi tanımla ve elemanları döngüde `scanf` ile oku. | Lege ein Array mit 5 Elementen an und lies die Elemente in einer Schleife mit `scanf` ein. |
| Step 2 | En büyük değeri tutacak değişkeni dizinin ilk elemanıyla başlat. | Beginne die Variable für den größten Wert mit dem ersten Element des Arrays. |
| Step 3 | Diziyi döngüyle gez; daha büyük bir eleman görürsen değişkeni güncelle. | Durchlaufe das Array mit einer Schleife; findest du ein größeres Element, aktualisiere die Variable. |
| Step 4 | Sonucu yazdır. | Gib das Ergebnis aus. |

### 17 · Element im Array suchen (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Dizide Eleman Arama | Element im Array suchen |
| Summary | 5 sayı ve aranan sayıyı oku, indeksini bul. | Lies 5 Zahlen und eine gesuchte Zahl ein, finde ihren Index. |
| Task | Klavyeden 5 farklı tam sayı, ardından aranacak sayıyı oku. Aranan sayı dizinin hangi indeksindeyse "Bulundu: indeks" yazdır (aranan sayı dizide mutlaka var). | Lies 5 verschiedene ganze Zahlen von der Tastatur ein, danach die gesuchte Zahl. Gib ihren Index als "Gefunden: Index" aus (die Zahl ist immer im Array). |
| Expected output | `Bulundu: 2` | `Gefunden: 2` |
| Concepts (for Koda) | diziler, lineer arama (linear search), break deyimi, scanf | Arrays, lineare Suche, die break-Anweisung, scanf |
| Step 1 | 5 elemanlı bir dizi tanımla; elemanları ve aranacak sayıyı `scanf` ile oku. | Lege ein Array mit 5 Elementen an; lies die Elemente und die gesuchte Zahl mit `scanf` ein. |
| Step 2 | Diziyi döngüyle gez ve her elemanı aranan sayıyla karşılaştır. | Durchlaufe das Array mit einer Schleife und vergleiche jedes Element mit der gesuchten Zahl. |
| Step 3 | Bulduğunda indeksi `Bulundu: indeks` biçiminde yazdır ve döngüden çık (`break`). | Hast du sie gefunden, gib den Index als `Gefunden: Index` aus und verlasse die Schleife (`break`). |

### 18 · Array sortieren (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Dizi Sıralama | Array sortieren |
| Summary | 5 sayı oku, sırala. | Lies 5 Zahlen ein und sortiere sie. |
| Task | Klavyeden 5 tam sayı oku, küçükten büyüğe sırala ve aralarında boşluk bırakarak yazdır. | Lies 5 ganze Zahlen von der Tastatur ein, sortiere sie aufsteigend und gib sie mit Leerzeichen dazwischen aus. |
| Expected output | `1 2 3 5 8 ` | `1 2 3 5 8 ` (same) |
| Concepts (for Koda) | diziler, iç içe döngüler, Bubble Sort mantığı, scanf | Arrays, verschachtelte Schleifen, die Idee von Bubble Sort, scanf |
| Step 1 | 5 elemanlı bir dizi tanımla ve elemanları `scanf` ile oku. | Lege ein Array mit 5 Elementen an und lies die Elemente mit `scanf` ein. |
| Step 2 | İç içe iki döngü kur (Bubble Sort). | Schreib zwei verschachtelte Schleifen (Bubble Sort). |
| Step 3 | Yan yana iki eleman yanlış sıradaysa yerlerini değiştir. | Stehen zwei benachbarte Elemente in der falschen Reihenfolge, vertausche sie. |
| Step 4 | Sıralanmış diziyi elemanlar arasında boşlukla yazdır. | Gib das sortierte Array mit Leerzeichen zwischen den Elementen aus. |

### 19 · String umdrehen (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | String Ters Çevirme | String umdrehen |
| Summary | Kelimeyi oku, tersine çevir. | Lies ein Wort ein und dreh es um. |
| Task | Klavyeden bir metin oku (tek kelime, boşluksuz, en fazla 50 karakter), tersine çevir ve yazdır. | Lies einen Text von der Tastatur ein (ein Wort, ohne Leerzeichen, höchstens 50 Zeichen), dreh ihn um und gib ihn aus. |
| Expected output | `nraeLdoK` | `nraeLdoK` (same) |
| Concepts (for Koda) | char array, string.h, indeks manipülasyonu, scanf | char-Arrays, string.h, mit Indizes arbeiten, scanf |
| Step 1 | Metni bir `char` dizisine `scanf("%s", ...)` ile oku. | Lies den Text mit `scanf("%s", ...)` in ein `char`-Array ein. |
| Step 2 | Metnin uzunluğunu bul (`strlen`). | Bestimme die Länge des Textes (`strlen`). |
| Step 3 | Son karakterden ilk karaktere doğru giden bir döngü kur. | Schreib eine Schleife, die vom letzten bis zum ersten Zeichen läuft. |
| Step 4 | Karakterleri bu sırayla yazdır ve sonda satır sonu ekle. | Gib die Zeichen in dieser Reihenfolge aus und am Ende einen Zeilenumbruch. |

### 20 · Bauernumwandlung im Schach (Zor)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Satranç Piyon Terfisi | Bauernumwandlung im Schach |
| Summary | 8 kareyi oku; piyon son karede mi? | Lies 8 Felder ein; steht der Bauer auf dem letzten? |
| Task | Klavyeden 8 tam sayı (0 ya da 1) oku: piyonun bulunduğu kare 1, diğerleri 0. Piyon son karedeyse (indeks 7) "Terfi", değilse "Devam" yazdır. | Lies 8 ganze Zahlen (0 oder 1) von der Tastatur ein: das Feld mit dem Bauern ist 1, die anderen 0. Steht der Bauer auf dem letzten Feld (Index 7), gib "Umwandlung" aus, sonst "Weiter". |
| Expected output | `Terfi` | `Umwandlung` |
| Concepts (for Koda) | diziler, indeks kontrolü, koşullu ifadeler, scanf | Arrays, einen Index prüfen, bedingte Ausdrücke, scanf |
| Step 1 | 8 elemanlı bir dizi tanımla ve elemanları `scanf` ile oku. | Lege ein Array mit 8 Elementen an und lies die Elemente mit `scanf` ein. |
| Step 2 | 7. indeksteki değeri kontrol et. | Prüfe den Wert an Index 7. |
| Step 3 | Piyon oradaysa (değer 1) "Terfi", değilse "Devam" yazdır. | Steht der Bauer dort (Wert 1), gib "Umwandlung" aus, sonst "Weiter". |

## Kapitel 5: Zeiger

### 21 · Wert über einen Zeiger ändern (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Pointer Değerini Güncelleme | Wert über einen Zeiger ändern |
| Summary | Yeni değeri oku, pointer ile değişkene yaz. | Lies einen neuen Wert ein und setze die Variable über einen Zeiger. |
| Task | Bir int değişkene 50 ata. Klavyeden yeni bir değer oku ve bu değeri değişkene pointer aracılığıyla yaz (*ptr). Değişkenin son değerini yazdır. | Gib einer int-Variable den Wert 50. Lies einen neuen Wert von der Tastatur ein und schreib ihn über einen Zeiger (*ptr) in die Variable. Gib den neuen Wert der Variable aus. |
| Expected output | `100` | `100` (same) |
| Concepts (for Koda) | pointer ile atama (*ptr = x), bellek manipülasyonu, scanf | Zuweisung über einen Zeiger (*ptr = x), mit Speicher arbeiten, scanf |
| Step 1 | Bir `int` değişken tanımla ve 50 değerini ver. | Lege eine `int`-Variable an und gib ihr den Wert 50. |
| Step 2 | Bu değişkenin adresini tutan bir pointer tanımla (`&`). | Lege einen Zeiger an, der die Adresse dieser Variable enthält (`&`). |
| Step 3 | Klavyeden yeni değeri `scanf` ile oku ve pointer üzerinden değişkene yaz (`*ptr`). | Lies den neuen Wert mit `scanf` ein und schreib ihn über den Zeiger in die Variable (`*ptr`). |
| Step 4 | Değişkenin değerini yazdır. | Gib den Wert der Variable aus. |

### 22 · Zeichen für Zeichen ausgeben (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Karakter Karakter Yazdırma | Zeichen für Zeichen ausgeben |
| Summary | Kelimeyi oku, char pointer ile yazdır. | Lies ein Wort ein und gib es mit einem char-Zeiger aus. |
| Task | Klavyeden bir metin oku (tek kelime, boşluksuz, en fazla 50 karakter) ve char pointer + döngü ile \0'a kadar karakter karakter yazdır. | Lies einen Text von der Tastatur ein (ein Wort, ohne Leerzeichen, höchstens 50 Zeichen) und gib ihn mit einem char-Zeiger und einer Schleife Zeichen für Zeichen bis \0 aus. |
| Expected output | `Programlama` | `Programlama` (same) |
| Concepts (for Koda) | char pointer, null terminator (\0), scanf | char-Zeiger, der Nullterminator (\0), scanf |
| Step 1 | Metni bir `char` dizisine `scanf("%s", ...)` ile oku ve başını gösteren bir `char` pointer tanımla. | Lies den Text mit `scanf("%s", ...)` in ein `char`-Array ein und lege einen `char`-Zeiger auf seinen Anfang an. |
| Step 2 | Pointer'ın gösterdiği karakter `'\0'` olana kadar dönen bir döngü kur. | Schreib eine Schleife, die läuft, bis das Zeichen unter dem Zeiger `'\0'` ist. |
| Step 3 | Her adımda karakteri yazdır ve pointer'ı bir ilerlet. | Gib in jedem Schritt das Zeichen aus und setze den Zeiger eins weiter. |
| Step 4 | Sonda satır sonu yazdır. | Gib am Ende einen Zeilenumbruch aus. |

### 23 · Array-Summe mit einem Zeiger (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Pointer ile Dizi Toplamı | Array-Summe mit einem Zeiger |
| Summary | 5 sayı oku, toplamını pointer ile hesapla. | Lies 5 Zahlen ein und summiere sie mit einem Zeiger. |
| Task | Klavyeden 5 tam sayı oku, bir diziye koy ve toplamını sadece pointer aritmetiğiyle (ptr++) hesapla. | Lies 5 ganze Zahlen von der Tastatur ein, speichere sie in einem Array und berechne ihre Summe nur mit Zeigerarithmetik (ptr++). |
| Expected output | `15` | `15` (same) |
| Concepts (for Koda) | pointer aritmetiği, diziler ve pointer ilişkisi, scanf | Zeigerarithmetik, wie Arrays und Zeiger zusammenhängen, scanf |
| Step 1 | 5 elemanlı bir dizi tanımla, elemanları `scanf` ile oku ve ilk elemanını gösteren bir pointer oluştur. | Lege ein Array mit 5 Elementen an, lies die Elemente mit `scanf` ein und lege einen Zeiger auf sein erstes Element an. |
| Step 2 | Toplamı 0'dan başlat. | Beginne die Summe bei 0. |
| Step 3 | Döngüde pointer'ın gösterdiği değeri topla ve pointer'ı ilerlet (`ptr++`). | Addiere in einer Schleife den Wert unter dem Zeiger und setze den Zeiger weiter (`ptr++`). |
| Step 4 | Toplamı yazdır. | Gib die Summe aus. |

### 24 · String-Länge mit einem Zeiger (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Pointer ile String Uzunluğu | String-Länge mit einem Zeiger |
| Summary | Kelimeyi oku, uzunluğunu pointer ile bul. | Lies ein Wort ein und bestimme seine Länge mit einem Zeiger. |
| Task | Klavyeden bir metin oku (tek kelime, boşluksuz, en fazla 50 karakter) ve uzunluğunu strlen kullanmadan pointer ile hesapla. | Lies einen Text von der Tastatur ein (ein Wort, ohne Leerzeichen, höchstens 50 Zeichen) und bestimme seine Länge mit einem Zeiger, ohne strlen. |
| Expected output | `8` | `8` (same) |
| Concepts (for Koda) | pointer aritmetiği, string döngüleri, scanf | Zeigerarithmetik, Schleifen über Strings, scanf |
| Step 1 | Metni bir `char` dizisine `scanf("%s", ...)` ile oku ve başını gösteren bir `char` pointer tanımla. | Lies den Text mit `scanf("%s", ...)` in ein `char`-Array ein und lege einen `char`-Zeiger auf seinen Anfang an. |
| Step 2 | Bir sayaç değişkenini 0'dan başlat. | Beginne eine Zählvariable bei 0. |
| Step 3 | `'\0'` karakterine ulaşana kadar pointer'ı ilerlet ve sayacı artır. | Setze den Zeiger weiter und erhöhe den Zähler, bis du das Zeichen `'\0'` erreichst. |
| Step 4 | Sayacı yazdır. | Gib den Zähler aus. |

### 25 · Vertauschen mit Zeigern (Zor)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Pointer ile Yer Değiştirme | Vertauschen mit Zeigern |
| Summary | a ve b'yi oku, pointer ile swap et. | Lies a und b ein und vertausche sie mit Zeigern. |
| Task | Pointer kullanan bir swap fonksiyonu yaz; klavyeden a ve b'yi (tam sayı) oku, swap ile yer değiştir; önce a sonra boşluk b yazdır. | Schreib eine Funktion swap mit Zeigern; lies a und b (ganze Zahlen) von der Tastatur ein, vertausche sie damit und gib danach a, ein Leerzeichen und b aus. |
| Expected output | `20 10` | `20 10` (same) |
| Concepts (for Koda) | pointer (*), adres operatörü (&), pass by reference, scanf | Zeiger (*), der Adressoperator (&), Übergabe per Referenz, scanf |
| Step 1 | İki `int` pointer parametresi alan bir `swap` fonksiyonu tanımla. | Definiere eine Funktion `swap` mit zwei `int`-Zeigern als Parametern. |
| Step 2 | Fonksiyonda geçici bir değişken kullanarak iki değerin yerini değiştir. | Vertausche in der Funktion die beiden Werte mit einer Hilfsvariable. |
| Step 3 | `main` içinde a ve b'yi `scanf` ile oku ve `swap` fonksiyonuna adreslerini (`&a`, `&b`) gönder. | Lies in `main` a und b mit `scanf` ein und übergib `swap` ihre Adressen (`&a`, `&b`). |
| Step 4 | a ve b'yi aralarında bir boşlukla yazdır. | Gib a und b mit einem Leerzeichen dazwischen aus. |

## Kapitel 6: Strukturen und Dateien

### 26 · Notenliste (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Öğrenci Not Kaydı | Notenliste |
| Summary | Ad, yaş ve notu oku; Ogrenci struct ile yazdır. | Lies Name, Alter und Note ein; gib sie mit einer Struktur Schueler aus. |
| Task | "Ogrenci" struct: ad, yaş, not. Klavyeden ad (tek kelime), yaş ve notu oku, struct'a kaydet ve "Ad: Ali, Not: 85.50" biçiminde yazdır. | Struktur "Schueler": Name, Alter, Note. Lies Name (ein Wort), Alter und Note von der Tastatur ein, speichere sie in der Struktur und gib "Name: Ali, Note: 85.50" aus. |
| Expected output | `Ad: Ali, Not: 85.50` | `Name: Ali, Note: 85.50` |
| Concepts (for Koda) | struct, typedef, nokta operatörü (.), scanf | struct, typedef, der Punktoperator (.), scanf |
| Step 1 | Ad, yaş ve not alanları olan `Ogrenci` adlı bir `struct` tanımla. | Definiere eine `struct` namens `Schueler` mit den Feldern Name, Alter und Note. |
| Step 2 | Klavyeden ad, yaş ve notu `scanf` ile okuyup struct değişkenine kaydet. | Lies Name, Alter und Note mit `scanf` ein und speichere sie in einer Strukturvariable. |
| Step 3 | Alanlara nokta operatörüyle (`.`) eriş. | Greif mit dem Punktoperator (`.`) auf die Felder zu. |
| Step 4 | `Ad: Ali, Not: 85.50` biçiminde yazdır — not için `%.2f` kullan. | Gib sie als `Name: Ali, Note: 85.50` aus — nutze `%.2f` für die Note. |

### 27 · Trainingsprotokoll (Kolay)

| | Türkçe | Deutsch |
|---|---|---|
| Title | Antrenman Kaydı | Trainingsprotokoll |
| Summary | Set ve tekrarı oku, Antrenman struct ile yazdır. | Lies Saetze und Wiederholungen ein, gib sie mit einer Struktur Training aus. |
| Task | "Antrenman" struct: hareket, set, tekrar. Hareket "Bench Press" olsun; klavyeden set ve tekrar sayısını oku ve "Hareket: Bench Press, Set: 4, Tekrar: 10" biçiminde yazdır. | Struktur "Training": Uebung, Saetze, Wiederholungen. Die Uebung ist "Bench Press"; lies Saetze und Wiederholungen von der Tastatur ein und gib "Uebung: Bench Press, Saetze: 4, Wiederholungen: 10" aus. |
| Expected output | `Hareket: Bench Press, Set: 4, Tekrar: 10` | `Uebung: Bench Press, Saetze: 4, Wiederholungen: 10` |
| Concepts (for Koda) | struct, strcpy, scanf | struct, strcpy, scanf |
| Step 1 | Hareket (metin), set ve tekrar alanları olan `Antrenman` adlı bir `struct` tanımla. | Definiere eine `struct` namens `Training` mit den Feldern Uebung (Text), Saetze und Wiederholungen. |
| Step 2 | Bir değişken oluştur; metni `strcpy` ile doldur, set ve tekrarı `scanf` ile oku. | Lege eine Variable an; fülle den Text mit `strcpy` und lies Saetze und Wiederholungen mit `scanf` ein. |
| Step 3 | `Hareket: Bench Press, Set: 4, Tekrar: 10` biçiminde yazdır. | Gib sie als `Uebung: Bench Press, Saetze: 4, Wiederholungen: 10` aus. |

### 28 · Abstand zweier Punkte (Orta)

| | Türkçe | Deutsch |
|---|---|---|
| Title | İki Nokta Arası Mesafe | Abstand zweier Punkte |
| Summary | İki noktayı oku, aradaki mesafeyi hesapla. | Lies zwei Punkte ein und berechne den Abstand. |
| Task | "Nokta" struct ile iki nokta arasındaki mesafeyi hesapla: klavyeden x1 y1 x2 y2 (tam sayı) oku, mesafeyi iki ondalık basamakla yazdır. | Berechne den Abstand zweier Punkte mit einer Struktur "Punkt": lies x1 y1 x2 y2 (ganze Zahlen) von der Tastatur ein und gib den Abstand mit zwei Nachkommastellen aus. |
| Expected output | `5.00` | `5.00` (same) |
| Concepts (for Koda) | math.h (sqrt, pow), struct, fonksiyon argümanı, scanf | math.h (sqrt, pow), struct, Funktionsargumente, scanf |
| Step 1 | x ve y alanları olan `Nokta` adlı bir `struct` tanımla. | Definiere eine `struct` namens `Punkt` mit den Feldern x und y. |
| Step 2 | İki noktanın koordinatlarını (`x1 y1 x2 y2`) `scanf` ile okuyup iki nokta oluştur. | Lies die Koordinaten der beiden Punkte (`x1 y1 x2 y2`) mit `scanf` ein und lege zwei Punkte an. |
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
| Task | "veri.txt" dosyasını oku (içinde tek bir kelime var) ve o kelimeyi ekrana yazdır. Dosyanın içeriği her testte farklıdır; örneğin içinde "KodLearn" varsa "KodLearn" yazdır. | Lies die Datei "veri.txt" (sie enthält ein Wort) und gib dieses Wort aus. Der Inhalt ist in jedem Test anders; steht zum Beispiel "KodLearn" darin, gib "KodLearn" aus. |
| Expected output | `KodLearn` | `KodLearn` (same) |
| Concepts (for Koda) | fopen, fscanf, fclose, r modu | fopen, fscanf, fclose, der Modus r |
| Step 1 | "veri.txt" dosyasını okuma modunda (`"r"`) aç. | Öffne die Datei "veri.txt" im Lesemodus (`"r"`). |
| Step 2 | Dosya açılamadıysa (`NULL`) bir hata mesajı yazdırıp programı bitir. | Konnte die Datei nicht geöffnet werden (`NULL`), gib eine Fehlermeldung aus und beende das Programm. |
| Step 3 | Dosyadaki kelimeyi `fscanf` ile bir `char` dizisine oku. | Lies das Wort aus der Datei mit `fscanf` in ein `char`-Array. |
| Step 4 | Dosyayı kapat ve okuduğun kelimeyi yazdır. | Schließe die Datei und gib das gelesene Wort aus. |

---

**Total:** 30 problems, 111 steps, 6 chapters, 36 topics.
