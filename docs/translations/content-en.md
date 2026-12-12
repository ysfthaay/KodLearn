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
| Summary | İki sayı oku, toplamlarını yazdır. | Read two numbers and print their sum. |
| Task | Klavyeden iki tam sayı oku (scanf), toplamlarını ekrana yazdır. Sadece toplamı yazdır. Çalıştırınca terminale iki sayı yazıp Enter'a bas, örneğin: 5 7 | Read two integers from the keyboard (scanf) and print their sum. Print only the sum. When you run it, type two numbers in the terminal and press Enter, for example: 5 7 |
| Expected output | `12` | `12` (same) |
| Concepts (for Koda) | değişkenler, scanf, aritmetik operatörler, int | variables, scanf, arithmetic operators, int |
| Step 1 | İki `int` değişken tanımla. | Declare two `int` variables. |
| Step 2 | `scanf` ile klavyeden iki sayı oku (değişkenlerin adresini `&` ile ver). | Read two numbers from the keyboard with `scanf` (pass the variables' addresses with `&`). |
| Step 3 | Toplamlarını üçüncü bir değişkende hesapla. | Calculate their sum in a third variable. |
| Step 4 | Sadece toplamı `%d` ile yazdır. | Print only the sum with `%d`. |

### 3 · Area of a Circle (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Dairenin Alanı | Area of a Circle |
| Summary | Yarıçapı oku, dairenin alanını hesapla (pi=3.14). | Read the radius and calculate the area of the circle (pi=3.14). |
| Task | Klavyeden dairenin yarıçapını oku (ondalıklı olabilir), alanını hesapla (pi=3.14) ve iki ondalık basamakla yazdır. | Read the radius of a circle from the keyboard (it may have decimals), calculate the area (pi=3.14) and print it with two decimal places. |
| Expected output | `78.50` | `78.50` (same) |
| Concepts (for Koda) | float, sabitler (#define veya const), matematiksel işlemler, scanf | float, constants (#define or const), arithmetic, scanf |
| Step 1 | pi değerini (3.14) bir sabit ya da `float` değişken olarak tanımla. | Define pi (3.14) as a constant or a `float` variable. |
| Step 2 | Yarıçap için bir `float` değişken tanımla ve `scanf` ile oku (`%f`). | Declare a `float` variable for the radius and read it with `scanf` (`%f`). |
| Step 3 | Dairenin alan formülünü hatırla ve alanı hesapla. | Remember the formula for the area of a circle and calculate the area. |
| Step 4 | Sonucu iki ondalık basamakla yazdır (`%.2f`). | Print the result with two decimal places (`%.2f`). |

### 4 · Celsius to Fahrenheit (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Celsius'tan Fahrenheit'a | Celsius to Fahrenheit |
| Summary | Celsius'u oku, Fahrenheit'a çevir. | Read Celsius and convert it to Fahrenheit. |
| Task | Klavyeden bir Celsius sıcaklığı (tam sayı) oku, Fahrenheit'a çevir (F = C * 1.8 + 32) ve tam sayı olarak yazdır. | Read a Celsius temperature (a whole number) from the keyboard, convert it to Fahrenheit (F = C * 1.8 + 32) and print it as a whole number. |
| Expected output | `68` | `68` (same) |
| Concepts (for Koda) | tip dönüşümü, temel matematik, printf format, scanf | type conversion, basic maths, printf formats, scanf |
| Step 1 | Celsius değerini `scanf` ile klavyeden oku ve bir değişkende tut. | Read the Celsius value from the keyboard with `scanf` and store it in a variable. |
| Step 2 | Fahrenheit'ı problemdeki formülle hesapla (F = C × 1.8 + 32). | Calculate Fahrenheit with the formula from the problem (F = C × 1.8 + 32). |
| Step 3 | Sonucu tam sayıya çevir (tip dönüşümü). | Convert the result to a whole number (type conversion). |
| Step 4 | `%d` ile yazdır. | Print it with `%d`. |

### 5 · Perimeter of a Rectangle (Zor)

| | Türkçe | English |
|---|---|---|
| Title | Dikdörtgen Çevresi | Perimeter of a Rectangle |
| Summary | Kenarları oku, dikdörtgenin çevresini yazdır. | Read the sides and print the rectangle's perimeter. |
| Task | Klavyeden dikdörtgenin kısa ve uzun kenarını (iki tam sayı) oku, çevresini hesapla ve "Cevre: X" şeklinde yazdır (örneğin 4 ve 7 için "Cevre: 22"). | Read the short and long side of a rectangle (two whole numbers) from the keyboard, calculate the perimeter and print it as "Perimeter: X" (for 4 and 7: "Perimeter: 22"). |
| Expected output | `Cevre: 22` | `Perimeter: 22` |
| Concepts (for Koda) | değişkenler, temel matematik, çıktı formatlama, scanf | variables, basic maths, output formatting, scanf |
| Step 1 | Kısa ve uzun kenar için iki değişken tanımla ve `scanf` ile oku. | Declare two variables for the short and long side and read them with `scanf`. |
| Step 2 | Dikdörtgenin çevre formülünü hatırla ve çevreyi hesapla. | Remember the formula for the perimeter of a rectangle and calculate it. |
| Step 3 | Çıktıyı tam olarak `Cevre: 22` biçiminde yazdır — iki noktadan sonra bir boşluk var. | Print the output exactly as `Perimeter: 22` — there is one space after the colon. |

## Chapter 2: Control Flow

### 6 · Counting from 1 to n (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | 1'den n'ye Sayma | Counting from 1 to n |
| Summary | n'i oku, 1'den n'ye kadar boşluklu yazdır. | Read n, print 1 to n separated by spaces. |
| Task | Klavyeden bir tam sayı (n) oku, 1'den n'ye kadar sayıları aralarında boşluk bırakarak yazdır. | Read a whole number (n) from the keyboard and print the numbers from 1 to n separated by spaces. |
| Expected output | `1 2 3 4 5 6 7 8 9 10 ` | `1 2 3 4 5 6 7 8 9 10 ` (same) |
| Concepts (for Koda) | for döngüsü, sayaç değişkenleri, scanf | for loop, counter variables, scanf |
| Step 1 | n'i `scanf` ile oku; 1'den başlayıp n'de biten bir `for` döngüsü kur. | Read n with `scanf`; set up a `for` loop that starts at 1 and ends at n. |
| Step 2 | Döngüde her sayıyı ve ardından bir boşluk yazdır. | In the loop, print each number followed by a space. |
| Step 3 | Döngü bittikten sonra satır sonu yazdır. | Print a newline after the loop ends. |

### 7 · Odd or Even? (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Tek mi Çift mi? | Odd or Even? |
| Summary | Okunan sayı tek mi çift mi? | Is the number you read odd or even? |
| Task | Klavyeden bir tam sayı oku; çiftse "Cift", tekse "Tek" yazdır. | Read a whole number from the keyboard; print "Even" if it is even and "Odd" if it is odd. |
| Expected output | `Cift` | `Even` |
| Concepts (for Koda) | if-else, mod alma operatörü (%), scanf | if-else, the modulo operator (%), scanf |
| Step 1 | Sayıyı `scanf` ile klavyeden oku. | Read the number from the keyboard with `scanf`. |
| Step 2 | `%` operatörüyle sayının 2'ye bölümünden kalanı bul. | Find the remainder of dividing the number by 2 with the `%` operator. |
| Step 3 | `if-else` ile kalan 0 ise "Cift", değilse "Tek" yazdır. | With `if-else`, print "Even" if the remainder is 0, otherwise "Odd". |

### 8 · Times Table (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Çarpım Tablosu | Times Table |
| Summary | n'i oku, çarpım tablosunu yazdır. | Read n and print its times table. |
| Task | Klavyeden bir tam sayı (n) oku, n'in çarpım tablosunu 1'den 10'a kadar "n x 1 = sonuç" formatında yazdır (örneğin 5 için ilk satır "5 x 1 = 5"). | Read a whole number (n) from the keyboard and print its times table from 1 to 10 in the format "n x 1 = result" (for 5 the first line is "5 x 1 = 5"). |
| Expected output | `5 x 1 = 5↵5 x 2 = 10↵5 x 3 = 15↵5 x 4 = 20↵5 x 5 = 25↵5 x 6 = 30↵5 x 7 = 35↵5 x 8 = 40↵5 x 9 = 45↵5 x 10 = 50` | `5 x 1 = 5↵5 x 2 = 10↵5 x 3 = 15↵5 x 4 = 20↵5 x 5 = 25↵5 x 6 = 30↵5 x 7 = 35↵5 x 8 = 40↵5 x 9 = 45↵5 x 10 = 50` (same) |
| Concepts (for Koda) | for döngüsü, formatlı string (%d), scanf | for loop, formatted strings (%d), scanf |
| Step 1 | n'i `scanf` ile oku; 1'den 10'a giden bir `for` döngüsü kur. | Read n with `scanf`; set up a `for` loop from 1 to 10. |
| Step 2 | Her adımda n ile döngü değişkenini çarp. | In each step, multiply n by the loop variable. |
| Step 3 | Her satırı `n x i = sonuç` biçiminde yazdır ve satır sonu ekle — `x` işaretinin iki yanında birer boşluk var. | Print each line as `n x i = result` followed by a newline — there is one space on each side of the `x`. |

### 9 · Passing Grade (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Geçme Notu | Passing Grade |
| Summary | Vize ve finali oku → geçti mi? | Read midterm and final → passed? |
| Task | Klavyeden vize ve final notunu (tam sayı) oku. Ortalama = vize × %40 + final × %60; ortalama ≥ 60 ise "Gecti", değilse "Kaldi" yazdır. | Read the midterm and final grades (whole numbers) from the keyboard. Average = midterm × 40% + final × 60%; print "Passed" if the average is 60 or more, otherwise "Failed". |
| Expected output | `Gecti` | `Passed` |
| Concepts (for Koda) | if-else, ağırlıklı ortalama, koşullu ifadeler, scanf | if-else, weighted average, conditional expressions, scanf |
| Step 1 | Vize ve final notlarını `scanf` ile oku. | Read the midterm and final grades with `scanf`. |
| Step 2 | Ortalamayı hesapla: vizenin %40'ı ile finalin %60'ının toplamı. | Calculate the average: 40% of the midterm plus 60% of the final. |
| Step 3 | Ortalama 60 ya da üstüyse "Gecti", değilse "Kaldi" yazdır. | Print "Passed" if the average is 60 or more, otherwise "Failed". |

### 10 · FizzBuzz (Zor)

| | Türkçe | English |
|---|---|---|
| Title | FizzBuzz | FizzBuzz |
| Summary | n'e kadar FizzBuzz. | FizzBuzz up to n. |
| Task | Klavyeden bir tam sayı (n) oku. 1'den n'e kadar: 3'ün katı→Fizz, 5'in katı→Buzz, ikisinin katı→FizzBuzz, diğerleri→sayı. Boşluklu yaz. | Read a whole number (n) from the keyboard. From 1 to n: multiple of 3→Fizz, multiple of 5→Buzz, multiple of both→FizzBuzz, otherwise→the number. Separate with spaces. |
| Expected output | `1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz ` | `1 2 Fizz 4 Buzz Fizz 7 8 Fizz Buzz 11 Fizz 13 14 FizzBuzz ` (same) |
| Concepts (for Koda) | if-else if-else, mantıksal operatörler (&&), döngüler, scanf | if-else if-else, logical operators (&&), loops, scanf |
| Step 1 | n'i `scanf` ile oku; 1'den n'e giden bir `for` döngüsü kur. | Read n with `scanf`; set up a `for` loop from 1 to n. |
| Step 2 | Sayının hem 3'e hem 5'e bölünüp bölünmediğini kontrol et ("FizzBuzz"). | Check whether the number is divisible by both 3 and 5 ("FizzBuzz"). |
| Step 3 | Sonra yalnız 3'e ("Fizz") ve yalnız 5'e ("Buzz") bölünmeyi kontrol et. | Then check for divisible only by 3 ("Fizz") and only by 5 ("Buzz"). |
| Step 4 | Hiçbiri değilse sayının kendisini yazdır. | If it is none of these, print the number itself. |
| Step 5 | Her çıktıdan sonra bir boşluk bırak. | Leave a space after each output. |

## Chapter 3: Functions

### 11 · Factorial (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Faktöriyel Hesaplama | Factorial |
| Summary | n'i oku, faktoriyel(n) fonksiyonu yaz. | Read n, write a factorial(n) function. |
| Task | "faktoriyel" fonksiyonu yaz; klavyeden bir tam sayı (n, 0–10 arası) oku, faktoriyel(n) sonucunu yazdır. | Write a "factorial" function; read a whole number (n, between 0 and 10) from the keyboard and print factorial(n). |
| Expected output | `120` | `120` (same) |
| Concepts (for Koda) | fonksiyon tanımlama, parametreler, return ifadesi, scanf | defining functions, parameters, the return statement, scanf |
| Step 1 | `int` alan ve `int` döndüren `faktoriyel` adlı bir fonksiyon tanımla. | Define a function called `factorial` that takes an `int` and returns an `int`. |
| Step 2 | Fonksiyonun içinde 1'den n'ye kadar çarpan bir döngü kur (ya da özyineleme kullan). | Inside the function, set up a loop that multiplies from 1 to n (or use recursion). |
| Step 3 | Sonucu `return` ile döndür. | Return the result with `return`. |
| Step 4 | `main` içinde n'i `scanf` ile oku ve `faktoriyel(n)` sonucunu yazdır. | In `main`, read n with `scanf` and print the result of `factorial(n)`. |

### 12 · Finding the Maximum (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Maksimum Bulma | Finding the Maximum |
| Summary | İki sayı oku, maxBul fonksiyonu yaz. | Read two numbers, write a findMax function. |
| Task | "maxBul" fonksiyonu yaz; klavyeden iki tam sayı oku, büyüğünü yazdır. | Write a "findMax" function; read two whole numbers from the keyboard and print the larger one. |
| Expected output | `25` | `25` (same) |
| Concepts (for Koda) | fonksiyonlar, if-else, return mekanizması, scanf | functions, if-else, how return works, scanf |
| Step 1 | İki `int` parametre alan `maxBul` adlı bir fonksiyon tanımla. | Define a function called `findMax` that takes two `int` parameters. |
| Step 2 | `if-else` ile büyük olanı `return` et. | Use `if-else` to `return` the larger one. |
| Step 3 | `main` içinde iki sayıyı `scanf` ile oku ve `maxBul` sonucunu yazdır. | In `main`, read two numbers with `scanf` and print the result of `findMax`. |

### 13 · Prime Number Check (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Asal Sayı Kontrolü | Prime Number Check |
| Summary | Okunan sayı asal mı? | Is the number you read prime? |
| Task | Asal kontrolü yapan bir fonksiyon yaz; klavyeden bir tam sayı oku, "Asal" veya "Asal Degil" yazdır. | Write a function that checks for primes; read a whole number from the keyboard and print "Prime" or "Not Prime". |
| Expected output | `Asal` | `Prime` |
| Concepts (for Koda) | yardımcı fonksiyonlar, döngü ile bölünebilme kontrolü, boolean mantığı, scanf | helper functions, checking divisibility with a loop, boolean logic, scanf |
| Step 1 | Bir sayının asal olup olmadığını söyleyen bir fonksiyon tanımla. | Define a function that tells whether a number is prime. |
| Step 2 | 2'den başlayarak sayıyı bölen bir sayı olup olmadığını döngüyle kontrol et. | Starting from 2, use a loop to check whether any number divides it. |
| Step 3 | Bölen bulursan "asal değil", bulamazsan "asal" sonucunu döndür. | If you find a divisor, return "not prime"; if you don't, return "prime". |
| Step 4 | `main` içinde sayıyı `scanf` ile oku, fonksiyonu çağır; sonuca göre "Asal" ya da "Asal Degil" yazdır. | In `main`, read the number with `scanf`, call the function and print "Prime" or "Not Prime" depending on the result. |

### 14 · Exponentiation (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Üs Alma | Exponentiation |
| Summary | Taban ve üssü oku, üssü hesapla. | Read a base and an exponent, calculate the power. |
| Task | Taban ve üssü parametre alan, sonucu döndüren bir fonksiyon yaz; klavyeden taban ve üssü (tam sayı, üs ≥ 0) oku, sonucu yazdır. | Write a function that takes a base and an exponent and returns the result; read the base and the exponent (whole numbers, exponent ≥ 0) from the keyboard and print the result. |
| Expected output | `8` | `8` (same) |
| Concepts (for Koda) | fonksiyon argümanları, döngü ile hesaplama, scanf | function arguments, calculating with a loop, scanf |
| Step 1 | Taban ve üs parametrelerini alan bir fonksiyon tanımla. | Define a function that takes a base and an exponent as parameters. |
| Step 2 | Sonucu 1'den başlat; döngüde üs kadar kez tabanla çarp. | Start the result at 1; in a loop, multiply it by the base as many times as the exponent. |
| Step 3 | Sonucu döndür; `main` içinde taban ve üssü `scanf` ile okuyup sonucu yazdır. | Return the result; in `main`, read the base and the exponent with `scanf` and print the result. |

### 15 · Protein Goal (Zor)

| | Türkçe | English |
|---|---|---|
| Title | Protein Hedefi | Protein Goal |
| Summary | Kilo ve katsayıyı oku, protein hesapla. | Read weight and factor, calculate protein. |
| Task | Kilo ve kilo başına gramı alıp çarpan bir fonksiyon yaz; klavyeden kilo ve katsayıyı (ondalıklı olabilir) oku, günlük protein ihtiyacını ondalıksız yazdır (örneğin 70 ve 2.0 için 140). | Write a function that multiplies the body weight by the grams per kilo; read the weight and the factor (they may have decimals) from the keyboard and print the daily protein without decimals (for 70 and 2.0: 140). |
| Expected output | `140` | `140` (same) |
| Concepts (for Koda) | fonksiyon parametreleri, float, return, scanf | function parameters, float, return, scanf |
| Step 1 | Kilo ve kilo başına gram değerlerini parametre olarak alan bir fonksiyon tanımla. | Define a function that takes the body weight and the grams per kilo as parameters. |
| Step 2 | İkisini çarpıp sonucu döndür. | Multiply the two and return the result. |
| Step 3 | `main` içinde kilo ve katsayıyı `scanf` ile oku ve fonksiyonu çağır. | In `main`, read the weight and the factor with `scanf` and call the function. |
| Step 4 | Sonucu ondalıksız yazdır — örneğin 70 ve 2.0 için `140`. | Print the result without decimals — for 70 and 2.0, `140`. |

## Chapter 4: Arrays

### 16 · Finding the Largest Element (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | En Büyük Elemanı Bulma | Finding the Largest Element |
| Summary | 5 sayı oku, en büyüğünü bul. | Read 5 numbers, find the largest. |
| Task | Klavyeden 5 tam sayı oku, bir diziye koy ve en büyüğünü yazdır. | Read 5 whole numbers from the keyboard, put them in an array and print the largest. |
| Expected output | `89` | `89` (same) |
| Concepts (for Koda) | dizilerde gezinme, maksimum değer bulma algoritması, scanf | walking through arrays, the maximum-value algorithm, scanf |
| Step 1 | 5 elemanlı bir dizi tanımla ve elemanları döngüde `scanf` ile oku. | Declare an array of 5 elements and read the elements with `scanf` in a loop. |
| Step 2 | En büyük değeri tutacak değişkeni dizinin ilk elemanıyla başlat. | Start the variable that holds the largest value with the first element of the array. |
| Step 3 | Diziyi döngüyle gez; daha büyük bir eleman görürsen değişkeni güncelle. | Walk through the array with a loop; when you see a larger element, update the variable. |
| Step 4 | Sonucu yazdır. | Print the result. |

### 17 · Searching an Array (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Dizide Eleman Arama | Searching an Array |
| Summary | 5 sayı ve aranan sayıyı oku, indeksini bul. | Read 5 numbers and a target, find its index. |
| Task | Klavyeden 5 farklı tam sayı, ardından aranacak sayıyı oku. Aranan sayı dizinin hangi indeksindeyse "Bulundu: indeks" yazdır (aranan sayı dizide mutlaka var). | Read 5 different whole numbers from the keyboard, then the number to search for. Print the index where it is as "Found: index" (the number is always in the array). |
| Expected output | `Bulundu: 2` | `Found: 2` |
| Concepts (for Koda) | diziler, lineer arama (linear search), break deyimi, scanf | arrays, linear search, the break statement, scanf |
| Step 1 | 5 elemanlı bir dizi tanımla; elemanları ve aranacak sayıyı `scanf` ile oku. | Declare an array of 5 elements; read the elements and the number to search for with `scanf`. |
| Step 2 | Diziyi döngüyle gez ve her elemanı aranan sayıyla karşılaştır. | Walk through the array with a loop and compare each element with the number you are looking for. |
| Step 3 | Bulduğunda indeksi `Bulundu: indeks` biçiminde yazdır ve döngüden çık (`break`). | When you find it, print the index as `Found: index` and leave the loop (`break`). |

### 18 · Sorting an Array (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Dizi Sıralama | Sorting an Array |
| Summary | 5 sayı oku, sırala. | Read 5 numbers and sort them. |
| Task | Klavyeden 5 tam sayı oku, küçükten büyüğe sırala ve aralarında boşluk bırakarak yazdır. | Read 5 whole numbers from the keyboard, sort them from smallest to largest and print them separated by spaces. |
| Expected output | `1 2 3 5 8 ` | `1 2 3 5 8 ` (same) |
| Concepts (for Koda) | diziler, iç içe döngüler, Bubble Sort mantığı, scanf | arrays, nested loops, the idea of Bubble Sort, scanf |
| Step 1 | 5 elemanlı bir dizi tanımla ve elemanları `scanf` ile oku. | Declare an array of 5 elements and read the elements with `scanf`. |
| Step 2 | İç içe iki döngü kur (Bubble Sort). | Set up two nested loops (Bubble Sort). |
| Step 3 | Yan yana iki eleman yanlış sıradaysa yerlerini değiştir. | If two neighbouring elements are in the wrong order, swap them. |
| Step 4 | Sıralanmış diziyi elemanlar arasında boşlukla yazdır. | Print the sorted array with a space between the elements. |

### 19 · Reversing a String (Orta)

| | Türkçe | English |
|---|---|---|
| Title | String Ters Çevirme | Reversing a String |
| Summary | Kelimeyi oku, tersine çevir. | Read a word and reverse it. |
| Task | Klavyeden bir metin oku (tek kelime, boşluksuz, en fazla 50 karakter), tersine çevir ve yazdır. | Read a text from the keyboard (one word, no spaces, at most 50 characters), reverse it and print it. |
| Expected output | `nraeLdoK` | `nraeLdoK` (same) |
| Concepts (for Koda) | char array, string.h, indeks manipülasyonu, scanf | char arrays, string.h, working with indexes, scanf |
| Step 1 | Metni bir `char` dizisine `scanf("%s", ...)` ile oku. | Read the text into a `char` array with `scanf("%s", ...)`. |
| Step 2 | Metnin uzunluğunu bul (`strlen`). | Find the length of the text (`strlen`). |
| Step 3 | Son karakterden ilk karaktere doğru giden bir döngü kur. | Set up a loop that goes from the last character to the first. |
| Step 4 | Karakterleri bu sırayla yazdır ve sonda satır sonu ekle. | Print the characters in that order and add a newline at the end. |

### 20 · Chess Pawn Promotion (Zor)

| | Türkçe | English |
|---|---|---|
| Title | Satranç Piyon Terfisi | Chess Pawn Promotion |
| Summary | 8 kareyi oku; piyon son karede mi? | Read 8 squares; is the pawn on the last one? |
| Task | Klavyeden 8 tam sayı (0 ya da 1) oku: piyonun bulunduğu kare 1, diğerleri 0. Piyon son karedeyse (indeks 7) "Terfi", değilse "Devam" yazdır. | Read 8 whole numbers (0 or 1) from the keyboard: the square with the pawn is 1, the others 0. If the pawn is on the last square (index 7), print "Promote", otherwise "Continue". |
| Expected output | `Terfi` | `Promote` |
| Concepts (for Koda) | diziler, indeks kontrolü, koşullu ifadeler, scanf | arrays, checking an index, conditional expressions, scanf |
| Step 1 | 8 elemanlı bir dizi tanımla ve elemanları `scanf` ile oku. | Declare an array of 8 elements and read the elements with `scanf`. |
| Step 2 | 7. indeksteki değeri kontrol et. | Check the value at index 7. |
| Step 3 | Piyon oradaysa (değer 1) "Terfi", değilse "Devam" yazdır. | If the pawn is there (value 1), print "Promote", otherwise "Continue". |

## Chapter 5: Pointers

### 21 · Updating a Value through a Pointer (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Pointer Değerini Güncelleme | Updating a Value through a Pointer |
| Summary | Yeni değeri oku, pointer ile değişkene yaz. | Read a new value and set the variable through a pointer. |
| Task | Bir int değişkene 50 ata. Klavyeden yeni bir değer oku ve bu değeri değişkene pointer aracılığıyla yaz (*ptr). Değişkenin son değerini yazdır. | Give an int variable the value 50. Read a new value from the keyboard and write it into the variable through a pointer (*ptr). Print the final value of the variable. |
| Expected output | `100` | `100` (same) |
| Concepts (for Koda) | pointer ile atama (*ptr = x), bellek manipülasyonu, scanf | assigning through a pointer (*ptr = x), working with memory, scanf |
| Step 1 | Bir `int` değişken tanımla ve 50 değerini ver. | Declare an `int` variable and give it the value 50. |
| Step 2 | Bu değişkenin adresini tutan bir pointer tanımla (`&`). | Declare a pointer that holds the address of this variable (`&`). |
| Step 3 | Klavyeden yeni değeri `scanf` ile oku ve pointer üzerinden değişkene yaz (`*ptr`). | Read the new value with `scanf` and write it into the variable through the pointer (`*ptr`). |
| Step 4 | Değişkenin değerini yazdır. | Print the value of the variable. |

### 22 · Printing Character by Character (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Karakter Karakter Yazdırma | Printing Character by Character |
| Summary | Kelimeyi oku, char pointer ile yazdır. | Read a word and print it with a char pointer. |
| Task | Klavyeden bir metin oku (tek kelime, boşluksuz, en fazla 50 karakter) ve char pointer + döngü ile \0'a kadar karakter karakter yazdır. | Read a text from the keyboard (one word, no spaces, at most 50 characters) and print it character by character with a char pointer and a loop, up to \0. |
| Expected output | `Programlama` | `Programlama` (same) |
| Concepts (for Koda) | char pointer, null terminator (\0), scanf | char pointers, the null terminator (\0), scanf |
| Step 1 | Metni bir `char` dizisine `scanf("%s", ...)` ile oku ve başını gösteren bir `char` pointer tanımla. | Read the text into a `char` array with `scanf("%s", ...)` and declare a `char` pointer to its start. |
| Step 2 | Pointer'ın gösterdiği karakter `'\0'` olana kadar dönen bir döngü kur. | Set up a loop that runs until the character the pointer points to is `'\0'`. |
| Step 3 | Her adımda karakteri yazdır ve pointer'ı bir ilerlet. | In each step, print the character and move the pointer forward by one. |
| Step 4 | Sonda satır sonu yazdır. | Print a newline at the end. |

### 23 · Array Sum with a Pointer (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Pointer ile Dizi Toplamı | Array Sum with a Pointer |
| Summary | 5 sayı oku, toplamını pointer ile hesapla. | Read 5 numbers and sum them using a pointer. |
| Task | Klavyeden 5 tam sayı oku, bir diziye koy ve toplamını sadece pointer aritmetiğiyle (ptr++) hesapla. | Read 5 whole numbers from the keyboard, put them in an array and calculate their sum using only pointer arithmetic (ptr++). |
| Expected output | `15` | `15` (same) |
| Concepts (for Koda) | pointer aritmetiği, diziler ve pointer ilişkisi, scanf | pointer arithmetic, how arrays and pointers relate, scanf |
| Step 1 | 5 elemanlı bir dizi tanımla, elemanları `scanf` ile oku ve ilk elemanını gösteren bir pointer oluştur. | Declare an array of 5 elements, read the elements with `scanf` and create a pointer to its first element. |
| Step 2 | Toplamı 0'dan başlat. | Start the sum at 0. |
| Step 3 | Döngüde pointer'ın gösterdiği değeri topla ve pointer'ı ilerlet (`ptr++`). | In a loop, add the value the pointer points to and move the pointer forward (`ptr++`). |
| Step 4 | Toplamı yazdır. | Print the sum. |

### 24 · String Length with a Pointer (Orta)

| | Türkçe | English |
|---|---|---|
| Title | Pointer ile String Uzunluğu | String Length with a Pointer |
| Summary | Kelimeyi oku, uzunluğunu pointer ile bul. | Read a word and find its length with a pointer. |
| Task | Klavyeden bir metin oku (tek kelime, boşluksuz, en fazla 50 karakter) ve uzunluğunu strlen kullanmadan pointer ile hesapla. | Read a text from the keyboard (one word, no spaces, at most 50 characters) and calculate its length with a pointer, without strlen. |
| Expected output | `8` | `8` (same) |
| Concepts (for Koda) | pointer aritmetiği, string döngüleri, scanf | pointer arithmetic, looping over strings, scanf |
| Step 1 | Metni bir `char` dizisine `scanf("%s", ...)` ile oku ve başını gösteren bir `char` pointer tanımla. | Read the text into a `char` array with `scanf("%s", ...)` and declare a `char` pointer to its start. |
| Step 2 | Bir sayaç değişkenini 0'dan başlat. | Start a counter variable at 0. |
| Step 3 | `'\0'` karakterine ulaşana kadar pointer'ı ilerlet ve sayacı artır. | Move the pointer forward and increase the counter until you reach the `'\0'` character. |
| Step 4 | Sayacı yazdır. | Print the counter. |

### 25 · Swapping with Pointers (Zor)

| | Türkçe | English |
|---|---|---|
| Title | Pointer ile Yer Değiştirme | Swapping with Pointers |
| Summary | a ve b'yi oku, pointer ile swap et. | Read a and b and swap them using pointers. |
| Task | Pointer kullanan bir swap fonksiyonu yaz; klavyeden a ve b'yi (tam sayı) oku, swap ile yer değiştir; önce a sonra boşluk b yazdır. | Write a swap function that uses pointers; read a and b (whole numbers) from the keyboard, swap them with it, then print a, a space and b. |
| Expected output | `20 10` | `20 10` (same) |
| Concepts (for Koda) | pointer (*), adres operatörü (&), pass by reference, scanf | pointers (*), the address operator (&), pass by reference, scanf |
| Step 1 | İki `int` pointer parametresi alan bir `swap` fonksiyonu tanımla. | Define a `swap` function that takes two `int` pointer parameters. |
| Step 2 | Fonksiyonda geçici bir değişken kullanarak iki değerin yerini değiştir. | In the function, swap the two values using a temporary variable. |
| Step 3 | `main` içinde a ve b'yi `scanf` ile oku ve `swap` fonksiyonuna adreslerini (`&a`, `&b`) gönder. | In `main`, read a and b with `scanf` and pass their addresses (`&a`, `&b`) to `swap`. |
| Step 4 | a ve b'yi aralarında bir boşlukla yazdır. | Print a and b with one space between them. |

## Chapter 6: Structs and Files

### 26 · Student Grade Record (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Öğrenci Not Kaydı | Student Grade Record |
| Summary | Ad, yaş ve notu oku; Ogrenci struct ile yazdır. | Read name, age and grade; print them with a Student struct. |
| Task | "Ogrenci" struct: ad, yaş, not. Klavyeden ad (tek kelime), yaş ve notu oku, struct'a kaydet ve "Ad: Ali, Not: 85.50" biçiminde yazdır. | "Student" struct: name, age, grade. Read the name (one word), age and grade from the keyboard, store them in the struct and print "Name: Ali, Grade: 85.50". |
| Expected output | `Ad: Ali, Not: 85.50` | `Name: Ali, Grade: 85.50` |
| Concepts (for Koda) | struct, typedef, nokta operatörü (.), scanf | struct, typedef, the dot operator (.), scanf |
| Step 1 | Ad, yaş ve not alanları olan `Ogrenci` adlı bir `struct` tanımla. | Define a `struct` called `Student` with name, age and grade fields. |
| Step 2 | Klavyeden ad, yaş ve notu `scanf` ile okuyup struct değişkenine kaydet. | Read the name, age and grade with `scanf` and store them in a struct variable. |
| Step 3 | Alanlara nokta operatörüyle (`.`) eriş. | Access the fields with the dot operator (`.`). |
| Step 4 | `Ad: Ali, Not: 85.50` biçiminde yazdır — not için `%.2f` kullan. | Print it as `Name: Ali, Grade: 85.50` — use `%.2f` for the grade. |

### 27 · Workout Log (Kolay)

| | Türkçe | English |
|---|---|---|
| Title | Antrenman Kaydı | Workout Log |
| Summary | Set ve tekrarı oku, Antrenman struct ile yazdır. | Read sets and reps, print them with a Workout struct. |
| Task | "Antrenman" struct: hareket, set, tekrar. Hareket "Bench Press" olsun; klavyeden set ve tekrar sayısını oku ve "Hareket: Bench Press, Set: 4, Tekrar: 10" biçiminde yazdır. | "Workout" struct: exercise, sets, reps. Let the exercise be "Bench Press"; read the sets and reps from the keyboard and print "Exercise: Bench Press, Sets: 4, Reps: 10". |
| Expected output | `Hareket: Bench Press, Set: 4, Tekrar: 10` | `Exercise: Bench Press, Sets: 4, Reps: 10` |
| Concepts (for Koda) | struct, strcpy, scanf | struct, strcpy, scanf |
| Step 1 | Hareket (metin), set ve tekrar alanları olan `Antrenman` adlı bir `struct` tanımla. | Define a `struct` called `Workout` with exercise (text), sets and reps fields. |
| Step 2 | Bir değişken oluştur; metni `strcpy` ile doldur, set ve tekrarı `scanf` ile oku. | Create a variable; fill in the text with `strcpy` and read the sets and reps with `scanf`. |
| Step 3 | `Hareket: Bench Press, Set: 4, Tekrar: 10` biçiminde yazdır. | Print it as `Exercise: Bench Press, Sets: 4, Reps: 10`. |

### 28 · Distance between Two Points (Orta)

| | Türkçe | English |
|---|---|---|
| Title | İki Nokta Arası Mesafe | Distance between Two Points |
| Summary | İki noktayı oku, aradaki mesafeyi hesapla. | Read two points and calculate the distance. |
| Task | "Nokta" struct ile iki nokta arasındaki mesafeyi hesapla: klavyeden x1 y1 x2 y2 (tam sayı) oku, mesafeyi iki ondalık basamakla yazdır. | Calculate the distance between two points with a "Point" struct: read x1 y1 x2 y2 (whole numbers) from the keyboard and print the distance with two decimal places. |
| Expected output | `5.00` | `5.00` (same) |
| Concepts (for Koda) | math.h (sqrt, pow), struct, fonksiyon argümanı, scanf | math.h (sqrt, pow), struct, function arguments, scanf |
| Step 1 | x ve y alanları olan `Nokta` adlı bir `struct` tanımla. | Define a `struct` called `Point` with x and y fields. |
| Step 2 | İki noktanın koordinatlarını (`x1 y1 x2 y2`) `scanf` ile okuyup iki nokta oluştur. | Read the coordinates of the two points (`x1 y1 x2 y2`) with `scanf` and create two points. |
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
| Task | "veri.txt" dosyasını oku (içinde tek bir kelime var) ve o kelimeyi ekrana yazdır. Dosyanın içeriği her testte farklıdır; örneğin içinde "KodLearn" varsa "KodLearn" yazdır. | Read the file "veri.txt" (it holds one word) and print that word. The file is different in every test; for example, if it holds "KodLearn", print "KodLearn". |
| Expected output | `KodLearn` | `KodLearn` (same) |
| Concepts (for Koda) | fopen, fscanf, fclose, r modu | fopen, fscanf, fclose, the r mode |
| Step 1 | "veri.txt" dosyasını okuma modunda (`"r"`) aç. | Open the file "veri.txt" in read mode (`"r"`). |
| Step 2 | Dosya açılamadıysa (`NULL`) bir hata mesajı yazdırıp programı bitir. | If the file couldn't be opened (`NULL`), print an error message and end the program. |
| Step 3 | Dosyadaki kelimeyi `fscanf` ile bir `char` dizisine oku. | Read the word in the file into a `char` array with `fscanf`. |
| Step 4 | Dosyayı kapat ve okuduğun kelimeyi yazdır. | Close the file and print the word you read. |

---

**Total:** 30 problems, 111 steps, 6 chapters, 36 topics.
