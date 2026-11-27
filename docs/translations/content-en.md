# Course content — Türkçe ↔ English (review)

**Status:** draft by Claude, waiting for Yusuf's review · **Plan:** `docs/i18n-plan.md`, Phase 2 (decision 3)

## How to review

Read the English column next to the Turkish. Write corrections or notes straight into this file (any format, e.g. **NOTE:** under a row) or tell Claude in chat. The source is `content/en.json`; this file is generated from it by `node content/generate.mjs`, so Claude carries your notes into the JSON and regenerates.

**How the draft was written:**
- Same rules as the Turkish steps: one job per step, says *what* to do and which C feature to use, never gives the solution, plain sentences.
- Output words follow the language (decision 5) and stay ASCII: German writes `Uebung`, not `Übung`, because it is program output.
- Function, struct and file names are translated where they are only suggestions (`factorial`, `Student`, `result.txt`). `veri.txt` stays: the runner creates that file.
- `KodLearn`, `FizzBuzz`, `Bench Press` and C keywords are not translated.
- Starter code: a problem the learner hasn't touched opens with its steps as numbered comments in the learner's language (no solution), so reviewing the steps also reviews the templates.

---

## Chapters

| # | Türkçe | English |
|---|---|---|
| 1 | 1. Bölüm : C Diline Giriş | Chapter 1: Introduction to C |
| 2 | 2. Bölüm : Akış Kontrolü | Chapter 2: Control Flow |
| 3 | 3. Bölüm : Fonksiyonlar | Chapter 3: Functions |
| 4 | 4. Bölüm : Diziler | Chapter 4: Arrays |
| 5 | 5. Bölüm : İşaretçiler | Chapter 5: Pointers |
| 6 | 6. Bölüm : Yapı ve Dosya | Chapter 6: Structs and Files |

## Topics

| Id | Türkçe | English |
|---|---|---|
| ch1-t1 | C Dilini Tanıyalım | Getting to Know C |
| ch1-t2 | C Anahtar Kelimeler ve Tanımlayıcılar | C Keywords and Identifiers |
| ch1-t3 | Değişkenler ve Sabitler | Variables and Constants |
| ch1-t4 | C Veri Tipleri | C Data Types |
| ch1-t5 | C Giriş / Çıkış | C Input / Output |
| ch1-t6 | C Operatörleri | C Operators |
| ch1-t7 | C Programlamaya Giriş Örnekleri | Introductory C Examples |
| ch2-t1 | C if else | C if else |
| ch2-t2 | C For Döngüsü | C for Loop |
| ch2-t3 | C While ve do…While | C while and do…while |
| ch2-t4 | C break ve continue | C break and continue |
| ch2-t5 | C switch … case | C switch … case |
| ch2-t6 | C goto | C goto |
| ch2-t7 | Karar Verme Yapıları ve Örnekler | Decision Making and Examples |
| ch3-t1 | C ile Fonksiyonlara Giriş | Introduction to Functions in C |
| ch3-t2 | C ile Kullanıcı tanımlı fonksiyonlar | User-defined Functions in C |
| ch3-t3 | C Fonksiyon Türleri | Types of Functions in C |
| ch3-t4 | C Özyineleme | C Recursion |
| ch3-t5 | C Depolama Sınıfı | C Storage Classes |
| ch3-t6 | C Fonksiyon Örnekleri | C Function Examples |
| ch4-t1 | Diziler | Arrays |
| ch4-t2 | Çok Boyutlu Diziler | Multidimensional Arrays |
| ch4-t3 | Diziler ve Fonksiyonlar | Arrays and Functions |
| ch4-t4 | Dizi Örnekleri | Array Examples |
| ch5-t1 | C İşaretçiler (Pointers) | C Pointers |
| ch5-t2 | C İşaretçiler ve Diziler | C Pointers and Arrays |
| ch5-t3 | C İşaretçiler ve Fonksiyonlar | C Pointers and Functions |
| ch5-t4 | C Bellek Ayırma | C Memory Allocation |
| ch5-t5 | C İşaretçi Örnekler | C Pointer Examples |
| ch6-t1 | C Yapılar | C Structs |
| ch6-t2 | C Yapılar ve İşaretçiler | C Structs and Pointers |
| ch6-t3 | C Yapılar ve Fonksiyonlar | C Structs and Functions |
| ch6-t4 | C Unions | C Unions |
| ch6-t5 | C Yapı (Struct) Örnekleri | C Struct Examples |
| ch6-t6 | C Dosya İşleme | C File Handling |
| ch6-t7 | C Dosya Örnekleri | C File Examples |

## Problem topics

| Türkçe | English |
|---|---|
| Temel Giriş/Çıkış | Basic Input/Output |
| Değişkenler | Variables |
| Matematiksel İşlem | Arithmetic |
| Tip Dönüşümü | Type Conversion |
| Çıktı Formatlama | Output Formatting |
| Döngüler | Loops |
| Koşullar | Conditions |
| Fonksiyonlar | Functions |
| Diziler | Arrays |
| İşaretçiler | Pointers |
| Yapı ve Dosya | Structs and Files |

---

## Chapter 1: Introduction to C

### 1 · Hello World (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Merhaba Dünya | Hello World |
| Summary | printf ile "Merhaba Dunya!" yazdır. | Print "Hello World!" with printf. |
| Task | printf fonksiyonu ile ekrana "Merhaba Dunya!" yazdır. | Use the printf function to print "Hello World!" to the screen. |
| Expected output | `Merhaba Dunya!` | `Hello World!` |
| Concepts (for Koda) | printf, stdio.h, main fonksiyonu | printf, stdio.h, the main function |
| Step 1 | `stdio.h` kütüphanesini ekle. | Include the `stdio.h` library. |
| Step 2 | `main` fonksiyonunu yaz. | Write the `main` function. |
| Step 3 | `printf` ile "Merhaba Dunya!" metnini ve satır sonunu yazdır. | Print the text "Hello World!" and a newline with `printf`. |
| Step 4 | `main` fonksiyonundan 0 döndür. | Return 0 from `main`. |

### 2 · Addition (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Toplama İşlemi | Addition |
| Summary | 5 ve 7'yi topla, sonucu yazdır. | Add 5 and 7 and print the result. |
| Task | 5 ve 7 sayılarını topla, sonucu ekrana yazdır. | Add the numbers 5 and 7 and print the result. |
| Expected output | `12` | `12` (same) |
| Concepts (for Koda) | değişkenler, aritmetik operatörler, int | variables, arithmetic operators, int |
| Step 1 | İki `int` değişken tanımla; değerleri 5 ve 7 olsun. | Declare two `int` variables with the values 5 and 7. |
| Step 2 | Toplamlarını üçüncü bir değişkende hesapla. | Calculate their sum in a third variable. |
| Step 3 | Sonucu `%d` ile yazdır. | Print the result with `%d`. |

### 3 · Area of a Circle (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Dairenin Alanı | Area of a Circle |
| Summary | Yarıçapı 5 olan dairenin alanını hesapla (pi=3.14). | Calculate the area of a circle with radius 5 (pi=3.14). |
| Task | Yarıçapı 5 olan dairenin alanını hesapla (pi=3.14), ondalıklı yazdır. | Calculate the area of a circle with radius 5 (pi=3.14) and print it with decimals. |
| Expected output | `78.50` | `78.50` (same) |
| Concepts (for Koda) | float, sabitler (#define veya const), matematiksel işlemler | float, constants (#define or const), arithmetic |
| Step 1 | pi değerini (3.14) bir sabit ya da `float` değişken olarak tanımla. | Define pi (3.14) as a constant or a `float` variable. |
| Step 2 | Yarıçap için 5 değerinde bir `float` değişken tanımla. | Declare a `float` variable for the radius with the value 5. |
| Step 3 | Dairenin alan formülünü hatırla ve alanı hesapla. | Remember the formula for the area of a circle and calculate the area. |
| Step 4 | Sonucu iki ondalık basamakla yazdır (`%.2f`). | Print the result with two decimal places (`%.2f`). |

### 4 · Celsius to Fahrenheit (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Celsius'tan Fahrenheit'a | Celsius to Fahrenheit |
| Summary | 20°C'yi Fahrenheit'a çevir. | Convert 20°C to Fahrenheit. |
| Task | 20°C'yi Fahrenheit'a çevir (F = C * 1.8 + 32), tam sayı olarak yazdır. | Convert 20°C to Fahrenheit (F = C * 1.8 + 32) and print it as a whole number. |
| Expected output | `68` | `68` (same) |
| Concepts (for Koda) | tip dönüşümü, temel matematik, printf format | type conversion, basic maths, printf formats |
| Step 1 | Celsius değerini (20) bir değişkende tut. | Store the Celsius value (20) in a variable. |
| Step 2 | Fahrenheit'ı problemdeki formülle hesapla (F = C × 1.8 + 32). | Calculate Fahrenheit with the formula from the problem (F = C × 1.8 + 32). |
| Step 3 | Sonucu tam sayıya çevir (tip dönüşümü). | Convert the result to a whole number (type conversion). |
| Step 4 | `%d` ile yazdır. | Print it with `%d`. |

### 5 · Perimeter of a Rectangle (Zor)

| | Türkçe | English |
|---|---|---|
| Title | Dikdörtgen Çevresi | Perimeter of a Rectangle |
| Summary | Kenarları 4 ve 7 olan dikdörtgenin çevresini yazdır. | Print the perimeter of a rectangle with sides 4 and 7. |
| Task | Kısa kenarı 4, uzun kenarı 7 olan dikdörtgenin çevresini "Cevre: 22" şeklinde yazdır. | Print the perimeter of a rectangle with a short side of 4 and a long side of 7, in the form "Perimeter: 22". |
| Expected output | `Cevre: 22` | `Perimeter: 22` |
| Concepts (for Koda) | değişkenler, temel matematik, çıktı formatlama | variables, basic maths, output formatting |
| Step 1 | Kısa ve uzun kenar için iki değişken tanımla (4 ve 7). | Declare two variables for the short and long side (4 and 7). |
| Step 2 | Dikdörtgenin çevre formülünü hatırla ve çevreyi hesapla. | Remember the formula for the perimeter of a rectangle and calculate it. |
| Step 3 | Çıktıyı tam olarak `Cevre: 22` biçiminde yazdır — iki noktadan sonra bir boşluk var. | Print the output exactly as `Perimeter: 22` — there is one space after the colon. |

## Chapter 2: Control Flow

### 6 · Counting from 1 to 10 (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | 1'den 10'a Sayma | Counting from 1 to 10 |
| Summary | 1'den 10'a kadar boşluklu yazdır. | Print 1 to 10 separated by spaces. |
| Task | 1'den 10'a kadar sayıları aralarında boşluk bırakarak yazdır. | Print the numbers from 1 to 10 with a space between them. |
| Expected output | `1 2 3 4 5 6 7 8 9 10 ` | `1 2 3 4 5 6 7 8 9 10 ` (same) |
| Concepts (for Koda) | for döngüsü, sayaç değişkenleri | for loop, counter variables |
| Step 1 | 1'den başlayıp 10'da biten bir `for` döngüsü kur. | Set up a `for` loop that starts at 1 and ends at 10. |
| Step 2 | Döngüde her sayıyı ve ardından bir boşluk yazdır. | In the loop, print each number followed by a space. |
| Step 3 | Döngü bittikten sonra satır sonu yazdır. | Print a newline after the loop ends. |

### 7 · Odd or Even? (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Tek mi Çift mi? | Odd or Even? |
| Summary | 14 sayısı tek mi çift mi? | Is the number 14 odd or even? |
| Task | 14 sayısının tek mi çift mi olduğunu kontrol et; "Tek" veya "Cift" yazdır. | Check whether the number 14 is odd or even; print "Odd" or "Even". |
| Expected output | `Cift` | `Even` |
| Concepts (for Koda) | if-else, mod alma operatörü (%) | if-else, the modulo operator (%) |
| Step 1 | Sayıyı (14) bir değişkende tut. | Store the number (14) in a variable. |
| Step 2 | `%` operatörüyle sayının 2'ye bölümünden kalanı bul. | Find the remainder of dividing the number by 2 with the `%` operator. |
| Step 3 | `if-else` ile kalan 0 ise "Cift", değilse "Tek" yazdır. | With `if-else`, print "Even" if the remainder is 0, otherwise "Odd". |

### 8 · Times Table (5s) (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Çarpım Tablosu (5ler) | Times Table (5s) |
| Summary | 5'in çarpım tablosunu yazdır. | Print the 5 times table. |
| Task | 5'in çarpım tablosunu 1'den 10'a kadar "5 x 1 = 5" formatında yazdır. | Print the 5 times table from 1 to 10 in the form "5 x 1 = 5". |
| Expected output | `5 x 1 = 5↵5 x 2 = 10↵5 x 3 = 15↵5 x 4 = 20↵5 x 5 = 25↵5 x 6 = 30↵5 x 7 = 35↵5 x 8 = 40↵5 x 9 = 45↵5 x 10 = 50` | `5 x 1 = 5↵5 x 2 = 10↵5 x 3 = 15↵5 x 4 = 20↵5 x 5 = 25↵5 x 6 = 30↵5 x 7 = 35↵5 x 8 = 40↵5 x 9 = 45↵5 x 10 = 50` (same) |
| Concepts (for Koda) | for döngüsü, formatlı string (%d) | for loop, formatted strings (%d) |
| Step 1 | 1'den 10'a giden bir `for` döngüsü kur. | Set up a `for` loop from 1 to 10. |
| Step 2 | Her adımda 5 ile döngü değişkenini çarp. | In each step, multiply 5 by the loop variable. |
| Step 3 | Her satırı `5 x i = sonuç` biçiminde yazdır ve satır sonu ekle — `x` işaretinin iki yanında birer boşluk var. | Print each line as `5 x i = result` followed by a newline — there is one space on each side of the `x`. |

### 9 · Passing Grade (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Geçme Notu | Passing Grade |
| Summary | Vize 45, final 70 → geçti mi? | Midterm 45, final 70 → passed? |
| Task | Vize 45 (%40), final 70 (%60); ortalama ≥60 → "Gecti", değilse "Kaldi". | Midterm 45 (40%), final 70 (60%); average ≥60 → "Passed", otherwise "Failed". |
| Expected output | `Gecti` | `Passed` |
| Concepts (for Koda) | if-else, ağırlıklı ortalama, koşullu ifadeler | if-else, weighted average, conditional expressions |
| Step 1 | Vize (45) ve final (70) notlarını değişkenlerde tut. | Store the midterm (45) and final (70) grades in variables. |
| Step 2 | Ortalamayı hesapla: vizenin %40'ı ile finalin %60'ının toplamı. | Calculate the average: 40% of the midterm plus 60% of the final. |
| Step 3 | Ortalama 60 ya da üstüyse "Gecti", değilse "Kaldi" yazdır. | Print "Passed" if the average is 60 or more, otherwise "Failed". |

### 10 · FizzBuzz (Zor)

| | Türkçe | English |
|---|---|---|
| Title | FizzBuzz | FizzBuzz |
| Summary | 1-15 arası FizzBuzz. | FizzBuzz from 1 to 15. |
| Task | 1'den 15'e: 3'ün katı→Fizz, 5'in katı→Buzz, ikisinin katı→FizzBuzz, diğerleri→sayı. Boşluklu yaz. | From 1 to 15: multiples of 3 → Fizz, multiples of 5 → Buzz, multiples of both → FizzBuzz, everything else → the number. Separate them with spaces. |
| Expected output | `1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz ` | `1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz ` (same) |
| Concepts (for Koda) | if-else if-else, mantıksal operatörler (&&), döngüler | if-else if-else, logical operators (&&), loops |
| Step 1 | 1'den 15'e giden bir `for` döngüsü kur. | Set up a `for` loop from 1 to 15. |
| Step 2 | Sayının hem 3'e hem 5'e bölünüp bölünmediğini kontrol et ("FizzBuzz"). | Check whether the number is divisible by both 3 and 5 ("FizzBuzz"). |
| Step 3 | Sonra yalnız 3'e ("Fizz") ve yalnız 5'e ("Buzz") bölünmeyi kontrol et. | Then check for divisible only by 3 ("Fizz") and only by 5 ("Buzz"). |
| Step 4 | Hiçbiri değilse sayının kendisini yazdır. | If it is none of these, print the number itself. |
| Step 5 | Her çıktıdan sonra bir boşluk bırak. | Leave a space after each output. |

## Chapter 3: Functions

### 11 · Factorial (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Faktöriyel Hesaplama | Factorial |
| Summary | faktoriyel(5) fonksiyonu yaz. | Write a factorial(5) function. |
| Task | "faktoriyel" fonksiyonu yaz, 5 ile çağır, sonucu yazdır. | Write a "factorial" function, call it with 5 and print the result. |
| Expected output | `120` | `120` (same) |
| Concepts (for Koda) | fonksiyon tanımlama, parametreler, return ifadesi | defining functions, parameters, the return statement |
| Step 1 | `int` alan ve `int` döndüren `faktoriyel` adlı bir fonksiyon tanımla. | Define a function called `factorial` that takes an `int` and returns an `int`. |
| Step 2 | Fonksiyonun içinde 1'den n'ye kadar çarpan bir döngü kur (ya da özyineleme kullan). | Inside the function, set up a loop that multiplies from 1 to n (or use recursion). |
| Step 3 | Sonucu `return` ile döndür. | Return the result with `return`. |
| Step 4 | `main` içinde `faktoriyel(5)` sonucunu yazdır. | In `main`, print the result of `factorial(5)`. |

### 12 · Finding the Maximum (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Maksimum Bulma | Finding the Maximum |
| Summary | maxBul(15, 25) fonksiyonu yaz. | Write a findMax(15, 25) function. |
| Task | "maxBul" fonksiyonu yaz; 15 ve 25 gönder, büyüğünü yazdır. | Write a "findMax" function; pass it 15 and 25 and print the larger one. |
| Expected output | `25` | `25` (same) |
| Concepts (for Koda) | fonksiyonlar, if-else, return mekanizması | functions, if-else, how return works |
| Step 1 | İki `int` parametre alan `maxBul` adlı bir fonksiyon tanımla. | Define a function called `findMax` that takes two `int` parameters. |
| Step 2 | `if-else` ile büyük olanı `return` et. | Use `if-else` to `return` the larger one. |
| Step 3 | `main` içinde `maxBul(15, 25)` sonucunu yazdır. | In `main`, print the result of `findMax(15, 25)`. |

### 13 · Prime Number Check (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Asal Sayı Kontrolü | Prime Number Check |
| Summary | 17 asal mı? | Is 17 a prime number? |
| Task | 17 için asal kontrolü yapan fonksiyon yaz; "Asal" veya "Asal Degil" yazdır. | Write a function that checks whether 17 is prime; print "Prime" or "Not Prime". |
| Expected output | `Asal` | `Prime` |
| Concepts (for Koda) | yardımcı fonksiyonlar, döngü ile bölünebilme kontrolü, boolean mantığı | helper functions, checking divisibility with a loop, boolean logic |
| Step 1 | Bir sayının asal olup olmadığını söyleyen bir fonksiyon tanımla. | Define a function that tells whether a number is prime. |
| Step 2 | 2'den başlayarak sayıyı bölen bir sayı olup olmadığını döngüyle kontrol et. | Starting from 2, use a loop to check whether any number divides it. |
| Step 3 | Bölen bulursan "asal değil", bulamazsan "asal" sonucunu döndür. | If you find a divisor, return "not prime"; if you don't, return "prime". |
| Step 4 | `main` içinde 17 için çağır; sonuca göre "Asal" ya da "Asal Degil" yazdır. | In `main`, call it for 17 and print "Prime" or "Not Prime" depending on the result. |

### 14 · Exponentiation (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Üs Alma | Exponentiation |
| Summary | 2 üzeri 3'ü hesapla. | Calculate 2 to the power of 3. |
| Task | Taban=2, üs=3 için sonucu döndüren fonksiyon yaz. | Write a function that returns the result for base=2 and exponent=3. |
| Expected output | `8` | `8` (same) |
| Concepts (for Koda) | fonksiyon argümanları, döngü ile hesaplama | function arguments, calculating with a loop |
| Step 1 | Taban ve üs parametrelerini alan bir fonksiyon tanımla. | Define a function that takes a base and an exponent as parameters. |
| Step 2 | Sonucu 1'den başlat; döngüde üs kadar kez tabanla çarp. | Start the result at 1; in a loop, multiply it by the base as many times as the exponent. |
| Step 3 | Sonucu döndür; `main` içinde taban 2, üs 3 için yazdır. | Return the result; in `main`, print it for base 2 and exponent 3. |

### 15 · Protein Goal (Zor)

| | Türkçe | English |
|---|---|---|
| Title | Protein Hedefi | Protein Goal |
| Summary | 70 kg için günlük protein hesapla. | Calculate the daily protein for 70 kg. |
| Task | 70 kg × 2.0 g/kg → günlük protein ihtiyacını hesapla ve yazdır. | 70 kg × 2.0 g/kg → calculate and print the daily protein need. |
| Expected output | `140` | `140` (same) |
| Concepts (for Koda) | fonksiyon parametreleri, float, return | function parameters, float, return |
| Step 1 | Kilo ve kilo başına gram değerlerini parametre olarak alan bir fonksiyon tanımla. | Define a function that takes the body weight and the grams per kilo as parameters. |
| Step 2 | İkisini çarpıp sonucu döndür. | Multiply the two and return the result. |
| Step 3 | `main` içinde 70 ve 2.0 ile çağır. | In `main`, call it with 70 and 2.0. |
| Step 4 | Sonucu ondalıksız yazdır — beklenen çıktı `140`. | Print the result without decimals — the expected output is `140`. |

## Chapter 4: Arrays

### 16 · Finding the Largest Element (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | En Büyük Elemanı Bulma | Finding the Largest Element |
| Summary | {12,45,7,89,23} içinde en büyüğü bul. | Find the largest in {12,45,7,89,23}. |
| Task | {12,45,7,89,23} dizisindeki en büyük sayıyı bul ve yazdır. | Find the largest number in the array {12,45,7,89,23} and print it. |
| Expected output | `89` | `89` (same) |
| Concepts (for Koda) | dizilerde gezinme, maksimum değer bulma algoritması | walking through arrays, the maximum-value algorithm |
| Step 1 | Diziyi `{12, 45, 7, 89, 23}` değerleriyle tanımla. | Define the array with the values `{12, 45, 7, 89, 23}`. |
| Step 2 | En büyük değeri tutacak değişkeni dizinin ilk elemanıyla başlat. | Start the variable that holds the largest value with the first element of the array. |
| Step 3 | Diziyi döngüyle gez; daha büyük bir eleman görürsen değişkeni güncelle. | Walk through the array with a loop; when you see a larger element, update the variable. |
| Step 4 | Sonucu yazdır. | Print the result. |

### 17 · Searching an Array (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Dizide Eleman Arama | Searching an Array |
| Summary | {10,25,30,45,50} içinde 30'u ara. | Search for 30 in {10,25,30,45,50}. |
| Task | {10,25,30,45,50} dizisinde 30'un indeksini bul; "Bulundu: 2" yazdır. | Find the index of 30 in the array {10,25,30,45,50}; print "Found: 2". |
| Expected output | `Bulundu: 2` | `Found: 2` |
| Concepts (for Koda) | diziler, lineer arama (linear search), break deyimi | arrays, linear search, the break statement |
| Step 1 | Diziyi `{10, 25, 30, 45, 50}` değerleriyle tanımla. | Define the array with the values `{10, 25, 30, 45, 50}`. |
| Step 2 | Diziyi döngüyle gez ve her elemanı 30 ile karşılaştır. | Walk through the array with a loop and compare each element with 30. |
| Step 3 | Bulduğunda indeksi `Bulundu: indeks` biçiminde yazdır ve döngüden çık (`break`). | When you find it, print the index as `Found: index` and leave the loop (`break`). |

### 18 · Sorting an Array (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Dizi Sıralama | Sorting an Array |
| Summary | {5,2,8,1,3} dizisini sırala. | Sort the array {5,2,8,1,3}. |
| Task | {5,2,8,1,3} dizisini küçükten büyüğe sırala, boşluk bırakarak yazdır. | Sort the array {5,2,8,1,3} from smallest to largest and print it with spaces. |
| Expected output | `1 2 3 5 8 ` | `1 2 3 5 8 ` (same) |
| Concepts (for Koda) | diziler, iç içe döngüler, Bubble Sort mantığı | arrays, nested loops, the idea of Bubble Sort |
| Step 1 | Diziyi `{5, 2, 8, 1, 3}` değerleriyle tanımla. | Define the array with the values `{5, 2, 8, 1, 3}`. |
| Step 2 | İç içe iki döngü kur (Bubble Sort). | Set up two nested loops (Bubble Sort). |
| Step 3 | Yan yana iki eleman yanlış sıradaysa yerlerini değiştir. | If two neighbouring elements are in the wrong order, swap them. |
| Step 4 | Sıralanmış diziyi elemanlar arasında boşlukla yazdır. | Print the sorted array with a space between the elements. |

### 19 · Reversing a String (Orta)

| | Türkçe | English |
|---|---|---|
| Title | String Ters Çevirme | Reversing a String |
| Summary | "KodLearn" stringini tersine çevir. | Reverse the string "KodLearn". |
| Task | "KodLearn" stringini tersine çevir ve yazdır. | Reverse the string "KodLearn" and print it. |
| Expected output | `nraeLdoK` | `nraeLdoK` (same) |
| Concepts (for Koda) | char array, string.h, indeks manipülasyonu | char arrays, string.h, working with indexes |
| Step 1 | "KodLearn" metnini bir `char` dizisinde tut. | Store the text "KodLearn" in a `char` array. |
| Step 2 | Metnin uzunluğunu bul (`strlen`). | Find the length of the text (`strlen`). |
| Step 3 | Son karakterden ilk karaktere doğru giden bir döngü kur. | Set up a loop that goes from the last character to the first. |
| Step 4 | Karakterleri bu sırayla yazdır ve sonda satır sonu ekle. | Print the characters in that order and add a newline at the end. |

### 20 · Chess Pawn Promotion (Zor)

| | Türkçe | English |
|---|---|---|
| Title | Satranç Piyon Terfisi | Chess Pawn Promotion |
| Summary | Piyon indeks 7'de mi? Terfi! | Is the pawn at index 7? Promote! |
| Task | {0,0,0,0,0,0,0,1} dizisinde piyon indeks 7'deyse "Terfi", değilse "Devam" yazdır. | In the array {0,0,0,0,0,0,0,1}, print "Promote" if the pawn is at index 7, otherwise "Continue". |
| Expected output | `Terfi` | `Promote` |
| Concepts (for Koda) | diziler, indeks kontrolü, koşullu ifadeler | arrays, checking an index, conditional expressions |
| Step 1 | Diziyi `{0, 0, 0, 0, 0, 0, 0, 1}` değerleriyle tanımla. | Define the array with the values `{0, 0, 0, 0, 0, 0, 0, 1}`. |
| Step 2 | 7. indeksteki değeri kontrol et. | Check the value at index 7. |
| Step 3 | Piyon oradaysa (değer 1) "Terfi", değilse "Devam" yazdır. | If the pawn is there (value 1), print "Promote", otherwise "Continue". |

## Chapter 5: Pointers

### 21 · Updating a Value through a Pointer (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Pointer Değerini Güncelleme | Updating a Value through a Pointer |
| Summary | Pointer ile değişkeni 100 yap. | Make the variable 100 using a pointer. |
| Task | int değişkene 50 ata, pointer aracılığıyla 100 yap ve yazdır. | Assign 50 to an int variable, change it to 100 through a pointer and print it. |
| Expected output | `100` | `100` (same) |
| Concepts (for Koda) | pointer ile atama (*ptr = x), bellek manipülasyonu | assigning through a pointer (*ptr = x), working with memory |
| Step 1 | Bir `int` değişken tanımla ve 50 değerini ver. | Declare an `int` variable and give it the value 50. |
| Step 2 | Bu değişkenin adresini tutan bir pointer tanımla (`&`). | Declare a pointer that holds the address of this variable (`&`). |
| Step 3 | Pointer üzerinden değeri 100 yap (`*ptr`). | Set the value to 100 through the pointer (`*ptr`). |
| Step 4 | Değişkenin değerini yazdır. | Print the value of the variable. |

### 22 · Printing Character by Character (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Karakter Karakter Yazdırma | Printing Character by Character |
| Summary | "C Programlama"yı char pointer ile yazdır. | Print "C Programming" with a char pointer. |
| Task | "C Programlama" stringini char pointer + döngü ile \0'a kadar yazdır. | Print the string "C Programming" with a char pointer and a loop that runs until \0. |
| Expected output | `C Programlama` | `C Programming` |
| Concepts (for Koda) | char pointer, null terminator (\0) | char pointers, the null terminator (\0) |
| Step 1 | "C Programlama" metnini gösteren bir `char` pointer tanımla. | Declare a `char` pointer that points to the text "C Programming". |
| Step 2 | Pointer'ın gösterdiği karakter `'\0'` olana kadar dönen bir döngü kur. | Set up a loop that runs until the character the pointer points to is `'\0'`. |
| Step 3 | Her adımda karakteri yazdır ve pointer'ı bir ilerlet. | In each step, print the character and move the pointer forward by one. |
| Step 4 | Sonda satır sonu yazdır. | Print a newline at the end. |

### 23 · Array Sum with a Pointer (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Pointer ile Dizi Toplamı | Array Sum with a Pointer |
| Summary | {1,2,3,4,5} toplamını pointer ile hesapla. | Sum {1,2,3,4,5} using a pointer. |
| Task | {1,2,3,4,5} toplamını sadece pointer aritmetiğiyle (ptr++) hesapla. | Calculate the sum of {1,2,3,4,5} using only pointer arithmetic (ptr++). |
| Expected output | `15` | `15` (same) |
| Concepts (for Koda) | pointer aritmetiği, diziler ve pointer ilişkisi | pointer arithmetic, how arrays and pointers relate |
| Step 1 | Diziyi `{1, 2, 3, 4, 5}` ile tanımla ve ilk elemanını gösteren bir pointer oluştur. | Define the array with `{1, 2, 3, 4, 5}` and create a pointer to its first element. |
| Step 2 | Toplamı 0'dan başlat. | Start the sum at 0. |
| Step 3 | Döngüde pointer'ın gösterdiği değeri topla ve pointer'ı ilerlet (`ptr++`). | In a loop, add the value the pointer points to and move the pointer forward (`ptr++`). |
| Step 4 | Toplamı yazdır. | Print the sum. |

### 24 · String Length with a Pointer (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Pointer ile String Uzunluğu | String Length with a Pointer |
| Summary | "KodLearn" uzunluğunu pointer ile bul. | Find the length of "KodLearn" with a pointer. |
| Task | "KodLearn" uzunluğunu strlen kullanmadan pointer ile hesapla. | Calculate the length of "KodLearn" with a pointer, without using strlen. |
| Expected output | `8` | `8` (same) |
| Concepts (for Koda) | pointer aritmetiği, string döngüleri | pointer arithmetic, looping over strings |
| Step 1 | "KodLearn" metnini gösteren bir `char` pointer tanımla. | Declare a `char` pointer that points to the text "KodLearn". |
| Step 2 | Bir sayaç değişkenini 0'dan başlat. | Start a counter variable at 0. |
| Step 3 | `'\0'` karakterine ulaşana kadar pointer'ı ilerlet ve sayacı artır. | Move the pointer forward and increase the counter until you reach the `'\0'` character. |
| Step 4 | Sayacı yazdır. | Print the counter. |

### 25 · Swapping with Pointers (Zor)

| | Türkçe | English |
|---|---|---|
| Title | Pointer ile Yer Değiştirme | Swapping with Pointers |
| Summary | a=10, b=20'yi pointer ile swap et. | Swap a=10 and b=20 using pointers. |
| Task | a=10, b=20 değişkenlerini pointer kullanan swap fonksiyonuyla değiştir; önce a sonra boşluk b yazdır. | Swap the variables a=10 and b=20 with a swap function that uses pointers; print a, then a space, then b. |
| Expected output | `20 10` | `20 10` (same) |
| Concepts (for Koda) | pointer (*), adres operatörü (&), pass by reference | pointers (*), the address operator (&), pass by reference |
| Step 1 | İki `int` pointer parametresi alan bir `swap` fonksiyonu tanımla. | Define a `swap` function that takes two `int` pointer parameters. |
| Step 2 | Fonksiyonda geçici bir değişken kullanarak iki değerin yerini değiştir. | In the function, swap the two values using a temporary variable. |
| Step 3 | `main` içinde a = 10, b = 20 tanımla ve `swap` fonksiyonuna adreslerini (`&a`, `&b`) gönder. | In `main`, declare a = 10 and b = 20 and pass their addresses (`&a`, `&b`) to `swap`. |
| Step 4 | a ve b'yi aralarında bir boşlukla yazdır. | Print a and b with one space between them. |

## Chapter 6: Structs and Files

### 26 · Student Grade Record (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Öğrenci Not Kaydı | Student Grade Record |
| Summary | Ogrenci struct: Ali, 20, 85.5 yazdır. | Print a Student struct: "Name: Ali, Grade: 85.50". |
| Task | "Ogrenci" struct: ad, yaş, not. Ali/20/85.5 ile "Ad: Ali, Not: 85.50" yazdır. | A "Student" struct: name, age, grade. With Ali/20/85.5, print "Name: Ali, Grade: 85.50". |
| Expected output | `Ad: Ali, Not: 85.50` | `Name: Ali, Grade: 85.50` |
| Concepts (for Koda) | struct, typedef, nokta operatörü (.) | struct, typedef, the dot operator (.) |
| Step 1 | Ad, yaş ve not alanları olan `Ogrenci` adlı bir `struct` tanımla. | Define a `struct` called `Student` with name, age and grade fields. |
| Step 2 | Ali, 20 ve 85.5 değerleriyle bir değişken oluştur. | Create a variable with the values Ali, 20 and 85.5. |
| Step 3 | Alanlara nokta operatörüyle (`.`) eriş. | Access the fields with the dot operator (`.`). |
| Step 4 | `Ad: Ali, Not: 85.50` biçiminde yazdır — not için `%.2f` kullan. | Print it as `Name: Ali, Grade: 85.50` — use `%.2f` for the grade. |

### 27 · Workout Log (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Antrenman Kaydı | Workout Log |
| Summary | Antrenman struct: Bench Press, 4, 10 yazdır. | Print a Workout struct: exercise, sets and reps. |
| Task | "Antrenman" struct: hareket, set, tekrar. "Bench Press"/4/10 ile "Hareket: Bench Press, Set: 4, Tekrar: 10" yazdır. | A "Workout" struct: exercise, sets, reps. With "Bench Press"/4/10, print "Exercise: Bench Press, Sets: 4, Reps: 10". |
| Expected output | `Hareket: Bench Press, Set: 4, Tekrar: 10` | `Exercise: Bench Press, Sets: 4, Reps: 10` |
| Concepts (for Koda) | struct, strcpy | struct, strcpy |
| Step 1 | Hareket (metin), set ve tekrar alanları olan `Antrenman` adlı bir `struct` tanımla. | Define a `struct` called `Workout` with exercise (text), sets and reps fields. |
| Step 2 | Bir değişken oluştur; metni `strcpy` ile, sayıları atamayla doldur. | Create a variable; fill in the text with `strcpy` and the numbers by assignment. |
| Step 3 | `Hareket: Bench Press, Set: 4, Tekrar: 10` biçiminde yazdır. | Print it as `Exercise: Bench Press, Sets: 4, Reps: 10`. |

### 28 · Distance between Two Points (Orta)

| | Türkçe | English |
|---|---|---|
| Title | İki Nokta Arası Mesafe | Distance between Two Points |
| Summary | (0,0) ile (3,4) arası mesafeyi hesapla. | Distance between (0,0) and (3,4) with a Point struct. |
| Task | "Nokta" struct ile (0,0)-(3,4) mesafesini hesapla; "5.00" yazdır. | Use a "Point" struct to calculate the distance between (0,0) and (3,4); print "5.00". |
| Expected output | `5.00` | `5.00` (same) |
| Concepts (for Koda) | math.h (sqrt, pow), struct, fonksiyon argümanı | math.h (sqrt, pow), struct, function arguments |
| Step 1 | x ve y alanları olan `Nokta` adlı bir `struct` tanımla. | Define a `struct` called `Point` with x and y fields. |
| Step 2 | (0, 0) ve (3, 4) için iki nokta oluştur. | Create two points for (0, 0) and (3, 4). |
| Step 3 | İki nokta arasındaki mesafeyi `sqrt` ve `pow` ile hesaplayan bir fonksiyon yaz (`math.h`). | Write a function that calculates the distance between two points with `sqrt` and `pow` (`math.h`). |
| Step 4 | Sonucu iki ondalık basamakla yazdır (`%.2f`). | Print the result with two decimal places (`%.2f`). |

### 29 · Writing Text to a File (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Dosyaya Metin Yazma | Writing Text to a File |
| Summary | "sonuc.txt"e yaz, "Dosya yazildi" yazdır. | Write to "result.txt", print "File written". |
| Task | "sonuc.txt" aç, "Test basarili" yaz, kapat. Ekrana "Dosya yazildi" yazdır. | Open "result.txt", write "Test successful", close it. Print "File written" on the screen. |
| Expected output | `Dosya yazildi` | `File written` |
| Concepts (for Koda) | fopen, fprintf, fclose, w modu | fopen, fprintf, fclose, the w mode |
| Step 1 | "sonuc.txt" dosyasını yazma modunda (`"w"`) aç. | Open the file "result.txt" in write mode (`"w"`). |
| Step 2 | Dosyaya `fprintf` ile "Test basarili" yaz. | Write "Test successful" to the file with `fprintf`. |
| Step 3 | Dosyayı `fclose` ile kapat. | Close the file with `fclose`. |
| Step 4 | Ekrana "Dosya yazildi" yazdır. | Print "File written" on the screen. |

### 30 · Reading Data from a File (Zor)

| | Türkçe | English |
|---|---|---|
| Title | Dosyadan Veri Okuma | Reading Data from a File |
| Summary | "veri.txt" dosyasından oku ve yazdır. | Read from "veri.txt" and print it. |
| Task | "veri.txt" dosyasını oku (içinde "KodLearn" var), ekrana yazdır. | Read the file "veri.txt" (it contains "KodLearn") and print it on the screen. |
| Expected output | `KodLearn` | `KodLearn` (same) |
| Concepts (for Koda) | fopen, fscanf, fclose, r modu | fopen, fscanf, fclose, the r mode |
| Step 1 | "veri.txt" dosyasını okuma modunda (`"r"`) aç. | Open the file "veri.txt" in read mode (`"r"`). |
| Step 2 | Dosya açılamadıysa (`NULL`) bir hata mesajı yazdırıp programı bitir. | If the file couldn't be opened (`NULL`), print an error message and end the program. |
| Step 3 | Dosyadaki kelimeyi `fscanf` ile bir `char` dizisine oku. | Read the word in the file into a `char` array with `fscanf`. |
| Step 4 | Dosyayı kapat ve okuduğun kelimeyi yazdır. | Close the file and print the word you read. |

---

**Total:** 30 problems, 110 steps, 6 chapters, 36 topics.
