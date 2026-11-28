# Lessons — Türkçe ↔ English (review)

**Status:** draft by Claude, waiting for Yusuf's review · **Plan:** `docs/lessons-plan.md` (decision 4)

Source: `content/lessons/en/*.json`, generated into this file by `node content/generate.mjs`.

---

## ch1-t1 · C Dilini Tanıyalım

### 1. C nedir? → What is C?

| Türkçe | English |
|---|---|
| C bir programlama dilidir. 1972'de Bell Labs'te **Dennis Ritchie** tarafından geliştirildi.<br><br>C hızlıdır ve bilgisayarın donanımına yakındır. Bu yüzden işletim sistemleri (örneğin Linux), oyun motorları ve çamaşır makinesi gibi cihazlardaki küçük bilgisayarlar çoğunlukla C ile yazılır. | C is a programming language. It was created in 1972 by **Dennis Ritchie** at Bell Labs.<br><br>C is fast and close to the computer's hardware. That's why operating systems (such as Linux), game engines and the small computers inside devices like washing machines are often written in C. |
| *Simpler:* C, bilgisayara ne yapacağını söylediğimiz bir dildir. Hızlıdır; telefonlarda, oyunlarda ve ev aletlerinde çalışan programlar çoğu zaman C ile yazılır. | *Simpler:* C is a language for telling a computer what to do. It is fast, so programs in phones, games and home appliances are often written in C. |

### 2. Neden C öğrenmeli? → Why learn C?

| Türkçe | English |
|---|---|
| - Bilgisayarın belleği nasıl kullandığını adım adım görürsün.<br>- C++, Java ve Python gibi birçok dil C'den etkilenmiştir; C'yi bilen onları daha kolay öğrenir.<br>- Küçük ve sade bir dildir: az kural, çok pratik. | - You see, step by step, how a computer uses its memory.<br>- Many languages, such as C++, Java and Python, were influenced by C; knowing C makes them easier to learn.<br>- It's a small, simple language: few rules, lots of practice. |

### 3. İlk programın → Your first program

| Türkçe | English |
|---|---|
| Çoğu programcı yeni bir dile ekrana bir selam yazdırarak başlar. C'de bu program şöyle görünür: | Most programmers start a new language by printing a greeting. In C, that program looks like this: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Merhaba Dunya!\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Hello World!\n");<br>    return 0;<br>}</pre> |
| Program çalışınca ekranda `Merhaba Dunya!` yazar. **Çalıştır**'a basıp dene; istersen metni değiştirip tekrar çalıştır. | When the program runs, it prints `Hello World!` on the screen. Press **Run** to try it; change the text and run it again if you like. |

### 4. Satır satır → Line by line

| Türkçe | English |
|---|---|
| <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Merhaba Dunya!\n");<br>    return 0;<br>}</pre> | <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Hello World!\n");<br>    return 0;<br>}</pre> |
| - `#include <stdio.h>`: ekrana yazmak için gereken araçları (`printf` gibi) programa ekler.<br>- `int main()`: programın başladığı yer. Her C programında bir `main` vardır.<br>- `printf("...")`: tırnak içindeki metni ekrana yazar. `\n` satır sonu demektir.<br>- `return 0;`: programın sorunsuz bittiğini söyler.<br>- `{ }` süslü parantezler bir bloğun başını ve sonunu gösterir; `;` her komutun sonuna gelir. | - `#include <stdio.h>`: adds the tools for printing (such as `printf`) to the program.<br>- `int main()`: where the program starts. Every C program has a `main`.<br>- `printf("...")`: prints the text in quotes. `\n` means a new line.<br>- `return 0;`: says the program finished without problems.<br>- Curly braces `{ }` mark the start and end of a block; `;` ends every statement. |
| *Quiz:* `printf` içindeki `\n` ne yapar?<br>✅ Yeni bir satıra geçer. — `\n` "satır sonu" karakteridir; sonra yazılanlar bir alt satırda başlar.<br>◻️ Ekrana ters bölü ve n harfi yazar. — Ters bölü bir kaçış işaretidir: `\n` iki harf değil, tek bir özel karakterdir.<br>◻️ Programı bitirir. — Programı bitiren `return 0;` satırıdır; `\n` sadece satır atlar. | *Quiz:* What does `\n` do inside `printf`?<br>✅ It moves to a new line. — `\n` is the "newline" character; whatever is printed next starts on the line below.<br>◻️ It prints a backslash and the letter n. — The backslash is an escape sign: `\n` isn't two letters but one special character.<br>◻️ It ends the program. — `return 0;` ends the program; `\n` only starts a new line. |

### 5. Önce düşün → Think first

| Türkçe | English |
|---|---|
| Çalıştırmadan önce düşün: iki `printf` arka arkaya ne yazar? | Think before running it: what do two `printf` calls in a row print? |
| *Predict:* `C ogreniyorum`<br>Options: C<br>ogreniyorum · C ogreniyorum · Cogreniyorum<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("C ");<br>    printf("ogreniyorum\n");<br>    return 0;<br>}</pre> | *Predict:* `C is fun`<br>Options: C<br>is fun · C is fun · Cis fun<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("C ");<br>    printf("is fun\n");<br>    return 0;<br>}</pre> |

### 6. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| Şimdi küçük bir değişiklik yap. Sadece tırnak içindeki metni değiştirmen yeterli. | Now make one small change. You only need to change the text in quotes. |
| *Challenge:* Programı, ekrana Merhaba KodLearn! yazacak şekilde değiştir.<br>Expected: `Merhaba KodLearn!`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Merhaba Dunya!\n");<br>    return 0;<br>}</pre> | *Challenge:* Change the program so it prints Hello KodLearn!.<br>Expected: `Hello KodLearn!`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Hello World!\n");<br>    return 0;<br>}</pre> |

### 7. Eksik parçalar → Missing pieces

| Türkçe | English |
|---|---|
| Eksik iki parçayı yaz, sonra **Kontrol et**'e bas. | Write the two missing parts, then press **Check**. |
| *Fill the gap:* `stdio.h`, `printf`<br>Hints: İlk boşluk, ekrana yazma araçlarını getiren kütüphanenin adı. · İkinci boşluk, ekrana metin yazan fonksiyon.<pre>#include &lt;___><br><br>int main() {<br>    ___("Merhaba!\n");<br>    return 0;<br>}</pre> | *Fill the gap:* `stdio.h`, `printf`<br>Hints: The first gap is the name of the library that brings the printing tools. · The second gap is the function that prints text.<pre>#include &lt;___><br><br>int main() {<br>    ___("Hello!\n");<br>    return 0;<br>}</pre> |

### 8. Bir şey eksik → Something is missing

| Türkçe | English |
|---|---|
| Bu program derlenmiyor. Hangi satırda bir şey eksik? | This program doesn't compile. Which line is missing something? |
| *Spot the bug:* line 4 — 4. satırın sonunda `;` eksik. C'de her komut noktalı virgülle biter.<br>line 1: Bu satır doğru: `stdio.h` eklenmiş.<br>line 3: `main` doğru yazılmış; süslü parantez de açılmış.<br>line 5: `return 0;` doğru, sonunda `;` var.<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Merhaba Dunya!\n")<br>    return 0;<br>}</pre> | *Spot the bug:* line 4 — Line 4 is missing a `;` at the end. In C every statement ends with a semicolon.<br>line 1: This line is fine: `stdio.h` is included.<br>line 3: `main` is written correctly, and the curly brace is opened.<br>line 5: `return 0;` is fine; it ends with `;`.<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Hello World!\n")<br>    return 0;<br>}</pre> |

### 9. Kod nasıl çalışır? → How does code run?

| Türkçe | English |
|---|---|
| Bilgisayar C kodunu doğrudan anlamaz. [[compiler\|Derleyici]] denen bir program (örneğin `gcc`) kodunu bilgisayarın anladığı makine koduna çevirir; sonra bu kod çalışır.<br><br>KodLearn bunu senin için yapar: editörde **Çalıştır**'a bastığında kodun derlenir ve çalıştırılır. Bir yazım hatası varsa derleyici hangi satırda olduğunu söyler. | A computer doesn't understand C code directly. A program called a [[compiler\|compiler]] (for example `gcc`) translates your code into machine code the computer understands; then that code runs.<br><br>KodLearn does this for you: when you press **Run** in the editor, your code is compiled and run. If there's a typo, the compiler tells you which line it's on. |
| *Simpler:* Sen C ile yazarsın, bilgisayar başka bir dil konuşur. **Derleyici** bir çevirmen gibidir: senin kodunu bilgisayarın diline çevirir. | *Simpler:* You write in C, but the computer speaks another language. A **compiler** is like a translator: it turns your code into the computer's language. |
| *In your own words:* **Derleyici** ne iş yapar? Bir arkadaşına anlatır gibi bir iki cümleyle yaz. | *In your own words:* What does a **compiler** do? Write one or two sentences, as if explaining it to a friend. |

### 10. Özet → Summary

| Türkçe | English |
|---|---|
| - C, hızlı ve donanıma yakın bir programlama dilidir.<br>- Her C programı [[main\|main]] fonksiyonundan başlar.<br>- `printf` ekrana yazar, `\n` yeni satıra geçer.<br>- Derleyici kodu çalıştırılabilir hâle getirir.<br><br>Sıradaki adım: ilk problemi çözerek kendi `printf` satırını yaz. | - C is a fast programming language that is close to the hardware.<br>- Every C program starts in the `main` function.<br>- `printf` prints to the screen, and `\n` moves to a new line.<br>- A compiler turns code into something that can run.<br><br>Next step: solve the first problem by writing your own `printf` line. |

---

## ch1-t2 · C Anahtar Kelimeler ve Tanımlayıcılar

### 1. C'nin ayrılmış kelimeleri → C's reserved words

| Türkçe | English |
|---|---|
| C bazı kelimeleri kendine ayırmıştır. Bunlara [[keyword\|anahtar kelime]] (keyword) denir. Her birinin sabit bir anlamı vardır; onları başka bir şeyin adı olarak kullanamazsın.<br><br>Bugüne kadar gördüğün `int` ve `return` birer anahtar kelimedir. | C keeps some words for itself. They are called [[keyword\|keywords]]. Each has a fixed meaning, so you can't use it as the name of something else.<br><br>`int` and `return`, which you've already seen, are keywords. |

### 2. Sık gördüğün anahtar kelimeler → Keywords you see often

| Türkçe | English |
|---|---|
| <pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayi = 7;<br>    if (sayi > 5) {<br>        printf("Buyuk\n");<br>    } else {<br>        printf("Kucuk\n");<br>    }<br>    return 0;<br>}</pre> | <pre>#include &lt;stdio.h><br><br>int main() {<br>    int number = 7;<br>    if (number > 5) {<br>        printf("Big\n");<br>    } else {<br>        printf("Small\n");<br>    }<br>    return 0;<br>}</pre> |
| - `int`, `float`, `char`: veri tipleri.<br>- `if`, `else`: karar verme.<br>- `for`, `while`: tekrar (döngü).<br>- `return`: fonksiyondan çıkıp bir değer döndürme.<br><br>Editör anahtar kelimeleri farklı renkte gösterir; bu, onları tanımana yardım eder. | - `int`, `float`, `char`: data types.<br>- `if`, `else`: making decisions.<br>- `for`, `while`: repeating (loops).<br>- `return`: leaving a function and giving back a value.<br><br>The editor shows keywords in a different color, which helps you spot them. |

### 3. Tanımlayıcı nedir? → What is an identifier?

| Türkçe | English |
|---|---|
| Senin verdiğin isimlere [[identifier\|tanımlayıcı]] (identifier) denir: değişkenlerin, fonksiyonların adları.<br><br>Aşağıdaki programda `yas`, `boy` ve `main` birer tanımlayıcıdır. | The names you choose are called [[identifier\|identifiers]]: the names of variables and functions.<br><br>In the program below, `age`, `height` and `main` are identifiers. |
| <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    float boy = 1.75;<br>    printf("%d %.2f\n", yas, boy);<br>    return 0;<br>}</pre> | <pre>#include &lt;stdio.h><br><br>int main() {<br>    int age = 20;<br>    float height = 1.75;<br>    printf("%d %.2f\n", age, height);<br>    return 0;<br>}</pre> |

### 4. İsim verme kuralları → Naming rules

| Türkçe | English |
|---|---|
| - Harfle ya da alt çizgiyle (`_`) başlar, rakamla başlamaz.<br>- Harf, rakam ve `_` içerebilir; boşluk içeremez.<br>- Bir anahtar kelime olamaz (`int` adında bir değişken olmaz).<br>- Büyük ve küçük harf farklıdır: `sayi` ile `Sayi` iki ayrı isimdir.<br>- Türkçe karakterleri (ç, ğ, ı, ö, ş, ü) kullanma; `ogrenci` gibi yaz. | - Starts with a letter or an underscore (`_`), never with a digit.<br>- May contain letters, digits and `_`, but no spaces.<br>- Can't be a keyword (there's no variable called `int`).<br>- Upper and lower case are different: `number` and `Number` are two different names.<br>- Use plain English letters only: no accents such as é or ü. |
| *Quiz:* Hangisi geçerli bir tanımlayıcıdır?<br>✅ `ogrenci_sayisi` — Harfle başlıyor; yalnızca harf ve `_` içeriyor.<br>◻️ `2sayi` — Tanımlayıcılar rakamla başlayamaz.<br>◻️ `int` — `int` bir anahtar kelime; isim olarak kullanılamaz.<br>◻️ `toplam puan` — İsimde boşluk olamaz; `toplam_puan` yazabilirsin. | *Quiz:* Which one is a valid identifier?<br>✅ `student_count` — It starts with a letter and contains only letters and `_`.<br>◻️ `2number` — Identifiers can't start with a digit.<br>◻️ `int` — `int` is a keyword; it can't be used as a name.<br>◻️ `total score` — A name can't contain a space; you could write `total_score`. |

### 5. Büyük harf, küçük harf → Upper and lower case

| Türkçe | English |
|---|---|
| C, harflerin büyük ya da küçük olmasını önemser. Çalıştırmadan önce tahmin et: | C cares whether a letter is upper or lower case. Guess before you run it: |
| *Predict:* `1 2`<br>Options: 1 1 · 1 2 · 2 2<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayi = 1;<br>    int Sayi = 2;<br>    printf("%d %d\n", sayi, Sayi);<br>    return 0;<br>}</pre> | *Predict:* `1 2`<br>Options: 1 1 · 1 2 · 2 2<pre>#include &lt;stdio.h><br><br>int main() {<br>    int number = 1;<br>    int Number = 2;<br>    printf("%d %d\n", number, Number);<br>    return 0;<br>}</pre> |

### 6. Bir isim yanlış → One name is wrong

| Türkçe | English |
|---|---|
| Bu program derlenmiyor. Sorun hangi satırda? | This program doesn't compile. Which line is the problem? |
| *Spot the bug:* line 5 — `float` bir anahtar kelime; değişken adı olarak kullanılamaz. Örneğin `int adet = 3;` yazabilirsin.<br>line 4: `yas` geçerli bir isim: harfle başlıyor.<br>line 6: Bu `printf` satırı doğru.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    int float = 3;<br>    printf("%d\n", yas);<br>    return 0;<br>}</pre> | *Spot the bug:* line 5 — `float` is a keyword, so it can't be a variable name. You could write `int count = 3;` instead.<br>line 4: `age` is a valid name: it starts with a letter.<br>line 6: This `printf` line is fine.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int age = 20;<br>    int float = 3;<br>    printf("%d\n", age);<br>    return 0;<br>}</pre> |

### 7. İyi isimler seç → Choose good names

| Türkçe | English |
|---|---|
| Kurallara uyan her isim çalışır, ama iyi bir isim kodu okumayı kolaylaştırır.<br><br>- `x` yerine `ogrenci_sayisi` ne tuttuğunu söyler.<br>- Çok kısa ya da çok uzun isimlerden kaçın.<br>- Bir yazım biçimi seç ve ona sadık kal: `toplam_puan` ya da `toplamPuan`. | Every name that follows the rules works, but a good name makes code easier to read.<br><br>- `student_count` says what it holds; `x` doesn't.<br>- Avoid names that are very short or very long.<br>- Pick one style and stick to it: `total_score` or `totalScore`. |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Anahtar kelimeler C'ye aittir: `int`, `if`, `return`…<br>- Tanımlayıcılar senin verdiğin isimlerdir.<br>- İsimler harf ya da `_` ile başlar, boşluk içermez, anahtar kelime olamaz.<br>- `sayi` ile `Sayi` farklıdır. | - Keywords belong to C: `int`, `if`, `return`…<br>- Identifiers are the names you choose.<br>- Names start with a letter or `_`, contain no spaces and can't be keywords.<br>- `number` and `Number` are different. |

---

## ch1-t3 · Değişkenler ve Sabitler

### 1. Değişken nedir? → What is a variable?

| Türkçe | English |
|---|---|
| Bir [[variable\|değişken]], bellekte bir değer tutan, adı olan bir kutudur. Bir değişkeni kullanmadan önce tanımlarsın: önce tipini, sonra adını, istersen bir ilk değer yazarsın.<br><br>`int yas = 20;` → tipi `int`, adı `yas`, değeri `20`. | A [[variable]] is a named box in memory that holds a value. You declare a variable before you use it: first its type, then its name, and, if you like, a starting value.<br><br>`int age = 20;` → type `int`, name `age`, value `20`. |
| *Simpler:* Değişken, üstünde isim yazan bir kutu gibidir. Kutunun içine bir sayı koyarsın; sonra o sayıyı ismiyle çağırırsın. | *Simpler:* A variable is like a box with a name written on it. You put a number in the box, and later you ask for that number by its name. |
| Bellekte nasıl göründüğüne bak. Her değişkenin bir adı, bir tipi, bir değeri ve bir [[address\|adresi]] vardır. Adres, kutunun [[memory\|bellekteki]] yeridir. | See what it looks like in memory. Every variable has a name, a type, a value and an [[address]]. The address is where the box is in [[memory]]. |
| *Step through:* 1) Bellekte `yas` adında 4 baytlık bir kutu açıldı ve içine 20 kondu. Kutunun adresi `0x10`.<br>2) Aynı kutuya 21 yazıldı. Kutu ve adres aynı kaldı; sadece içindeki değer değişti.<br>3) `printf` kutudaki değeri okudu ve yazdı.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    yas = 21;<br>    printf("%d\n", yas);<br>    return 0;<br>}</pre> | *Step through:* 1) A 4-byte box called `age` was made in memory, and 20 was put in it. The box's address is `0x10`.<br>2) 21 was written into the same box. The box and its address stayed the same; only the value inside changed.<br>3) `printf` read the value in the box and printed it.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int age = 20;<br>    age = 21;<br>    printf("%d\n", age);<br>    return 0;<br>}</pre> |
| *In your own words:* Değişken nedir? Kendi cümlenle, bir arkadaşına anlatır gibi yaz. | *In your own words:* What is a variable? Write it in your own words, as if explaining it to a friend. |

### 2. İlk değişkenin → Your first variable

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    printf("Yasim: %d\n", yas);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int age = 20;<br>    printf("My age: %d\n", age);<br>    return 0;<br>}</pre> |
| `%d`, `printf`'e "buraya bir tam sayı gelecek" der; virgülden sonraki `yas` o sayıyı verir. Değeri değiştirip tekrar çalıştır. | `%d` tells `printf` "a whole number goes here"; the `age` after the comma gives that number. Change the value and run it again. |

### 3. Değeri değiştirmek → Changing the value

| Türkçe | English |
|---|---|
| Bir değişkene `=` ile yeni bir değer verebilirsin; eski değer silinir. Tahmin et: | You can give a variable a new value with `=`; the old value is gone. Guess: |
| *Predict:* `25`<br>Options: 10 · 25 · 35<pre>#include &lt;stdio.h><br><br>int main() {<br>    int puan = 10;<br>    puan = 25;<br>    printf("%d\n", puan);<br>    return 0;<br>}</pre> | *Predict:* `25`<br>Options: 10 · 25 · 35<pre>#include &lt;stdio.h><br><br>int main() {<br>    int points = 10;<br>    points = 25;<br>    printf("%d\n", points);<br>    return 0;<br>}</pre> |

### 4. Kendisiyle güncellemek → Updating with itself

| Türkçe | English |
|---|---|
| `sayac = sayac + 2;` önce sağ tarafı hesaplar, sonra sonucu `sayac`'a yazar. Bu kez tahminini kendin yaz: | `counter = counter + 2;` first works out the right-hand side, then writes the result into `counter`. This time, type your guess yourself: |
| *Predict:* `10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayac = 3;<br>    sayac = sayac + 2;<br>    sayac = sayac * 2;<br>    printf("%d\n", sayac);<br>    return 0;<br>}</pre> | *Predict:* `10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int counter = 3;<br>    counter = counter + 2;<br>    counter = counter * 2;<br>    printf("%d\n", counter);<br>    return 0;<br>}</pre> |
| Şimdi adım adım izle: her satırda değişkenler nasıl değişiyor? | Now follow it step by step: how do the variables change on each line? |
| *Step through:* 1) `sayac` 3 değeriyle oluşturuldu.<br>2) Önce sağ taraf hesaplandı: 3 + 2 = 5. Sonuç `sayac`'a yazıldı.<br>3) 5 * 2 = 10. Eski değer silindi.<br>4) `printf`, `sayac`'ın şu anki değerini yazdı.<br>5) `return 0;` ile program bitti.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayac = 3;<br>    sayac = sayac + 2;<br>    sayac = sayac * 2;<br>    printf("%d\n", sayac);<br>    return 0;<br>}</pre> | *Step through:* 1) `counter` was created with the value 3.<br>2) First the right-hand side was worked out: 3 + 2 = 5. The result was written into `counter`.<br>3) 5 * 2 = 10. The old value is gone.<br>4) `printf` printed the current value of `counter`.<br>5) `return 0;` ended the program.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int counter = 3;<br>    counter = counter + 2;<br>    counter = counter * 2;<br>    printf("%d\n", counter);<br>    return 0;<br>}</pre> |

### 5. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `elma` değişkeninin değerini 8 yap; program `Elma: 8` yazsın.<br>Expected: `Elma: 8`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int elma = 3;<br>    printf("Elma: %d\n", elma);<br>    return 0;<br>}</pre> | *Challenge:* Set `apples` to 8, so the program prints `Apples: 8`.<br>Expected: `Apples: 8`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int apples = 3;<br>    printf("Apples: %d\n", apples);<br>    return 0;<br>}</pre> |

### 6. Sabitler → Constants

| Türkçe | English |
|---|---|
| Bazı değerler hiç değişmez: haftadaki gün sayısı, pi sayısı. Bunlar için [[constant\|sabit]] kullanırsın:<br><br>- `const int HAFTA = 7;` değiştirilemeyen bir değişken.<br>- `#define PI 3.14` derlemeden önce her `PI`'yi `3.14` ile değiştirir.<br><br>Sabit isimleri genelde BÜYÜK harfle yazılır; böylece kodda hemen fark edilir. | Some values never change: the number of days in a week, the number pi. For these you use a [[constant]]:<br><br>- `const int WEEK_DAYS = 7;` a variable that can't be changed.<br>- `#define PI 3.14` replaces every `PI` with `3.14` before compiling.<br><br>Constant names are usually written in CAPITALS, so they stand out in the code. |
| *Runnable:* <pre>#include &lt;stdio.h><br>#define PI 3.14<br><br>int main() {<br>    const int HAFTA = 7;<br>    printf("Bir haftada %d gun var.\n", HAFTA);<br>    printf("Pi yaklasik %.2f\n", PI);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br>#define PI 3.14<br><br>int main() {<br>    const int WEEK_DAYS = 7;<br>    printf("A week has %d days.\n", WEEK_DAYS);<br>    printf("Pi is about %.2f\n", PI);<br>    return 0;<br>}</pre> |

### 7. Bir sabit değişmez → A constant doesn't change

| Türkçe | English |
|---|---|
| Bu program derlenmiyor. Hangi satır bir kuralı bozuyor? | This program doesn't compile. Which line breaks a rule? |
| *Spot the bug:* line 6 — `max` bir `const`: değeri tanımlandıktan sonra değiştirilemez. Değişmesi gerekiyorsa `const` yazma.<br>line 4: `const` tanımı doğru; ilk değer burada verilir.<br>line 5: `sayi` sıradan bir değişken, sorun yok.<pre>#include &lt;stdio.h><br><br>int main() {<br>    const int max = 100;<br>    int sayi = 50;<br>    max = 200;<br>    printf("%d %d\n", max, sayi);<br>    return 0;<br>}</pre> | *Spot the bug:* line 6 — `max` is a `const`: its value can't change after it's declared. If it needs to change, don't write `const`.<br>line 4: The `const` declaration is fine; the starting value is given here.<br>line 5: `number` is an ordinary variable; no problem here.<pre>#include &lt;stdio.h><br><br>int main() {<br>    const int max = 100;<br>    int number = 50;<br>    max = 200;<br>    printf("%d %d\n", max, number);<br>    return 0;<br>}</pre> |

### 8. İlk değer vermezsen? → What if you give no starting value?

| Türkçe | English |
|---|---|
| *Quiz:* İlk değer vermeden tanımlanan bir yerel değişkenin (`int x;`) değeri nedir?<br>✅ Belirsizdir: içinde rastgele bir sayı olabilir. — C yerel değişkenleri kendiliğinden sıfırlamaz. Kullanmadan önce mutlaka bir değer ver.<br>◻️ Her zaman 0 olur. — Bazen 0 görünebilir, ama buna güvenemezsin.<br>◻️ Program derlenmez. — Genellikle derlenir; sorun çalışırken yanlış sonuç olarak çıkar. | *Quiz:* What is the value of a local variable declared without a starting value (`int x;`)?<br>✅ Undefined: it could hold any random number. — C doesn't set local variables to zero for you. Always give a value before you use one.<br>◻️ It's always 0. — Sometimes you may see 0, but you can't rely on it.<br>◻️ The program doesn't compile. — It usually compiles; the problem shows up as a wrong result while it runs. |

### 9. Özet → Summary

| Türkçe | English |
|---|---|
| - Değişken: tipi, adı ve değeri olan bir kutu (`int yas = 20;`).<br>- `=` yeni değer verir; `sayac = sayac + 1` kendini günceller.<br>- Sabitler değişmez: `const` ya da `#define`.<br>- Bir değişkeni kullanmadan önce mutlaka ilk değer ver. | - Variable: a box with a type, a name and a value (`int age = 20;`).<br>- `=` gives a new value; `counter = counter + 1` updates itself.<br>- Constants don't change: `const` or `#define`.<br>- Always give a variable a starting value before using it. |

---

## ch1-t4 · C Veri Tipleri

### 1. Neden tipler var? → Why are there types?

| Türkçe | English |
|---|---|
| Her değişkenin bir [[data-type\|tipi]] vardır. Tip, değişkenin ne tür bir değer tuttuğunu ve bellekte ne kadar yer kapladığını söyler: tam sayı mı, ondalıklı sayı mı, tek bir karakter mi? | Every variable has a [[data-type\|type]]. The type says what kind of value the variable holds and how much room it takes in memory: a whole number, a decimal number, or a single character? |

### 2. Temel tipler → The basic types

| Türkçe | English |
|---|---|
| - `int`: tam sayı (`42`, `-7`). `printf`'te `%d`.<br>- `float`: ondalıklı sayı (`1.75`). `printf`'te `%f`.<br>- `double`: daha hassas ondalıklı sayı. `printf`'te `%f`, `scanf`'te `%lf`.<br>- `char`: tek bir karakter, tek tırnakla (`'K'`). `printf`'te `%c`. | - `int`: a whole number (`42`, `-7`). `%d` in `printf`.<br>- `float`: a decimal number (`1.75`). `%f` in `printf`.<br>- `double`: a more precise decimal number. `%f` in `printf`, `%lf` in `scanf`.<br>- `char`: a single character, in single quotes (`'K'`). `%c` in `printf`. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    float boy = 1.75;<br>    char harf = 'K';<br>    printf("Yas: %d\n", yas);<br>    printf("Boy: %.2f\n", boy);<br>    printf("Harf: %c\n", harf);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int age = 20;<br>    float height = 1.75;<br>    char letter = 'K';<br>    printf("Age: %d\n", age);<br>    printf("Height: %.2f\n", height);<br>    printf("Letter: %c\n", letter);<br>    return 0;<br>}</pre> |

### 3. Tam sayı bölmesi → Whole-number division

| Türkçe | English |
|---|---|
| İki `int`'i böldüğünde sonuç da `int` olur: küsurat atılır. Tahmin et: | When you divide two `int`s, the result is an `int` too: the fraction is dropped. Guess: |
| *Predict:* `3`<br>Options: 3 · 3.5 · 4<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 7 / 2);<br>    return 0;<br>}</pre> | *Predict:* `3`<br>Options: 3 · 3.5 · 4<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 7 / 2);<br>    return 0;<br>}</pre> |

### 4. Ondalıklı bölme → Decimal division

| Türkçe | English |
|---|---|
| Sayılardan biri ondalıklıysa (`7.0`) bölme de ondalıklı yapılır. `%.1f` virgülden sonra bir basamak gösterir. Tahminini yaz: | If one of the numbers is a decimal (`7.0`), the division is done with decimals too. `%.1f` shows one digit after the point. Type your guess: |
| *Predict:* `3.5`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%.1f\n", 7.0 / 2);<br>    return 0;<br>}</pre> | *Predict:* `3.5`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%.1f\n", 7.0 / 2);<br>    return 0;<br>}</pre> |

### 5. Kaç bayt? → How many bytes?

| Türkçe | English |
|---|---|
| `sizeof` bir tipin bellekte kaç [[byte\|bayt]] kapladığını söyler. Sonuçlar bilgisayara göre değişebilir; çoğu bilgisayarda `int` 4 bayttır. | `sizeof` tells you how many [[byte\|bytes]] a type takes in memory. The results can differ between computers; on most, an `int` is 4 bytes. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("char:   %zu bayt\n", sizeof(char));<br>    printf("int:    %zu bayt\n", sizeof(int));<br>    printf("float:  %zu bayt\n", sizeof(float));<br>    printf("double: %zu bayt\n", sizeof(double));<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("char:   %zu bytes\n", sizeof(char));<br>    printf("int:    %zu bytes\n", sizeof(int));<br>    printf("float:  %zu bytes\n", sizeof(float));<br>    printf("double: %zu bytes\n", sizeof(double));<br>    return 0;<br>}</pre> |
| Şimdi bu kutuları bellekte yan yana gör. Her kutunun boyu tipine göre değişir. | Now see these boxes side by side in memory. Each box's size depends on its type. |
| *Step through:* 1) `harf` 1 bayt kaplar: adresi `0x10`.<br>2) `yas` 4 bayt kaplar. `0x11`'den değil `0x14`'ten başladı: bilgisayar `int`'leri 4'ün katı olan adreslere koymayı sever.<br>3) `boy` 8 bayt kaplar ve `0x18`'den başlar.<br>4) `sizeof` her kutunun boyunu verdi: 1, 4 ve 8 bayt.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char harf = 'K';<br>    int yas = 20;<br>    double boy = 1.75;<br>    printf("%zu %zu %zu\n", sizeof harf, sizeof yas, sizeof boy);<br>    return 0;<br>}</pre> | *Step through:* 1) `letter` takes 1 byte; its address is `0x10`.<br>2) `age` takes 4 bytes. It starts at `0x14`, not `0x11`: the computer likes to put `int`s at addresses that are multiples of 4.<br>3) `height` takes 8 bytes and starts at `0x18`.<br>4) `sizeof` gave each box's size: 1, 4 and 8 bytes.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char letter = 'K';<br>    int age = 20;<br>    double height = 1.75;<br>    printf("%zu %zu %zu\n", sizeof letter, sizeof age, sizeof height);<br>    return 0;<br>}</pre> |

### 6. Doğru format tutucu → The right format specifier

| Türkçe | English |
|---|---|
| Her tipin kendi format tutucusu vardır. Boşlukları doldur: | Each type has its own format specifier. Fill in the gaps: |
| *Fill the gap:* `d / i`, `f`<br>Hints: Tam sayılar için `printf`'te kullandığın harfi hatırla. · Ondalıklı sayılar için kullanılan harf `float` kelimesinin ilk harfi.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int adet = 3;<br>    float fiyat = 2.5;<br>    printf("%___ adet\n", adet);<br>    printf("%.2___ TL\n", fiyat);<br>    return 0;<br>}</pre> | *Fill the gap:* `d / i`, `f`<br>Hints: Remember the letter you use in `printf` for whole numbers. · The letter for decimal numbers is the first letter of the word `float`.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int count = 3;<br>    float price = 2.5;<br>    printf("%___ items\n", count);<br>    printf("%.2___ dollars\n", price);<br>    return 0;<br>}</pre> |

### 7. Tek tırnak, çift tırnak → Single quotes, double quotes

| Türkçe | English |
|---|---|
| *Quiz:* Hangisi bir `char` değeridir?<br>✅ `'A'` — Tek tırnak, tek bir karakter demektir.<br>◻️ `"A"` — Çift tırnak bir metindir (string), tek karakter değil.<br>◻️ `A` — Tırnaksız `A`, bir değişkenin adı gibi okunur. | *Quiz:* Which one is a `char` value?<br>✅ `'A'` — Single quotes mean a single character.<br>◻️ `"A"` — Double quotes make a piece of text (a string), not a single character.<br>◻️ `A` — Without quotes, `A` is read like the name of a variable. |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - `int` tam sayı, `float`/`double` ondalıklı sayı, `char` tek karakter tutar.<br>- Format tutucular: `%d`, `%f`, `%c`.<br>- İki tam sayının bölmesi küsuratı atar: `7 / 2` → `3`.<br>- `sizeof` bir tipin kaç bayt olduğunu söyler. | - `int` holds a whole number, `float`/`double` a decimal number, `char` a single character.<br>- Format specifiers: `%d`, `%f`, `%c`.<br>- Dividing two whole numbers drops the fraction: `7 / 2` → `3`.<br>- `sizeof` tells you how many bytes a type takes. |

---

## ch1-t5 · C Giriş / Çıkış

### 1. printf ile yazdırmak → Printing with printf

| Türkçe | English |
|---|---|
| `printf` ekrana yazar. Metnin içine [[format-specifier\|format tutucular]] koyarsın; virgülden sonra gelen değerler sırayla onların yerine geçer. | `printf` prints to the screen. You put [[format-specifier\|format specifiers]] in the text; the values after the comma take their places in order. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 4;<br>    int b = 6;<br>    printf("%d ile %d toplami %d\n", a, b, a + b);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 4;<br>    int b = 6;<br>    printf("%d plus %d is %d\n", a, b, a + b);<br>    return 0;<br>}</pre> |

### 2. Biçimle oyna → Play with the format

| Türkçe | English |
|---|---|
| Format tutucuya bir sayı ekleyerek çıktının genişliğini ve kaç basamak gösterileceğini seçebilirsin:<br><br>- `%5d`: en az 5 karakter, sağa yaslı<br>- `%-5d`: en az 5 karakter, sola yaslı<br>- `%.2f`: noktadan sonra 2 basamak<br><br>Bir biçim seç, değeri değiştir ve çıktının nasıl değiştiğine bak. | Add a number to the format specifier to choose how wide the output is and how many digits it shows:<br><br>- `%5d`: at least 5 characters, right-aligned<br>- `%-5d`: at least 5 characters, left-aligned<br>- `%.2f`: 2 digits after the point<br><br>Pick a format, change the value and watch how the output changes. |
| *printf bench:* `%d` `%5d` `%-5d` `%05d` `%f` `%.2f` `%8.3f` `%c` `%s` `%10s` `%-10s` | *printf bench:* `%d` `%5d` `%-5d` `%05d` `%f` `%.2f` `%8.3f` `%c` `%s` `%10s` `%-10s` |
| *Simpler:* Sayıdan önce yazdığın genişlik, çıktıya ayrılan yer gibidir. Sayı kısa kalırsa boş yerler boşlukla dolar. | *Simpler:* The width you write before the number is like the space set aside for the output. If the number is shorter, the empty places are filled with spaces. |

### 3. Özel karakterler → Special characters

| Türkçe | English |
|---|---|
| Bazı karakterler ters bölüyle yazılır:<br><br>- `\n` yeni satır<br>- `\t` sekme (tab)<br>- `\\` ters bölü<br>- `%%` yüzde işareti (çünkü tek `%` bir format tutucuyu başlatır)<br><br>Tahmin et: | Some characters are written with a backslash:<br><br>- `\n` new line<br>- `\t` tab<br>- `\\` backslash<br>- `%%` percent sign (because a single `%` starts a format specifier)<br><br>Guess: |
| *Predict:* `100%`<br>Options: 100%% · 100% · 100<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("100%%\n");<br>    return 0;<br>}</pre> | *Predict:* `100%`<br>Options: 100%% · 100% · 100<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("100%%\n");<br>    return 0;<br>}</pre> |

### 4. scanf ile okumak → Reading with scanf

| Türkçe | English |
|---|---|
| `scanf` klavyeden okur. `&` işareti, okunan değerin hangi değişkene yazılacağını söyler (değişkenin [[address\|adresi]]).<br><br>**Çalıştır**'a bas: program senden bir sayı isteyecek. Terminaldeki kutuya yaz ve Enter'a bas. | `scanf` reads from the keyboard. The `&` sign tells it which variable to put the value in (the variable's [[address]]).<br><br>Press **Run**: the program will ask you for a number. Type it in the box in the terminal and press Enter. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 0;<br>    printf("Yasini gir: ");<br>    scanf("%d", &yas);<br>    printf("Gelecek yil %d olacaksin.\n", yas + 1);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int age = 0;<br>    printf("Enter your age: ");<br>    scanf("%d", &age);<br>    printf("Next year you will be %d.\n", age + 1);<br>    return 0;<br>}</pre> |

### 5. & unutulmasın → Don't forget &

| Türkçe | English |
|---|---|
| Bu program bir sayı okuyup iki katını yazmalı, ama bir satırda önemli bir şey eksik. | This program should read a number and print it doubled, but something important is missing on one line. |
| *Spot the bug:* line 6 — `scanf` değerin yazılacağı adresi ister: `&sayi` yazılmalı. `&` olmadan program çökebilir.<br>line 5: Kullanıcıya ne yazacağını söyleyen satır; doğru.<br>line 7: İki katını yazdıran satır doğru.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayi = 0;<br>    printf("Bir sayi gir: ");<br>    scanf("%d", sayi);<br>    printf("%d\n", sayi * 2);<br>    return 0;<br>}</pre> | *Spot the bug:* line 6 — `scanf` needs the address to write the value to: it should be `&number`. Without `&` the program can crash.<br>line 5: This line tells the user what to type; it's fine.<br>line 7: The line that prints the double is fine.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int number = 0;<br>    printf("Enter a number: ");<br>    scanf("%d", number);<br>    printf("%d\n", number * 2);<br>    return 0;<br>}</pre> |

### 6. Ondalıklı bir sayı oku → Read a decimal number

| Türkçe | English |
|---|---|
| *Fill the gap:* `f`, `&`<br>Hints: `float` okurken kullanılan harf, yazdırırken kullandığınla aynı. · İkinci boşluk, değişkenin adresini veren işaret.<pre>#include &lt;stdio.h><br><br>int main() {<br>    float boy = 0;<br>    printf("Boyunu gir: ");<br>    scanf("%___", ___boy);<br>    printf("Boyun %.2f\n", boy);<br>    return 0;<br>}</pre> | *Fill the gap:* `f`, `&`<br>Hints: The letter for reading a `float` is the same one you use to print it. · The second gap is the sign that gives a variable's address.<pre>#include &lt;stdio.h><br><br>int main() {<br>    float height = 0;<br>    printf("Enter your height: ");<br>    scanf("%___", ___height);<br>    printf("Your height: %.2f\n", height);<br>    return 0;<br>}</pre> |

### 7. Doğru tutucu → The right specifier

| Türkçe | English |
|---|---|
| *Quiz:* `double` tipinde bir değişkeni `scanf` ile okurken hangi format tutucuyu kullanırsın?<br>✅ `%lf` — `scanf` `double` için `%lf` ister (`printf`'te `%f` yeterli).<br>◻️ `%d` — `%d` tam sayılar içindir.<br>◻️ `%c` — `%c` tek bir karakter okur. | *Quiz:* Which format specifier do you use to read a `double` variable with `scanf`?<br>✅ `%lf` — `scanf` needs `%lf` for a `double` (`%f` is enough in `printf`).<br>◻️ `%d` — `%d` is for whole numbers.<br>◻️ `%c` — `%c` reads a single character. |

### 8. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* Programı `4 + 6 = 10` yazacak şekilde değiştir. Sonucu elle yazma; `a + b` kullan.<br>Expected: `4 + 6 = 10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 4;<br>    int b = 6;<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> | *Challenge:* Change the program so it prints `4 + 6 = 10`. Don't type the result yourself; use `a + b`.<br>Expected: `4 + 6 = 10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 4;<br>    int b = 6;<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> |

### 9. Özet → Summary

| Türkçe | English |
|---|---|
| - `printf` yazar, `scanf` okur.<br>- Format tutucular değerlerin yerini gösterir: `%d`, `%f`, `%c`, `%lf` (`scanf` ile `double`).<br>- `scanf`'te değişkenin önüne `&` koy.<br>- `\n` yeni satır, `%%` yüzde işareti. | - `printf` prints, `scanf` reads.<br>- Format specifiers mark where the values go: `%d`, `%f`, `%c`, `%lf` (`double` with `scanf`).<br>- In `scanf`, put `&` before the variable.<br>- `\n` is a new line, `%%` a percent sign. |

---

## ch1-t6 · C Operatörleri

### 1. Aritmetik operatörler → Arithmetic operators

| Türkçe | English |
|---|---|
| - `+` toplama, `-` çıkarma, `*` çarpma, `/` bölme<br>- `%` [[modulo\|kalan (mod)]]: bölmeden kalan sayı | - `+` addition, `-` subtraction, `*` multiplication, `/` division<br>- `%` [[modulo\|remainder (modulo)]]: what's left over after dividing |
| *Simpler:* Operatörler hesap makinesinin tuşları gibidir: `+` toplar, `-` çıkarır, `*` çarpar, `/` böler. `%` ise bölmeden ne kaldığını söyler: 7 elmayı 2 kişiye paylaştırınca 1 elma kalır. | *Simpler:* Operators are like the keys on a calculator: `+` adds, `-` subtracts, `*` multiplies, `/` divides. `%` tells you what's left after dividing: share 7 apples between 2 people and 1 apple is left. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 17;<br>    int b = 5;<br>    printf("%d + %d = %d\n", a, b, a + b);<br>    printf("%d - %d = %d\n", a, b, a - b);<br>    printf("%d * %d = %d\n", a, b, a * b);<br>    printf("%d / %d = %d\n", a, b, a / b);<br>    printf("%d %% %d = %d\n", a, b, a % b);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 17;<br>    int b = 5;<br>    printf("%d + %d = %d\n", a, b, a + b);<br>    printf("%d - %d = %d\n", a, b, a - b);<br>    printf("%d * %d = %d\n", a, b, a * b);<br>    printf("%d / %d = %d\n", a, b, a / b);<br>    printf("%d %% %d = %d\n", a, b, a % b);<br>    return 0;<br>}</pre> |

### 2. Kalan operatörü → The remainder operator

| Türkçe | English |
|---|---|
| `%` bölmeden kalanı verir. Bir sayının çift olup olmadığını anlamanın en kolay yolu budur: `sayi % 2` 0 ise sayı çifttir. Tahmin et: | `%` gives the remainder of a division. It's the easiest way to tell whether a number is even: if `number % 2` is 0, the number is even. Guess: |
| *Predict:* `2`<br>Options: 2 · 3 · 3.4<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 17 % 5);<br>    return 0;<br>}</pre> | *Predict:* `2`<br>Options: 2 · 3 · 3.4<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 17 % 5);<br>    return 0;<br>}</pre> |

### 3. İşlem önceliği → Order of operations

| Türkçe | English |
|---|---|
| C'de de matematikteki gibi bir [[precedence\|işlem önceliği]] vardır: `*`, `/` ve `%`, `+` ve `-`'den önce yapılır. Önce yapılmasını istediğin işlemi paranteze al. Tahmin et: | As in maths, C has an [[precedence\|order of operations]]: `*`, `/` and `%` come before `+` and `-`. Put whatever you want done first in parentheses. Guess: |
| *Predict:* `14`<br>Options: 20 · 14 · 24<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 2 + 3 * 4);<br>    return 0;<br>}</pre> | *Predict:* `14`<br>Options: 20 · 14 · 24<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 2 + 3 * 4);<br>    return 0;<br>}</pre> |
| Şimdi C'nin bir ifadeyi hangi sırayla hesapladığını adım adım izle. Kendi ifadeni de yazabilirsin. | Now follow step by step in which order C works out an expression. You can type your own expression too. |
| *Operator precedence:* `2 + 3 * 4` · `(2 + 3) * 4` · `10 - 4 - 3` · `7 / 2 * 2` · `10 % 3 + 1` · `1 + 2 < 4` | *Operator precedence:* `2 + 3 * 4` · `(2 + 3) * 4` · `10 - 4 - 3` · `7 / 2 * 2` · `10 % 3 + 1` · `1 + 2 < 4` |

### 4. Karşılaştırma → Comparison

| Türkçe | English |
|---|---|
| `==` eşit mi, `!=` eşit değil mi, `<`, `>`, `<=`, `>=`. Sonuç doğruysa `1`, yanlışsa `0` olur. Tahmin et: | `==` equal, `!=` not equal, `<`, `>`, `<=`, `>=`. If the result is true it's `1`, if false it's `0`. Guess: |
| *Predict:* `1`<br>Options: 1 · 0 · true<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 5 > 3);<br>    return 0;<br>}</pre> | *Predict:* `1`<br>Options: 1 · 0 · true<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 5 > 3);<br>    return 0;<br>}</pre> |

### 5. = ile == → = and ==

| Türkçe | English |
|---|---|
| *Quiz:* `x = 5` ile `x == 5` arasındaki fark nedir?<br>✅ `=` atama yapar, `==` karşılaştırır. — `x = 5` x'e 5 yazar; `x == 5` x 5 mi diye sorar ve 1 ya da 0 verir.<br>◻️ İkisi aynıdır. — Çok sık yapılan bir hata: `if (x = 5)` karşılaştırma değil, atamadır.<br>◻️ `==` atama yapar, `=` karşılaştırır. — Tam tersi: atama tek `=`, karşılaştırma çift `==`. | *Quiz:* What's the difference between `x = 5` and `x == 5`?<br>✅ `=` assigns, `==` compares. — `x = 5` writes 5 into x; `x == 5` asks whether x is 5 and gives 1 or 0.<br>◻️ They're the same. — A very common mistake: `if (x = 5)` is an assignment, not a comparison.<br>◻️ `==` assigns, `=` compares. — It's the other way round: assignment is one `=`, comparison is two `==`. |
| *In your own words:* `=` ile `==` arasındaki farkı kendi cümlenle anlat. | *In your own words:* Explain the difference between `=` and `==` in your own words. |

### 6. Mantıksal operatörler → Logical operators

| Türkçe | English |
|---|---|
| - `&&` ve: iki koşul da doğruysa doğru.<br>- `\|\|` veya: koşullardan biri doğruysa doğru.<br>- `!` değil: doğruyu yanlış, yanlışı doğru yapar. | - `&&` and: true if both conditions are true.<br>- `\|\|` or: true if either condition is true.<br>- `!` not: turns true into false and false into true. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    int bilet = 1;<br>    printf("Girebilir mi? %d\n", yas >= 18 && bilet == 1);<br>    printf("Indirim var mi? %d\n", yas &lt; 12 \|\| yas > 65);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int age = 20;<br>    int ticket = 1;<br>    printf("Can enter? %d\n", age >= 18 && ticket == 1);<br>    printf("Discount? %d\n", age &lt; 12 \|\| age > 65);<br>    return 0;<br>}</pre> |

### 7. Kısaltmalar → Shortcuts

| Türkçe | English |
|---|---|
| `x += 3` demek `x = x + 3` demektir. `x++` x'i bir artırır. Tahminini yaz: | `x += 3` means `x = x + 3`. `x++` adds one to x. Type your guess: |
| *Predict:* `9`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    x += 3;<br>    x++;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Predict:* `9`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    x += 3;<br>    x++;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |
| Şimdi adım adım izle: her satırda değişkenler nasıl değişiyor? | Now follow it step by step: how do the variables change on each line? |
| *Step through:* 1) `x` 5 ile başladı.<br>2) `x += 3`, `x = x + 3` demektir: 5 + 3 = 8.<br>3) `x++` x'i bir artırdı.<br>4) `printf` 9 yazdı.<br>5) Program bitti.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    x += 3;<br>    x++;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Step through:* 1) `x` started at 5.<br>2) `x += 3` means `x = x + 3`: 5 + 3 = 8.<br>3) `x++` added one to x.<br>4) `printf` printed 9.<br>5) The program ended.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    x += 3;<br>    x++;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |

### 8. Çift mi? → Even?

| Türkçe | English |
|---|---|
| *Fill the gap:* `%`<br>Hints: Bölmeden kalanı veren operatörü düşün.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayi = 14;<br>    if (sayi ___ 2 == 0) {<br>        printf("Cift\n");<br>    }<br>    return 0;<br>}</pre> | *Fill the gap:* `%`<br>Hints: Think of the operator that gives the remainder of a division.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int number = 14;<br>    if (number ___ 2 == 0) {<br>        printf("Even\n");<br>    }<br>    return 0;<br>}</pre> |

### 9. Özet → Summary

| Türkçe | English |
|---|---|
| - Aritmetik: `+ - * / %`.<br>- `*`, `/`, `%` önce yapılır; parantez sırayı değiştirir.<br>- Karşılaştırma `1` ya da `0` verir; `==` karşılaştırma, `=` atamadır.<br>- Mantıksal: `&&`, `\|\|`, `!`.<br>- `x += 3`, `x++` kısaltmalardır. | - Arithmetic: `+ - * / %`.<br>- `*`, `/`, `%` come first; parentheses change the order.<br>- A comparison gives `1` or `0`; `==` compares, `=` assigns.<br>- Logical: `&&`, `\|\|`, `!`.<br>- `x += 3` and `x++` are shortcuts. |

---

## ch1-t7 · C Programlamaya Giriş Örnekleri

### 1. Öğrendiklerini birleştir → Put it all together

| Türkçe | English |
|---|---|
| Bu bölümde değişkenleri, tipleri, `printf`/`scanf`'i ve operatörleri gördün. Şimdi bunları küçük programlarda birlikte kullanacaksın. | In this chapter you've seen variables, types, `printf`/`scanf` and operators. Now you'll use them together in small programs. |

### 2. Dikdörtgenin alanı → Area of a rectangle

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int en = 8;<br>    int boy = 5;<br>    int alan = en * boy;<br>    printf("Alan: %d\n", alan);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int width = 8;<br>    int height = 5;<br>    int area = width * height;<br>    printf("Area: %d\n", area);<br>    return 0;<br>}</pre> |
| Değerleri değiştir ve tekrar çalıştır. Alanı ayrı bir değişkende tutmak, sonucu adlandırmanı sağlar. | Change the values and run it again. Keeping the area in its own variable lets you give the result a name. |

### 3. Saniyeleri çevir → Convert seconds

| Türkçe | English |
|---|---|
| *Challenge:* `dakika` ve `kalan` değişkenlerini `/` ve `%` ile hesapla; program `2 dakika 30 saniye` yazsın.<br>Expected: `2 dakika 30 saniye`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int saniye = 150;<br>    int dakika = 0;<br>    int kalan = 0;<br>    printf("%d dakika %d saniye\n", dakika, kalan);<br>    return 0;<br>}</pre> | *Challenge:* Work out `minutes` and `rest` with `/` and `%`, so the program prints `2 minutes 30 seconds`.<br>Expected: `2 minutes 30 seconds`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int seconds = 150;<br>    int minutes = 0;<br>    int rest = 0;<br>    printf("%d minutes %d seconds\n", minutes, rest);<br>    return 0;<br>}</pre> |

### 4. Ortalama (tam sayı) → Average (whole numbers)

| Türkçe | English |
|---|---|
| İki notun ortalamasını hesaplayan bu program ne yazar? | What does this program, which works out the average of two grades, print? |
| *Predict:* `7`<br>Options: 7 · 7.5 · 8<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7;<br>    int b = 8;<br>    printf("%d\n", (a + b) / 2);<br>    return 0;<br>}</pre> | *Predict:* `7`<br>Options: 7 · 7.5 · 8<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7;<br>    int b = 8;<br>    printf("%d\n", (a + b) / 2);<br>    return 0;<br>}</pre> |
| Şimdi adım adım izle: her satırda değişkenler nasıl değişiyor? | Now follow it step by step: how do the variables change on each line? |
| *Step through:* 1) line 4<br>2) line 5<br>3) Önce parantez: 7 + 8 = 15. Sonra 15 / 2: iki tam sayının bölmesi küsuratı atar, sonuç 7.<br>4) Program bitti.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7;<br>    int b = 8;<br>    printf("%d\n", (a + b) / 2);<br>    return 0;<br>}</pre> | *Step through:* 1) line 4<br>2) line 5<br>3) Parentheses first: 7 + 8 = 15. Then 15 / 2: dividing two whole numbers drops the fraction, so the result is 7.<br>4) The program ended.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7;<br>    int b = 8;<br>    printf("%d\n", (a + b) / 2);<br>    return 0;<br>}</pre> |

### 5. Neden 7.0? → Why 7.0?

| Türkçe | English |
|---|---|
| Bu program `7.5` yazmalı, ama `7.0` yazıyor. Sorun hangi satırda? | This program should print `7.5`, but it prints `7.0`. Which line is the problem? |
| *Spot the bug:* line 6 — `toplam / adet` iki tam sayının bölmesi: önce `7` olur, sonra `float`'a çevrilir. `(float)toplam / adet` yazarsan bölme ondalıklı yapılır.<br>line 4: `toplam` tam sayı olabilir; sorun burada değil.<br>line 7: `%.1f` doğru; yazdırılan değer zaten yanlış.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int toplam = 15;<br>    int adet = 2;<br>    float ortalama = toplam / adet;<br>    printf("%.1f\n", ortalama);<br>    return 0;<br>}</pre> | *Spot the bug:* line 6 — `total / count` divides two whole numbers: it becomes `7` first and only then turns into a `float`. If you write `(float)total / count`, the division is done with decimals.<br>line 4: `total` can be a whole number; that's not the problem.<br>line 7: `%.1f` is right; the value being printed is already wrong.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int total = 15;<br>    int count = 2;<br>    float average = total / count;<br>    printf("%.1f\n", average);<br>    return 0;<br>}</pre> |

### 6. Hafta ve gün → Weeks and days

| Türkçe | English |
|---|---|
| Bir gün sayısı oku, kaç hafta kaç gün ettiğini yazdır. **Çalıştır**'a bas ve bir sayı gir (örneğin 23). | Read a number of days and print how many weeks and days that is. Press **Run** and enter a number (for example 23). |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int gun = 0;<br>    printf("Kac gun? ");<br>    scanf("%d", &gun);<br>    printf("%d hafta %d gun\n", gun / 7, gun % 7);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int days = 0;<br>    printf("How many days? ");<br>    scanf("%d", &days);<br>    printf("%d weeks %d days\n", days / 7, days % 7);<br>    return 0;<br>}</pre> |

### 7. Hatırla → Remember

| Türkçe | English |
|---|---|
| *Quiz:* `int` tipindeki `toplam = 15` ve `adet = 2` için `7.5` sonucunu hangi ifade verir?<br>✅ `(float)toplam / adet` — Bölmeden önce `toplam` ondalıklıya çevrilir, böylece küsurat kaybolmaz.<br>◻️ `(float)(toplam / adet)` — Parantez içindeki tam sayı bölmesi önce yapılır: sonuç `7.0` olur.<br>◻️ `toplam / adet` — İki tam sayının bölmesi `7` verir. | *Quiz:* With `int` values `total = 15` and `count = 2`, which expression gives `7.5`?<br>✅ `(float)total / count` — `total` is turned into a decimal before dividing, so the fraction isn't lost.<br>◻️ `(float)(total / count)` — The whole-number division in the parentheses happens first: the result is `7.0`.<br>◻️ `total / count` — Dividing two whole numbers gives `7`. |

### 8. Satır satır kur → Build it line by line

| Türkçe | English |
|---|---|
| Bir program, satırlarının sırası doğru olduğunda çalışır: bir değişkeni kullanmadan önce tanımlaman gerekir. Aşağıdaki satırlar karışmış. Onları sıraya koy; bir satır bu programa ait değil. | A program works when its lines are in the right order: you have to declare a variable before you use it. The lines below are mixed up. Put them in order; one line doesn't belong in this program. |
| *Put the lines in order:* distractors `int alan = en + boy;`<pre>#include &lt;stdio.h><br>int main() {<br>    int en = 4;<br>    int boy = en + 2;<br>    int alan = en * boy;<br>    printf("Alan: %d\n", alan);<br>    return 0;<br>}</pre> | *Put the lines in order:* distractors `int area = width + height;`<pre>#include &lt;stdio.h><br>int main() {<br>    int width = 4;<br>    int height = width + 2;<br>    int area = width * height;<br>    printf("Area: %d\n", area);<br>    return 0;<br>}</pre> |
| *Simpler:* Önce kutuyu aç (tanımla), sonra içine bak (kullan). Ters sırada olursa derleyici "bu ne?" der. | *Simpler:* First open the box (declare it), then look inside (use it). In the wrong order, the compiler says "what's this?" |

### 9. Özet → Summary

| Türkçe | English |
|---|---|
| - Küçük programlar: değerleri değişkenlerde tut, hesapla, yazdır.<br>- `/` ve `%` birlikte birim çevirmede çok işe yarar.<br>- [[integer-division\|Tam sayı bölmesine]] dikkat: gerekiyorsa `(float)` ile çevir.<br><br>Şimdi Bölüm 1'in problemlerini çözerek öğrendiklerini dene. | - Small programs: keep values in variables, calculate, print.<br>- `/` and `%` together are very handy for converting units.<br>- Watch out for [[integer-division\|whole-number division]]: convert with `(float)` when you need to.<br><br>Now try what you've learned on the Chapter 1 problems. |

---

## ch2-t1 · C if else

### 1. Karar vermek → Making decisions

| Türkçe | English |
|---|---|
| Programlar her zaman aynı yoldan gitmez; duruma göre karar verir. `if`, bir [[condition\|koşul]] doğruysa bir [[block\|bloğu]] çalıştırır:<br><br>```c<br>if (sicaklik > 25) {<br>    printf("Hava sicak\n");<br>}<br>```<br><br>Koşul yanlışsa blok atlanır ve program bir sonraki satırdan devam eder. | Programs don't always take the same path; they decide depending on the situation. `if` runs a [[block]] when a [[condition]] is true:<br><br>```c<br>if (temperature > 25) {<br>    printf("It's hot\n");<br>}<br>```<br><br>If the condition is false, the block is skipped and the program carries on from the next line. |
| *Simpler:* `if` bir kapı gibidir: koşul doğruysa kapı açılır ve içeri girersin; yanlışsa kapının önünden geçip yoluna devam edersin. | *Simpler:* `if` is like a door: if the condition is true, the door opens and you go in; if not, you walk past the door and carry on. |

### 2. İlk if → Your first if

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int sicaklik = 30;<br>    if (sicaklik > 25) {<br>        printf("Hava sicak\n");<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int temperature = 30;<br>    if (temperature > 25) {<br>        printf("It's hot\n");<br>    }<br>    printf("Done\n");<br>    return 0;<br>}</pre> |
| Şimdi `sicaklik` değerini 20 yap ve tekrar çalıştır. Hangi satır kayboldu? `Bitti` neden hâlâ yazılıyor? | Now set `temperature` to 20 and run it again. Which line disappeared? Why is `Done` still printed? |

### 3. else ile iki yol → Two paths with else

| Türkçe | English |
|---|---|
| `else`, koşul yanlış olduğunda çalışacak bloğu verir. İki yoldan **tam olarak biri** çalışır. | `else` gives the block that runs when the condition is false. **Exactly one** of the two paths runs. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 16;<br>    if (yas >= 18) {<br>        printf("Oy verebilir\n");<br>    } else {<br>        printf("Henuz degil\n");<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int age = 16;<br>    if (age >= 18) {<br>        printf("Can vote\n");<br>    } else {<br>        printf("Not yet\n");<br>    }<br>    return 0;<br>}</pre> |
| Şimdi adım adım izle: hangi satırlar çalışıyor, hangileri atlanıyor? | Now follow it step by step: which lines run, and which are skipped? |
| *Step through:* 1) `yas` 16 değeriyle oluşturuldu.<br>2) Koşul: 16 >= 18 yanlış. `if` bloğu atlanır, `else` bloğuna gidilir.<br>3) `else` bloğundaki `printf` çalıştı.<br>4) `return 0;` ile program bitti. 6. satır hiç çalışmadı.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 16;<br>    if (yas >= 18) {<br>        printf("Oy verebilir\n");<br>    } else {<br>        printf("Henuz degil\n");<br>    }<br>    return 0;<br>}</pre> | *Step through:* 1) `age` was created with the value 16.<br>2) The condition 16 >= 18 is false. The `if` block is skipped and the program goes to the `else` block.<br>3) The `printf` in the `else` block ran.<br>4) `return 0;` ended the program. Line 6 never ran.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int age = 16;<br>    if (age >= 18) {<br>        printf("Can vote\n");<br>    } else {<br>        printf("Not yet\n");<br>    }<br>    return 0;<br>}</pre> |

### 4. else if zinciri → An else if chain

| Türkçe | English |
|---|---|
| Daha fazla seçenek için `else if` kullanırsın. Koşullar yukarıdan aşağıya denenir; **ilk doğru olan** çalışır, gerisine bakılmaz.<br><br>Notu değiştir ve programın hangi yoldan gittiğine bak. | For more choices you use `else if`. The conditions are tried from top to bottom; **the first true one** runs, and the rest aren't looked at.<br><br>Change the grade and see which path the program takes. |
| *if/else flow:* `not >= 85` → AA · `not >= 70` → BB · `not >= 50` → CC · else → FF (not from 0 to 100) | *if/else flow:* `grade >= 85` → A · `grade >= 70` → B · `grade >= 50` → C · else → F (grade from 0 to 100) |
| *Simpler:* Merdiven gibi düşün: en üst basamaktan başlarsın ve ilk uyan basamakta durursun. | *Simpler:* Think of a staircase: you start at the top step and stop at the first one that fits. |

### 5. Tek mi çift mi? → Odd or even?

| Türkçe | English |
|---|---|
| Bir sayının 2'ye bölümünden kalan 0 ise sayı çifttir. Bu program ne yazar? | If a number leaves 0 when divided by 2, it's even. What does this program print? |
| *Predict:* `tek`<br>Options: cift · tek · cift<br>tek<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 7;<br>    if (x % 2 == 0) {<br>        printf("cift\n");<br>    } else {<br>        printf("tek\n");<br>    }<br>    return 0;<br>}</pre> | *Predict:* `odd`<br>Options: even · odd · even<br>odd<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 7;<br>    if (x % 2 == 0) {<br>        printf("even\n");<br>    } else {<br>        printf("odd\n");<br>    }<br>    return 0;<br>}</pre> |

### 6. Bir eşittir eksik → An equals sign is missing

| Türkçe | English |
|---|---|
| Bu program `puan` 100 değilken bile "Tam puan!" yazıyor. Hatalı satırı bul. | This program prints "Full marks!" even when `score` isn't 100. Find the wrong line. |
| *Spot the bug:* line 5 — `=` atama yapar: `puan`'a 100 yazar ve koşul her zaman doğru olur. Karşılaştırmak için `==` gerekir.<br>line 4: `puan` 40 ile başlıyor; burada sorun yok.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int puan = 40;<br>    if (puan = 100) {<br>        printf("Tam puan!\n");<br>    }<br>    return 0;<br>}</pre> | *Spot the bug:* line 5 — `=` assigns: it writes 100 into `score`, so the condition is always true. To compare, you need `==`.<br>line 4: `score` starts at 40; nothing wrong here.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int score = 40;<br>    if (score = 100) {<br>        printf("Full marks!\n");<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* Sayı negatifse "negatif", sıfırsa "sifir", pozitifse "pozitif" yazsın. `sayi = -3` için çıktı "negatif" olmalı.<br>Expected: `negatif`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayi = -3;<br>    if (sayi > 0) {<br>        printf("pozitif\n");<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Print "negative" if the number is negative, "zero" if it's zero and "positive" if it's positive. For `number = -3` the output should be "negative".<br>Expected: `negative`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int number = -3;<br>    if (number > 0) {<br>        printf("positive\n");<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - `if (koşul) { ... }`: koşul doğruysa blok çalışır.<br>- `else`: koşul yanlışsa çalışan blok.<br>- `else if`: sırayla denenen ek koşullar; ilk doğru olan kazanır.<br>- Karşılaştırmada `==` kullan, `=` atamadır. | - `if (condition) { ... }`: the block runs if the condition is true.<br>- `else`: the block that runs if the condition is false.<br>- `else if`: extra conditions tried in order; the first true one wins.<br>- Use `==` to compare; `=` is assignment. |
| *In your own words:* `if` ile `else if` zinciri nasıl çalışır? Kendi cümlenle, bir örnekle anlat. | *In your own words:* How does an `if` and `else if` chain work? Explain it in your own words, with an example. |

---

## ch2-t2 · C For Döngüsü

### 1. Tekrar etmek → Repeating

| Türkçe | English |
|---|---|
| Bir işi birçok kez yapmak için [[loop\|döngü]] kullanırsın. `for` döngüsünün üç parçası vardır:<br><br>```c<br>for (int i = 1; i <= 5; i++) {<br>    printf("%d\n", i);<br>}<br>```<br><br>- `int i = 1`: başlangıç, bir kez çalışır.<br>- `i <= 5`: koşul, her turdan önce bakılır.<br>- `i++`: güncelleme, her turun sonunda çalışır. | To do something many times, you use a [[loop]]. A `for` loop has three parts:<br><br>```c<br>for (int i = 1; i <= 5; i++) {<br>    printf("%d\n", i);<br>}<br>```<br><br>- `int i = 1`: the start; runs once.<br>- `i <= 5`: the condition; checked before every round.<br>- `i++`: the update; runs at the end of every round. |
| *Simpler:* Merdiven çıkmak gibi: birinci basamaktan başlarsın (başlangıç), en üste gelmediysen devam edersin (koşul) ve her seferinde bir basamak çıkarsın (güncelleme). | *Simpler:* Like climbing stairs: you start at the first step (start), keep going while you're not at the top (condition), and go up one step each time (update). |

### 2. İlk for → Your first for

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> |
| `5`'i `10` yap ve tekrar çalıştır. Sonra `i++` yerine `i += 2` dene. | Change `5` to `10` and run it again. Then try `i += 2` instead of `i++`. |

### 3. Tur tur izle → Round by round

| Türkçe | English |
|---|---|
| Döngünün her turunda `i` nasıl değişiyor, koşula ne zaman bakılıyor? Adım adım izle. | How does `i` change in each round of the loop, and when is the condition checked? Follow it step by step. |
| *Step through:* 1) `i` 0 ile başlar. Koşul: 0 < 3 doğru.<br>2) Döngünün içi çalıştı.<br>3) `i++`: `i` 1 oldu. Koşul: 1 < 3 doğru.<br>4) line 5<br>5) `i` 2 oldu. Koşul: 2 < 3 doğru.<br>6) line 5<br>7) `i` 3 oldu. Koşul: 3 < 3 yanlış. Döngü biter.<br>8) `i` yalnızca döngünün içinde vardı; artık yok.<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 0; i &lt; 3; i++) {<br>        printf("%d\n", i);<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | *Step through:* 1) `i` starts at 0. Condition: 0 < 3 is true.<br>2) The inside of the loop ran.<br>3) `i++`: `i` became 1. Condition: 1 < 3 is true.<br>4) line 5<br>5) `i` became 2. Condition: 2 < 3 is true.<br>6) line 5<br>7) `i` became 3. Condition: 3 < 3 is false. The loop ends.<br>8) `i` only existed inside the loop; now it's gone.<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 0; i &lt; 3; i++) {<br>        printf("%d\n", i);<br>    }<br>    printf("Done\n");<br>    return 0;<br>}</pre> |

### 4. Kaydırıcılarla dene → Try it with sliders

| Türkçe | English |
|---|---|
| Başlangıcı, bitişi, adımı ve koşulu değiştir. Döngü kaç tur dönüyor? Döngüden sonra `i` kaç oluyor? Hiç dönmeyen ya da hiç bitmeyen bir döngü bulabilir misin? | Change the start, the end, the step and the condition. How many rounds does the loop run? What is `i` after the loop? Can you find a loop that never runs, or one that never ends? |
| *Loop sliders:* `for (int i = 0; i < 5; i += 1)` | *Loop sliders:* `for (int i = 0; i < 5; i += 1)` |

### 5. Geriye doğru → Counting down

| Türkçe | English |
|---|---|
| Döngü geriye de sayabilir. Bu program ne yazar? | A loop can count down too. What does this program print? |
| *Predict:* `10 7 4 1`<br>Options: 10 7 4 1 · 10 7 4 · 10 7 4 1 0<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 10; i > 0; i -= 3) {<br>        printf("%d ", i);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> | *Predict:* `10 7 4 1`<br>Options: 10 7 4 1 · 10 7 4 · 10 7 4 1 0<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 10; i > 0; i -= 3) {<br>        printf("%d ", i);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 6. Toplamı bul → Find the total

| Türkçe | English |
|---|---|
| 1'den 10'a kadar sayıların toplamını bulan programın boşluklarını doldur. Doğru çalışınca 55 yazar. | Fill in the gaps in this program that adds up the numbers from 1 to 10. When it works, it prints 55. |
| *Fill the gap:* `<=`, `+=`<br>Hints: 10 de toplama girmeli: koşul `i` 10 olduğunda da doğru olmalı. · `toplam`'a `i`'yi eklemek için kısaltılmış bir operatör kullan.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int toplam = 0;<br>    for (int i = 1; i ___ 10; i++) {<br>        toplam ___ i;<br>    }<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Fill the gap:* `<=`, `+=`<br>Hints: 10 must be added too: the condition must still be true when `i` is 10. · Use a shortcut operator to add `i` to `total`.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int total = 0;<br>    for (int i = 1; i ___ 10; i++) {<br>        total ___ i;<br>    }<br>    printf("%d\n", total);<br>    return 0;<br>}</pre> |

### 7. Girintiyle kur → Build it with indentation

| Türkçe | English |
|---|---|
| Satırları sıraya koy ve döngünün içindeki satırları içeri al. Girinti, hangi satırın hangi bloğa ait olduğunu gösterir. | Put the lines in order and indent the lines that belong inside the loop. Indentation shows which line belongs to which block. |
| *Put the lines in order:*<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 1; i &lt;= 3; i++) {<br>        printf("%d. tur\n", i);<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | *Put the lines in order:*<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 1; i &lt;= 3; i++) {<br>        printf("Round %d\n", i);<br>    }<br>    printf("Done\n");<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* 5'ten 1'e geriye doğru say: her sayı ayrı satırda.<br>Expected: `5<br>4<br>3<br>2<br>1`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Count down from 5 to 1, each number on its own line.<br>Expected: `5<br>4<br>3<br>2<br>1`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> |

### 9. Özet → Summary

| Türkçe | English |
|---|---|
| - `for (başlangıç; koşul; güncelleme) { ... }`<br>- Koşul her turdan **önce** denetlenir; yanlış olunca döngü biter.<br>- Döngünün içinde tanımlanan `i`, döngüden sonra yoktur.<br>- Geriye saymak için `i--` ya da `i -= 2` kullan. | - `for (start; condition; update) { ... }`<br>- The condition is checked **before** every round; when it's false, the loop ends.<br>- An `i` declared inside the loop doesn't exist after the loop.<br>- To count down, use `i--` or `i -= 2`. |

---

## ch2-t3 · C While ve do…While

### 1. Koşul doğru oldukça → While the condition is true

| Türkçe | English |
|---|---|
| `while`, koşulu doğru olduğu sürece bloğu tekrar eder. Kaç tur döneceğini önceden bilmediğinde işine yarar.<br><br>```c<br>while (n > 0) {<br>    ...<br>}<br>```<br><br>Koşul en baştan yanlışsa blok hiç çalışmaz. | `while` repeats a block for as long as its condition is true. It's useful when you don't know in advance how many rounds you need.<br><br>```c<br>while (n > 0) {<br>    ...<br>}<br>```<br><br>If the condition is false right at the start, the block never runs. |

### 2. Geri sayım → Countdown

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 3;<br>    while (n > 0) {<br>        printf("%d\n", n);<br>        n--;<br>    }<br>    printf("Kalkis!\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 3;<br>    while (n > 0) {<br>        printf("%d\n", n);<br>        n--;<br>    }<br>    printf("Liftoff!\n");<br>    return 0;<br>}</pre> |
| `n--` satırını silersen ne olur? Önce tahmin et. (Çalıştırırsan Durdur düğmesini kullan.) | What happens if you delete the `n--` line? Guess first. (If you run it, use the Stop button.) |

### 3. Tur tur izle → Round by round

| Türkçe | English |
|---|---|
| Koşula her turdan önce bakılıyor. `n` 0 olduğu anda ne oluyor? | The condition is checked before every round. What happens the moment `n` becomes 0? |
| *Step through:* 1) `n` 3 ile başlar.<br>2) Koşul: 3 > 0 doğru.<br>3) line 6<br>4) `n--`: `n` 2 oldu.<br>5) Koşul: 2 > 0 doğru.<br>6) line 6<br>7) `n--`: `n` 1 oldu.<br>8) Koşul: 1 > 0 doğru.<br>9) line 6<br>10) `n--`: `n` 0 oldu.<br>11) Koşul: 0 > 0 yanlış. Döngü biter.<br>12) line 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 3;<br>    while (n > 0) {<br>        printf("%d\n", n);<br>        n--;<br>    }<br>    printf("Kalkis!\n");<br>    return 0;<br>}</pre> | *Step through:* 1) `n` starts at 3.<br>2) Condition: 3 > 0 is true.<br>3) line 6<br>4) `n--`: `n` became 2.<br>5) Condition: 2 > 0 is true.<br>6) line 6<br>7) `n--`: `n` became 1.<br>8) Condition: 1 > 0 is true.<br>9) line 6<br>10) `n--`: `n` became 0.<br>11) Condition: 0 > 0 is false. The loop ends.<br>12) line 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 3;<br>    while (n > 0) {<br>        printf("%d\n", n);<br>        n--;<br>    }<br>    printf("Liftoff!\n");<br>    return 0;<br>}</pre> |

### 4. do…while: en az bir kez → do…while: at least once

| Türkçe | English |
|---|---|
| `do…while`, önce bloğu çalıştırır, **sonra** koşula bakar. Bu yüzden blok en az bir kez çalışır: | `do…while` runs the block first and checks the condition **afterwards**. So the block always runs at least once: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 10;<br>    do {<br>        printf("%d\n", n);<br>        n++;<br>    } while (n &lt; 5);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 10;<br>    do {<br>        printf("%d\n", n);<br>        n++;<br>    } while (n &lt; 5);<br>    return 0;<br>}</pre> |
| Koşul (10 < 5) en baştan yanlış ama 10 yine de yazıldı. | The condition (10 < 5) is false from the start, but 10 was still printed. |
| *In your own words:* `while` ile `do…while` arasındaki farkı kendi cümlenle anlat. Hangisini ne zaman seçerdin? | *In your own words:* Explain the difference between `while` and `do…while` in your own words. When would you choose which? |

### 5. Hangisi çalışır? → Which one runs?

| Türkçe | English |
|---|---|
| İki döngünün koşulu da en baştan yanlış. Bu program ne yazar? | Both loops' conditions are false right from the start. What does this program print? |
| *Predict:* `do`<br>Options: while<br>do · do · while<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 5;<br>    while (a &lt; 3) {<br>        printf("while\n");<br>        a++;<br>    }<br>    do {<br>        printf("do\n");<br>    } while (a &lt; 3);<br>    return 0;<br>}</pre> | *Predict:* `do`<br>Options: while<br>do · do · while<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 5;<br>    while (a &lt; 3) {<br>        printf("while\n");<br>        a++;<br>    }<br>    do {<br>        printf("do\n");<br>    } while (a &lt; 3);<br>    return 0;<br>}</pre> |

### 6. Bitmeyen döngü → A loop that never ends

| Türkçe | English |
|---|---|
| Bu program 0'dan 4'e kadar saymalıydı ama hiç durmuyor. Hatalı satırı bul. | This program should count from 0 to 4, but it never stops. Find the wrong line. |
| *Spot the bug:* line 7 — `i` her turda azalıyor: 0, -1, -2… 5'e hiç ulaşmaz, koşul hep doğru kalır. `i++` olmalı.<br>line 5: Koşul doğru görünüyor: `i` 5'ten küçük oldukça döner.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 0;<br>    while (i &lt; 5) {<br>        printf("%d\n", i);<br>        i--;<br>    }<br>    return 0;<br>}</pre> | *Spot the bug:* line 7 — `i` goes down every round: 0, -1, -2… It never reaches 5, so the condition stays true forever. It should be `i++`.<br>line 5: The condition looks right: it loops while `i` is less than 5.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 0;<br>    while (i &lt; 5) {<br>        printf("%d\n", i);<br>        i--;<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `while` ile 100'den küçük 2'nin kuvvetlerini yazdır: 1, 2, 4, 8, 16, 32, 64, her biri ayrı satırda.<br>Expected: `1<br>2<br>4<br>8<br>16<br>32<br>64`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 1;<br>    while (x &lt; 100) {<br>        printf("%d\n", x);<br>        x = x + 1;<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Use `while` to print the powers of 2 below 100: 1, 2, 4, 8, 16, 32, 64, each on its own line.<br>Expected: `1<br>2<br>4<br>8<br>16<br>32<br>64`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 1;<br>    while (x &lt; 100) {<br>        printf("%d\n", x);<br>        x = x + 1;<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - `while (koşul) { ... }`: önce koşul, sonra blok.<br>- `do { ... } while (koşul);`: önce blok, sonra koşul; en az bir kez çalışır.<br>- Döngünün içinde koşulu bir gün yanlış yapacak bir değişiklik olmalı; yoksa döngü bitmez. | - `while (condition) { ... }`: condition first, then the block.<br>- `do { ... } while (condition);`: block first, then the condition; runs at least once.<br>- Something inside the loop must eventually make the condition false; otherwise the loop never ends. |

---

## ch2-t4 · C break ve continue

### 1. break: döngüden çık → break: leave the loop

| Türkçe | English |
|---|---|
| `break`, döngüyü o anda bitirir. Program, döngüden sonraki satırdan devam eder. | `break` ends the loop right away. The program carries on from the line after the loop. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 10; i++) {<br>        if (i == 4) {<br>            break;<br>        }<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 10; i++) {<br>        if (i == 4) {<br>            break;<br>        }<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> |

### 2. continue: bu turu atla → continue: skip this round

| Türkçe | English |
|---|---|
| `continue`, turun geri kalanını atlar ve bir sonraki tura geçer. Döngü bitmez. | `continue` skips the rest of the round and goes on to the next one. The loop doesn't end. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 6; i++) {<br>        if (i % 2 == 0) {<br>            continue;<br>        }<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 6; i++) {<br>        if (i % 2 == 0) {<br>            continue;<br>        }<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> |
| *Simpler:* `break` oyunu bırakıp eve gitmek gibidir; `continue` ise bu eli pas geçip bir sonraki elde oynamaya devam etmek gibi. | *Simpler:* `break` is like leaving the game and going home; `continue` is like sitting out this hand and playing on in the next one. |

### 3. break anında → The moment of break

| Türkçe | English |
|---|---|
| `break` çalıştığı anda ne oluyor? Adım adım izle. | What happens the moment `break` runs? Follow it step by step. |
| *Step through:* 1) `i` 1 ile başlar. 1 <= 5 doğru.<br>2) 1 == 3 yanlış.<br>3) line 8<br>4) `i` 2 oldu.<br>5) 2 == 3 yanlış.<br>6) line 8<br>7) `i` 3 oldu.<br>8) 3 == 3 doğru.<br>9) `break`: döngüden hemen çıkılır. 3 yazılmaz.<br>10) line 10<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i == 3) {<br>            break;<br>        }<br>        printf("%d\n", i);<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | *Step through:* 1) `i` starts at 1. 1 <= 5 is true.<br>2) 1 == 3 is false.<br>3) line 8<br>4) `i` became 2.<br>5) 2 == 3 is false.<br>6) line 8<br>7) `i` became 3.<br>8) 3 == 3 is true.<br>9) `break`: the program leaves the loop at once. 3 isn't printed.<br>10) line 10<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i == 3) {<br>            break;<br>        }<br>        printf("%d\n", i);<br>    }<br>    printf("Done\n");<br>    return 0;<br>}</pre> |

### 4. Ne yazılır? → What gets printed?

| Türkçe | English |
|---|---|
| *Predict:* `135`<br>Options: 135 · 12345 · 1<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i == 2 \|\| i == 4) {<br>            continue;<br>        }<br>        printf("%d", i);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> | *Predict:* `135`<br>Options: 135 · 12345 · 1<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i == 2 \|\| i == 4) {<br>            continue;<br>        }<br>        printf("%d", i);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 5. Hangisi? → Which one?

| Türkçe | English |
|---|---|
| *Quiz:* Kullanıcıdan sayılar okuyorsun ve 0 gelince okumayı tamamen bırakmak istiyorsun. Hangisini kullanırsın?<br>✅ `break` — Evet: `break` döngüyü bitirir, okuma durur.<br>◻️ `continue` — `continue` yalnızca bu turu atlar; döngü okumaya devam eder.<br>◻️ Hiçbiri; döngü kendisi durur — Koşul değişmedikçe döngü durmaz; bir şeyin onu bitirmesi gerekir. | *Quiz:* You're reading numbers from the user and want to stop reading completely when a 0 comes in. Which do you use?<br>✅ `break` — Yes: `break` ends the loop, so the reading stops.<br>◻️ `continue` — `continue` only skips this round; the loop keeps reading.<br>◻️ Neither; the loop stops by itself — A loop doesn't stop unless its condition changes; something has to end it. |

### 6. İlk 7'nin katı → The first multiple of 7

| Türkçe | English |
|---|---|
| 50 ile 100 arasındaki ilk 7'nin katını yazıp duran programı tamamla. Doğru çalışınca yalnızca 56 yazar. | Finish the program that prints the first multiple of 7 between 50 and 100 and then stops. When it works, it prints only 56. |
| *Fill the gap:* `break`<br>Hints: İlk katı bulunca döngünün durması gerekiyor.<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 50; i &lt;= 100; i++) {<br>        if (i % 7 == 0) {<br>            printf("%d\n", i);<br>            ___;<br>        }<br>    }<br>    return 0;<br>}</pre> | *Fill the gap:* `break`<br>Hints: Once the first multiple is found, the loop needs to stop.<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 50; i &lt;= 100; i++) {<br>        if (i % 7 == 0) {<br>            printf("%d\n", i);<br>            ___;<br>        }<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* 1'den 10'a kadar sayıları yazdır ama 3'e bölünenleri `continue` ile atla.<br>Expected: `1<br>2<br>4<br>5<br>7<br>8<br>10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 10; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Print the numbers from 1 to 10, but skip the ones divisible by 3 using `continue`.<br>Expected: `1<br>2<br>4<br>5<br>7<br>8<br>10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 10; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - `break`: döngüden tamamen çıkar.<br>- `continue`: bu turun geri kalanını atlar, döngü sürer.<br>- İkisi de genellikle bir `if` içinde kullanılır. | - `break`: leaves the loop completely.<br>- `continue`: skips the rest of this round; the loop goes on.<br>- Both are usually used inside an `if`. |

---

## ch2-t5 · C switch … case

### 1. Birçok seçenek → Many choices

| Türkçe | English |
|---|---|
| Bir değişkenin değerine göre birçok yoldan birini seçmek için `switch` kullanabilirsin:<br><br>```c<br>switch (gun) {<br>    case 1:<br>        printf("Pazartesi\n");<br>        break;<br>    default:<br>        printf("Bilinmeyen gun\n");<br>}<br>```<br><br>`case` değerleri sabit olmalıdır: bir sayı ya da `'A'` gibi bir karakter. | To pick one of many paths based on a variable's value, you can use `switch`:<br><br>```c<br>switch (day) {<br>    case 1:<br>        printf("Monday\n");<br>        break;<br>    default:<br>        printf("Unknown day\n");<br>}<br>```<br><br>`case` values must be constants: a number, or a character such as `'A'`. |

### 2. İlk switch → Your first switch

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int gun = 3;<br>    switch (gun) {<br>        case 1:<br>            printf("Pazartesi\n");<br>            break;<br>        case 2:<br>            printf("Sali\n");<br>            break;<br>        case 3:<br>            printf("Carsamba\n");<br>            break;<br>        default:<br>            printf("Bilinmeyen gun\n");<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int day = 3;<br>    switch (day) {<br>        case 1:<br>            printf("Monday\n");<br>            break;<br>        case 2:<br>            printf("Tuesday\n");<br>            break;<br>        case 3:<br>            printf("Wednesday\n");<br>            break;<br>        default:<br>            printf("Unknown day\n");<br>    }<br>    return 0;<br>}</pre> |
| `gun`'ü 7 yap: hiçbir `case` uymayınca `default` çalışır. | Set `day` to 7: when no `case` matches, `default` runs. |

### 3. Adım adım → Step by step

| Türkçe | English |
|---|---|
| `switch` doğrudan uyan `case`'e atlar. `break` ise switch'ten çıkarır. | `switch` jumps straight to the matching `case`. `break` takes you out of the switch. |
| *Step through:* 1) `not` 'B' değeriyle oluşturuldu.<br>2) `switch`: değer 'B', doğrudan `case 'B'` etiketine atlanır.<br>3) line 10<br>4) `break`: switch'ten çıkılır, `default` çalışmaz.<br>5) line 15<pre>#include &lt;stdio.h><br><br>int main() {<br>    char not = 'B';<br>    switch (not) {<br>        case 'A':<br>            printf("Harika\n");<br>            break;<br>        case 'B':<br>            printf("Iyi\n");<br>            break;<br>        default:<br>            printf("Calis\n");<br>    }<br>    return 0;<br>}</pre> | *Step through:* 1) `grade` was created with the value 'B'.<br>2) `switch`: the value is 'B', so it jumps straight to the `case 'B'` label.<br>3) line 10<br>4) `break`: the program leaves the switch; `default` doesn't run.<br>5) line 15<pre>#include &lt;stdio.h><br><br>int main() {<br>    char grade = 'B';<br>    switch (grade) {<br>        case 'A':<br>            printf("Great\n");<br>            break;<br>        case 'B':<br>            printf("Good\n");<br>            break;<br>        default:<br>            printf("Keep at it\n");<br>    }<br>    return 0;<br>}</pre> |

### 4. break unutulursa → If you forget break

| Türkçe | English |
|---|---|
| `break` yazmazsan program bir sonraki `case`'e **düşer** ve onu da çalıştırır. Bu program ne yazar? | If you don't write `break`, the program **falls through** to the next `case` and runs it too. What does this program print? |
| *Predict:* `iki<br>uc<br>diger`<br>Options: iki · iki<br>uc<br>diger · bir<br>iki<br>uc<br>diger<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 2;<br>    switch (x) {<br>        case 1:<br>            printf("bir\n");<br>        case 2:<br>            printf("iki\n");<br>        case 3:<br>            printf("uc\n");<br>        default:<br>            printf("diger\n");<br>    }<br>    return 0;<br>}</pre> | *Predict:* `two<br>three<br>other`<br>Options: two · two<br>three<br>other · one<br>two<br>three<br>other<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 2;<br>    switch (x) {<br>        case 1:<br>            printf("one\n");<br>        case 2:<br>            printf("two\n");<br>        case 3:<br>            printf("three\n");<br>        default:<br>            printf("other\n");<br>    }<br>    return 0;<br>}</pre> |

### 5. Fazladan çay → An extra cup of tea

| Türkçe | English |
|---|---|
| 1 seçilince yalnızca "Kahve" yazılmalı ama "Cay" da yazılıyor. Hatanın olduğu satırı bul. | When 1 is chosen, only "Coffee" should be printed, but "Tea" is printed too. Find the line where the mistake is. |
| *Spot the bug:* line 7 — "Kahve" yazıldıktan sonra `break;` yok. Program `case 2`'ye düşer ve "Cay" da yazılır. Bu satırdan sonra `break;` gerekir.<br>line 10: Bu `break` doğru yerde: "Cay"dan sonra switch'ten çıkar.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int secim = 1;<br>    switch (secim) {<br>        case 1:<br>            printf("Kahve\n");<br>        case 2:<br>            printf("Cay\n");<br>            break;<br>        default:<br>            printf("Su\n");<br>    }<br>    return 0;<br>}</pre> | *Spot the bug:* line 7 — There's no `break;` after "Coffee" is printed. The program falls through to `case 2` and prints "Tea" too. A `break;` is needed after this line.<br>line 10: This `break` is in the right place: it leaves the switch after "Tea".<pre>#include &lt;stdio.h><br><br>int main() {<br>    int choice = 1;<br>    switch (choice) {<br>        case 1:<br>            printf("Coffee\n");<br>        case 2:<br>            printf("Tea\n");<br>            break;<br>        default:<br>            printf("Water\n");<br>    }<br>    return 0;<br>}</pre> |

### 6. switch mi if mi? → switch or if?

| Türkçe | English |
|---|---|
| *Quiz:* Hangi durumda `switch` yerine `if` kullanmak gerekir?<br>✅ Bir sayının 18'den büyük olup olmadığını denetlerken — Doğru: `case` yalnızca tek tek sabit değerlerle eşleşir; `> 18` gibi aralıklar için `if` gerekir.<br>◻️ Menüde 1, 2, 3 seçeneklerinden birini seçerken — Bu tam `switch`'e göre bir iş: birkaç sabit değer var.<br>◻️ Bir karakterin 'E' ya da 'H' olduğunu denetlerken — `case 'E':` ve `case 'H':` ile `switch` burada da çalışır. | *Quiz:* When do you need `if` instead of `switch`?<br>✅ When checking whether a number is greater than 18 — Right: `case` only matches single constant values; for ranges like `> 18` you need `if`.<br>◻️ When choosing one of the options 1, 2, 3 in a menu — This is exactly the job for `switch`: there are a few constant values.<br>◻️ When checking whether a character is 'Y' or 'N' — `switch` works here too, with `case 'Y':` and `case 'N':`. |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `islem` karakterine göre (`+`, `-`, `*`, `/`) `a` ile `b`'nin sonucunu yazdır. `islem = '*'` için çıktı 12 olmalı.<br>Expected: `12`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 3, b = 4;<br>    char islem = '*';<br>    switch (islem) {<br>        case '+':<br>            printf("%d\n", a + b);<br>            break;<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Print the result of `a` and `b` depending on the `op` character (`+`, `-`, `*`, `/`). For `op = '*'` the output should be 12.<br>Expected: `12`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 3, b = 4;<br>    char op = '*';<br>    switch (op) {<br>        case '+':<br>            printf("%d\n", a + b);<br>            break;<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - `switch (değer)` uyan `case`'e atlar; hiçbiri uymazsa `default` çalışır.<br>- Her `case`'in sonuna `break;` yaz; yoksa bir sonrakine düşer.<br>- Aralıklar ve karmaşık koşullar için `if` kullan. | - `switch (value)` jumps to the matching `case`; if none matches, `default` runs.<br>- End every `case` with `break;`, or it falls through to the next one.<br>- Use `if` for ranges and more complex conditions. |

---

## ch2-t6 · C goto

### 1. goto nedir? → What is goto?

| Türkçe | English |
|---|---|
| `goto`, programı aynı fonksiyondaki bir **etikete** atlatır. Etiket, bir isim ve iki noktadan oluşur: `basa:`<br><br>C'de vardır ama çok az kullanılır: atlamalar çoğalınca programı okumak zorlaşır. Döngüler ve `break` neredeyse her işi daha okunur yapar. | `goto` makes the program jump to a **label** in the same function. A label is a name followed by a colon: `start:`<br><br>C has it, but it's rarely used: with many jumps, a program gets hard to read. Loops and `break` do almost everything more readably. |

### 2. Bir örnek → An example

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 1;<br>basa:<br>    printf("%d\n", i);<br>    i++;<br>    if (i &lt;= 3) {<br>        goto basa;<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 1;<br>start:<br>    printf("%d\n", i);<br>    i++;<br>    if (i &lt;= 3) {<br>        goto start;<br>    }<br>    printf("Done\n");<br>    return 0;<br>}</pre> |
| Bu program 1'den 3'e sayıyor. Aynısını bir döngüyle yazmak daha kolay okunur: | This program counts from 1 to 3. Writing the same thing with a loop is easier to read: |
| <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 3; i++) {<br>        printf("%d\n", i);<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 3; i++) {<br>        printf("%d\n", i);<br>    }<br>    printf("Done\n");<br>    return 0;<br>}</pre> |

### 3. Atlanan satır → The skipped line

| Türkçe | English |
|---|---|
| `goto` bazı satırların üzerinden atlayabilir. Bu program ne yazar? | `goto` can jump over some lines. What does this program print? |
| *Predict:* `A<br>C`<br>Options: A<br>B<br>C · A<br>C · C<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("A\n");<br>    goto son;<br>    printf("B\n");<br>son:<br>    printf("C\n");<br>    return 0;<br>}</pre> | *Predict:* `A<br>C`<br>Options: A<br>B<br>C · A<br>C · C<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("A\n");<br>    goto end;<br>    printf("B\n");<br>end:<br>    printf("C\n");<br>    return 0;<br>}</pre> |

### 4. Ne zaman? → When?

| Türkçe | English |
|---|---|
| *Quiz:* `goto` için en makul kullanım hangisi?<br>✅ İç içe birkaç döngüden tek hamlede çıkmak — Evet: `break` yalnızca bir döngüden çıkar. Bu nadir durumda `goto` bazen okunur bir çözümdür.<br>◻️ Her döngünün yerine — Döngüler aynı işi daha okunur yapar; `goto` ile yazılmış döngüyü izlemek zordur.<br>◻️ Başka bir fonksiyonun içine atlamak — `goto` yalnızca aynı fonksiyonun içindeki bir etikete atlayabilir. | *Quiz:* Which is the most sensible use of `goto`?<br>✅ Leaving several nested loops in one move — Yes: `break` only leaves one loop. In this rare case `goto` is sometimes a readable solution.<br>◻️ Instead of every loop — Loops do the same job more readably; a loop written with `goto` is hard to follow.<br>◻️ Jumping into another function — `goto` can only jump to a label inside the same function. |
| *Simpler:* `goto` bir ışınlanma gibidir: işe yarar ama çok kullanırsan kimse nerede olduğunu bilemez. | *Simpler:* `goto` is like teleporting: it works, but if you do it a lot, nobody knows where you are. |

### 5. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `goto` olmadan, bir `while` ile 1'den 3'e kadar say: her sayı ayrı satırda.<br>Expected: `1<br>2<br>3`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 1;<br>    while (i &lt; 3) {<br>        printf("%d\n", i);<br>        i++;<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Without `goto`, count from 1 to 3 with a `while`, each number on its own line.<br>Expected: `1<br>2<br>3`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 1;<br>    while (i &lt; 3) {<br>        printf("%d\n", i);<br>        i++;<br>    }<br>    return 0;<br>}</pre> |

### 6. Özet → Summary

| Türkçe | English |
|---|---|
| - `goto etiket;` aynı fonksiyondaki `etiket:` satırına atlar.<br>- Çoğu zaman bir döngü ya da `break` daha okunurdur.<br>- Okuduğun kodda görürsen tanı; kendi kodunda nadiren kullan. | - `goto label;` jumps to the `label:` line in the same function.<br>- Most of the time a loop or `break` is more readable.<br>- Recognize it when you see it in code you read; rarely use it in your own. |

---

## ch2-t7 · Karar Verme Yapıları ve Örnekler

### 1. Hepsini birleştir → Putting it all together

| Türkçe | English |
|---|---|
| Gerçek programlarda döngüler ve kararlar iç içe kullanılır: bir döngünün her turunda bir `if` karar verir. Bu derste bunları birlikte kullanacaksın. | In real programs, loops and decisions are nested: in every round of a loop, an `if` makes a decision. In this lesson you'll use them together. |

### 2. Çiftleri say → Count the even numbers

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayac = 0;<br>    for (int i = 1; i &lt;= 10; i++) {<br>        if (i % 2 == 0) {<br>            sayac++;<br>        }<br>    }<br>    printf("%d cift sayi var\n", sayac);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int count = 0;<br>    for (int i = 1; i &lt;= 10; i++) {<br>        if (i % 2 == 0) {<br>            count++;<br>        }<br>    }<br>    printf("%d even numbers\n", count);<br>    return 0;<br>}</pre> |
| Programı 3'e bölünenleri sayacak şekilde değiştir. | Change the program so it counts the numbers divisible by 3. |

### 3. En büyüğü bul → Find the largest

| Türkçe | English |
|---|---|
| Üç sayının en büyüğünü bulmanın bir yolu: ilkini en büyük say, sonra diğerlerini onunla karşılaştır. | One way to find the largest of three numbers: treat the first as the largest, then compare the others with it. |
| *Step through:* 1) Üç sayı oluşturuldu.<br>2) Şimdilik en büyük `a`.<br>3) 12 > 7 doğru.<br>4) line 7<br>5) 9 > 12 yanlış; blok atlanır.<br>6) line 12<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7, b = 12, c = 9;<br>    int enBuyuk = a;<br>    if (b > enBuyuk) {<br>        enBuyuk = b;<br>    }<br>    if (c > enBuyuk) {<br>        enBuyuk = c;<br>    }<br>    printf("%d\n", enBuyuk);<br>    return 0;<br>}</pre> | *Step through:* 1) Three numbers were created.<br>2) For now, `a` is the largest.<br>3) 12 > 7 is true.<br>4) line 7<br>5) 9 > 12 is false; the block is skipped.<br>6) line 12<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7, b = 12, c = 9;<br>    int largest = a;<br>    if (b > largest) {<br>        largest = b;<br>    }<br>    if (c > largest) {<br>        largest = c;<br>    }<br>    printf("%d\n", largest);<br>    return 0;<br>}</pre> |

### 4. Fizz'e ısınma → Warming up for Fizz

| Türkçe | English |
|---|---|
| Bu program ne yazar? | What does this program print? |
| *Predict:* `1<br>2<br>Fizz<br>4<br>5<br>Fizz`<br>Options: 1<br>2<br>Fizz<br>4<br>5<br>Fizz · 1<br>2<br>3<br>4<br>5<br>6 · Fizz<br>Fizz<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 6; i++) {<br>        if (i % 3 == 0) {<br>            printf("Fizz\n");<br>        } else {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> | *Predict:* `1<br>2<br>Fizz<br>4<br>5<br>Fizz`<br>Options: 1<br>2<br>Fizz<br>4<br>5<br>Fizz · 1<br>2<br>3<br>4<br>5<br>6 · Fizz<br>Fizz<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 6; i++) {<br>        if (i % 3 == 0) {<br>            printf("Fizz\n");<br>        } else {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> |

### 5. Hangi yol? → Which path?

| Türkçe | English |
|---|---|
| Koşulların sırası önemlidir: 15 hem 3'e hem 5'e bölünür. Önce `% 15` denetlendiği için 15'te ne yazılıyor? Sayıyı değiştirip dene. | The order of the conditions matters: 15 is divisible by both 3 and 5. Since `% 15` is checked first, what's printed for 15? Change the number and try it. |
| *if/else flow:* `sayi % 15 == 0` → FizzBuzz · `sayi % 3 == 0` → Fizz · `sayi % 5 == 0` → Buzz · else → (sayinin kendisi) (sayi from 1 to 30) | *if/else flow:* `number % 15 == 0` → FizzBuzz · `number % 3 == 0` → Fizz · `number % 5 == 0` → Buzz · else → (the number itself) (number from 1 to 30) |

### 6. İç içe kur → Build it nested

| Türkçe | English |
|---|---|
| 1'den 5'e kadar sayılardan yalnızca 2'den büyükleri yazan programı kur. Girintiye dikkat: `if`, döngünün içinde. Bir satır bu programa ait değil. | Build the program that prints only the numbers from 1 to 5 that are greater than 2. Watch the indentation: the `if` is inside the loop. One line doesn't belong in this program. |
| *Put the lines in order:* distractors `if (i < 2) {`<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i > 2) {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:* distractors `if (i < 2) {`<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i > 2) {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* 1'den 20'ye kadar hem 2'ye hem 3'e bölünen sayıları yazdır: her biri ayrı satırda.<br>Expected: `6<br>12<br>18`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 20; i++) {<br>        if (i % 2 == 0) {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Print the numbers from 1 to 20 that are divisible by both 2 and 3, each on its own line.<br>Expected: `6<br>12<br>18`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 20; i++) {<br>        if (i % 2 == 0) {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Döngü tekrar eder, `if` karar verir; ikisi birlikte çoğu problemi çözer.<br>- Koşulların sırası önemlidir: daha özel olanı önce denetle.<br>- "Şimdiye kadarki en büyük" gibi bir değişken, döngüde ya da adım adım güncellenir. | - A loop repeats, an `if` decides; together they solve most problems.<br>- The order of conditions matters: check the more specific one first.<br>- A variable like "the largest so far" is updated in a loop or step by step. |
| *In your own words:* FizzBuzz'da neden önce 15'e bölünmeyi denetliyoruz? Kendi cümlenle anlat. | *In your own words:* Why do we check for divisibility by 15 first in FizzBuzz? Explain it in your own words. |

---

## ch3-t1 · C ile Fonksiyonlara Giriş

### 1. Neden fonksiyon? → Why functions?

| Türkçe | English |
|---|---|
| Bir [[function\|fonksiyon]], adı olan bir kod parçasıdır. Bir kez yazarsın, istediğin kadar çağırırsın. `main` de bir fonksiyondur: program oradan başlar.<br><br>Fonksiyonlar uzun programları küçük, anlaşılır parçalara böler. | A [[function]] is a piece of code with a name. You write it once and call it as often as you like. `main` is a function too: the program starts there.<br><br>Functions split long programs into small pieces that are easy to understand. |
| *Simpler:* Fonksiyon bir tarif gibidir: "kek yap" dediğinde adımları tek tek söylemene gerek kalmaz; tarif zaten yazılıdır. | *Simpler:* A function is like a recipe: when you say "bake a cake", you don't need to list every step; the recipe is already written down. |

### 2. İlk fonksiyonun → Your first function

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>void selamla() {<br>    printf("Merhaba!\n");<br>}<br><br>int main() {<br>    selamla();<br>    selamla();<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>void greet() {<br>    printf("Hello!\n");<br>}<br><br>int main() {<br>    greet();<br>    greet();<br>    return 0;<br>}</pre> |
| `void`, bu fonksiyonun bir değer döndürmediğini söyler. `selamla();` satırını bir kez daha ekleyip çalıştır. | `void` says this function doesn't return a value. Add one more `greet();` line and run it. |

### 3. Değer döndürmek → Returning a value

| Türkçe | English |
|---|---|
| Bir fonksiyon `return` ile bir değer geri verebilir. Parantez içindeki `int n` bir **parametredir**: çağırırken verdiğin değer ona yazılır. | A function can give back a value with `return`. The `int n` in the parentheses is a **parameter**: the value you pass when calling it is written into it. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int kare(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    int s = kare(4);<br>    printf("%d\n", s);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int square(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    int s = square(4);<br>    printf("%d\n", s);<br>    return 0;<br>}</pre> |

### 4. Çağrıyı izle → Follow the call

| Türkçe | English |
|---|---|
| `kare(4)` çağrılınca ne oluyor? Her fonksiyon çağrısı kendi değişkenleriyle gelir; `main` o sırada bekler. | What happens when `square(4)` is called? Every function call comes with its own variables; meanwhile `main` waits. |
| *Step through:* 1) `main` çalışıyor; `kare(4)` çağrılacak. `s` henüz bir değer almadı.<br>2) `kare` çağrıldı: `n` 4 oldu. `main` bekliyor.<br>3) `kare` 16 döndürdü; değer `s`'ye yazıldı. `kare`'nin `n`'i artık yok.<br>4) line 9<br>5) line 10<pre>#include &lt;stdio.h><br><br>int kare(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    int s = kare(4);<br>    printf("%d\n", s);<br>    return 0;<br>}</pre> | *Step through:* 1) `main` is running; `square(4)` is about to be called. `s` has no value yet.<br>2) `square` was called: `n` became 4. `main` is waiting.<br>3) `square` returned 16; the value was written into `s`. `square`'s `n` is gone now.<br>4) line 9<br>5) line 10<pre>#include &lt;stdio.h><br><br>int square(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    int s = square(4);<br>    printf("%d\n", s);<br>    return 0;<br>}</pre> |

### 5. İç içe çağrı → Nested calls

| Türkçe | English |
|---|---|
| Bir fonksiyonun sonucu başka bir çağrıya verilebilir. İçteki önce çalışır. Bu program ne yazar? | A function's result can be passed to another call. The inner one runs first. What does this program print? |
| *Predict:* `12`<br>Options: 6 · 12 · 9<pre>#include &lt;stdio.h><br><br>int ikiKati(int x) {<br>    return x * 2;<br>}<br><br>int main() {<br>    printf("%d\n", ikiKati(ikiKati(3)));<br>    return 0;<br>}</pre> | *Predict:* `12`<br>Options: 6 · 12 · 9<pre>#include &lt;stdio.h><br><br>int twice(int x) {<br>    return x * 2;<br>}<br><br>int main() {<br>    printf("%d\n", twice(twice(3)));<br>    return 0;<br>}</pre> |

### 6. void ne demek? → What does void mean?

| Türkçe | English |
|---|---|
| *Quiz:* `void cizgiCiz()` diye tanımlanmış bir fonksiyon için hangisi doğru?<br>✅ Bir değer döndürmez; yalnızca bir iş yapar. — Evet: `void` "boş" demektir; `return` ile bir değer vermez.<br>◻️ 0 döndürür. — Hiçbir şey döndürmez; `int x = cizgiCiz();` yazmak hatadır.<br>◻️ Hiç çağrılamaz. — Çağrılabilir: `cizgiCiz();` yazman yeterli. | *Quiz:* Which is true for a function declared as `void drawLine()`?<br>✅ It doesn't return a value; it only does a job. — Yes: `void` means "empty"; it doesn't give back a value with `return`.<br>◻️ It returns 0. — It returns nothing; writing `int x = drawLine();` is an error.<br>◻️ It can never be called. — It can be called: just write `drawLine();`. |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `kup` fonksiyonu bir sayının küpünü döndürsün. `kup(3)` için çıktı 27 olmalı.<br>Expected: `27`<pre>#include &lt;stdio.h><br><br>int kup(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    printf("%d\n", kup(3));<br>    return 0;<br>}</pre> | *Challenge:* Make the `cube` function return the cube of a number. For `cube(3)` the output should be 27.<br>Expected: `27`<pre>#include &lt;stdio.h><br><br>int cube(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    printf("%d\n", cube(3));<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Fonksiyon: `dönüş_tipi ad(parametreler) { ... }`<br>- `return değer;` sonucu geri verir; `void` fonksiyon bir şey döndürmez.<br>- Her çağrının kendi değişkenleri vardır; çağrı bitince silinir.<br>- İç içe çağrıda içteki önce çalışır. | - Function: `return_type name(parameters) { ... }`<br>- `return value;` gives back the result; a `void` function returns nothing.<br>- Every call has its own variables; they're removed when the call ends.<br>- In nested calls, the inner one runs first. |

---

## ch3-t2 · C ile Kullanıcı tanımlı fonksiyonlar

### 1. Bir fonksiyonun parçaları → The parts of a function

| Türkçe | English |
|---|---|
| ```c<br>int topla(int a, int b) {<br>    return a + b;<br>}<br>```<br><br>- `int`: dönüş tipi<br>- `topla`: ad<br>- `int a, int b`: parametreler<br>- `{ ... }`: gövde<br><br>Fonksiyonu `main`'den sonra yazmak istersen, önce bir **prototip** (bildirim) yazarsın: `int topla(int a, int b);` | ```c<br>int sum(int a, int b) {<br>    return a + b;<br>}<br>```<br><br>- `int`: the return type<br>- `sum`: the name<br>- `int a, int b`: the parameters<br>- `{ ... }`: the body<br><br>If you want to write the function after `main`, you first write a **prototype** (a declaration): `int sum(int a, int b);` |

### 2. Prototip → Prototype

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int topla(int a, int b);<br><br>int main() {<br>    printf("%d\n", topla(2, 3));<br>    return 0;<br>}<br><br>int topla(int a, int b) {<br>    return a + b;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int sum(int a, int b);<br><br>int main() {<br>    printf("%d\n", sum(2, 3));<br>    return 0;<br>}<br><br>int sum(int a, int b) {<br>    return a + b;<br>}</pre> |
| Prototip satırını silip derlemeyi dene: derleyici `topla`'yı tanımadığını söyler. | Delete the prototype line and try compiling: the compiler says it doesn't know `sum`. |

### 3. Küçük olanı döndür → Return the smaller one

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int kucuk(int a, int b) {<br>    if (a &lt; b) {<br>        return a;<br>    }<br>    return b;<br>}<br><br>int main() {<br>    printf("%d\n", kucuk(8, 3));<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int smaller(int a, int b) {<br>    if (a &lt; b) {<br>        return a;<br>    }<br>    return b;<br>}<br><br>int main() {<br>    printf("%d\n", smaller(8, 3));<br>    return 0;<br>}</pre> |
| `return` çalıştığı anda fonksiyon biter; bu yüzden `else` gerekmiyor. | The function ends the moment `return` runs; that's why no `else` is needed. |

### 4. Bir kopya gider → A copy is passed

| Türkçe | English |
|---|---|
| Fonksiyona bir değişken verdiğinde, değerinin **kopyası** gider. Bu program ne yazar? | When you pass a variable to a function, a **copy** of its value is passed. What does this program print? |
| *Predict:* `5`<br>Options: 5 · 6 · 0<pre>#include &lt;stdio.h><br><br>void artir(int x) {<br>    x = x + 1;<br>}<br><br>int main() {<br>    int a = 5;<br>    artir(a);<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> | *Predict:* `5`<br>Options: 5 · 6 · 0<pre>#include &lt;stdio.h><br><br>void increase(int x) {<br>    x = x + 1;<br>}<br><br>int main() {<br>    int a = 5;<br>    increase(a);<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> |

### 5. Kopyayı izle → Follow the copy

| Türkçe | English |
|---|---|
| *Step through:* 1) `a` 5 ile oluşturuldu.<br>2) `artir(a)`: `x`, `a`'nın kopyası olarak 5 aldı.<br>3) `x` 6 oldu. `a` değişmedi: ikisi ayrı kutular.<br>4) `artir` bitti, `x` silindi. `a` hâlâ 5.<br>5) line 11<pre>#include &lt;stdio.h><br><br>void artir(int x) {<br>    x = x + 1;<br>}<br><br>int main() {<br>    int a = 5;<br>    artir(a);<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> | *Step through:* 1) `a` was created with 5.<br>2) `increase(a)`: `x` got 5 as a copy of `a`.<br>3) `x` became 6. `a` didn't change: they're separate boxes.<br>4) `increase` ended and `x` was removed. `a` is still 5.<br>5) line 11<pre>#include &lt;stdio.h><br><br>void increase(int x) {<br>    x = x + 1;<br>}<br><br>int main() {<br>    int a = 5;<br>    increase(a);<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> |
| *Simpler:* Arkadaşına ödevinin fotokopisini verirsin; o fotokopiye ne yazarsa yazsın, senin defterin değişmez. | *Simpler:* You give a friend a photocopy of your homework; whatever they write on the copy, your own notebook doesn't change. |

### 6. İki katı değil → Not double

| Türkçe | English |
|---|---|
| `kare(5)` 25 yerine 10 veriyor. Hatalı satırı bul. | `square(5)` gives 10 instead of 25. Find the wrong line. |
| *Spot the bug:* line 4 — `n * 2` sayının iki katıdır. Kare için sayıyı kendisiyle çarp: `n * n`.<br>line 8: Çağrı doğru: `kare`'ye 5 gönderiliyor.<pre>#include &lt;stdio.h><br><br>int kare(int n) {<br>    return n * 2;<br>}<br><br>int main() {<br>    printf("%d\n", kare(5));<br>    return 0;<br>}</pre> | *Spot the bug:* line 4 — `n * 2` is double the number. For the square, multiply the number by itself: `n * n`.<br>line 8: The call is right: 5 is passed to `square`.<pre>#include &lt;stdio.h><br><br>int square(int n) {<br>    return n * 2;<br>}<br><br>int main() {<br>    printf("%d\n", square(5));<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `mutlak` fonksiyonu bir sayının mutlak değerini döndürsün. `mutlak(-7)` için çıktı 7 olmalı.<br>Expected: `7`<pre>#include &lt;stdio.h><br><br>int mutlak(int n) {<br>    return n;<br>}<br><br>int main() {<br>    printf("%d\n", mutlak(-7));<br>    return 0;<br>}</pre> | *Challenge:* Make the `absolute` function return a number's absolute value. For `absolute(-7)` the output should be 7.<br>Expected: `7`<pre>#include &lt;stdio.h><br><br>int absolute(int n) {<br>    return n;<br>}<br><br>int main() {<br>    printf("%d\n", absolute(-7));<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Dönüş tipi, ad, parametreler, gövde.<br>- `main`'den sonra tanımlanan fonksiyon için önce prototip yaz.<br>- Parametreler kopyadır: fonksiyon içindeki değişiklik çağıranın değişkenini değiştirmez.<br>- `return` fonksiyonu hemen bitirir. | - Return type, name, parameters, body.<br>- For a function defined after `main`, write a prototype first.<br>- Parameters are copies: changing them inside the function doesn't change the caller's variable.<br>- `return` ends the function immediately. |

---

## ch3-t3 · C Fonksiyon Türleri

### 1. Dört tür → Four kinds

| Türkçe | English |
|---|---|
| Fonksiyonlar, bir şey alıp almadıklarına ve bir şey döndürüp döndürmediklerine göre dört türlüdür:<br><br>- Almaz, döndürmez: `void cizgi()`<br>- Alır, döndürmez: `void yaz(int n)`<br>- Almaz, döndürür: `int sansliSayi()`<br>- Alır, döndürür: `int us(int taban, int kuvvet)` | Functions come in four kinds, depending on whether they take something and whether they return something:<br><br>- Takes nothing, returns nothing: `void line()`<br>- Takes, returns nothing: `void show(int n)`<br>- Takes nothing, returns: `int luckyNumber()`<br>- Takes and returns: `int power(int base, int exponent)` |

### 2. Hepsi bir arada → All together

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>void cizgi() {<br>    printf("----------\n");<br>}<br><br>void yaz(int n) {<br>    printf("Sayi: %d\n", n);<br>}<br><br>int sansliSayi() {<br>    return 7;<br>}<br><br>int main() {<br>    cizgi();<br>    yaz(sansliSayi());<br>    cizgi();<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>void line() {<br>    printf("----------\n");<br>}<br><br>void show(int n) {<br>    printf("Number: %d\n", n);<br>}<br><br>int luckyNumber() {<br>    return 7;<br>}<br><br>int main() {<br>    line();<br>    show(luckyNumber());<br>    line();<br>    return 0;<br>}</pre> |

### 3. Üs alma → Raising to a power

| Türkçe | English |
|---|---|
| Bir döngüyle üs alan bir fonksiyon. `us(3, 2)` çağrısını adım adım izle. | A function that raises a number to a power with a loop. Follow the call `power(3, 2)` step by step. |
| *Step through:* 1) `us(3, 2)` çağrılıyor.<br>2) `taban` 3, `kuvvet` 2. `sonuc` 1 ile başlar.<br>3) 1. tur: sonuc = 1 * 3.<br>4) 2. tur: sonuc = 3 * 3.<br>5) `i` 2 oldu; 2 < 2 yanlış. `sonuc` döndürülüyor.<br>6) `us` 9 döndürdü; `printf` yazdı.<pre>#include &lt;stdio.h><br><br>int us(int taban, int kuvvet) {<br>    int sonuc = 1;<br>    for (int i = 0; i &lt; kuvvet; i++) {<br>        sonuc *= taban;<br>    }<br>    return sonuc;<br>}<br><br>int main() {<br>    printf("%d\n", us(3, 2));<br>    return 0;<br>}</pre> | *Step through:* 1) `power(3, 2)` is being called.<br>2) `base` is 3, `exponent` is 2. `result` starts at 1.<br>3) Round 1: result = 1 * 3.<br>4) Round 2: result = 3 * 3.<br>5) `i` became 2; 2 < 2 is false. `result` is returned.<br>6) `power` returned 9; `printf` printed it.<pre>#include &lt;stdio.h><br><br>int power(int base, int exponent) {<br>    int result = 1;<br>    for (int i = 0; i &lt; exponent; i++) {<br>        result *= base;<br>    }<br>    return result;<br>}<br><br>int main() {<br>    printf("%d\n", power(3, 2));<br>    return 0;<br>}</pre> |

### 4. Hangi tür? → Which kind?

| Türkçe | English |
|---|---|
| *Quiz:* Bir sayı alıp ekrana o kadar yıldız çizen fonksiyon hangi türdür?<br>✅ Alır, döndürmez: `void yildiz(int n)` — Evet: bir sayı alıyor, işi ekrana çizmek; geri bir değer vermesi gerekmiyor.<br>◻️ Almaz, döndürür: `int yildiz()` — Kaç yıldız çizeceğini bilmesi için bir sayı alması gerekir.<br>◻️ Alır, döndürür: `int yildiz(int n)` — Olabilir ama gereksiz: çizim için bir sonuç döndürmesi gerekmiyor. | *Quiz:* A function takes a number and draws that many stars on the screen. Which kind is it?<br>✅ Takes, returns nothing: `void stars(int n)` — Yes: it takes a number and its job is drawing on the screen; it doesn't need to give a value back.<br>◻️ Takes nothing, returns: `int stars()` — It needs a number to know how many stars to draw.<br>◻️ Takes and returns: `int stars(int n)` — Possible but unnecessary: drawing doesn't need to return a result. |

### 5. Bölüm küsuratı → The dropped fraction

| Türkçe | English |
|---|---|
| *Predict:* `3`<br>Options: 3 · 3.5 · 4<pre>#include &lt;stdio.h><br><br>int yariyaBol(int n) {<br>    return n / 2;<br>}<br><br>void yaz(int n) {<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    yaz(yariyaBol(7));<br>    return 0;<br>}</pre> | *Predict:* `3`<br>Options: 3 · 3.5 · 4<pre>#include &lt;stdio.h><br><br>int half(int n) {<br>    return n / 2;<br>}<br><br>void show(int n) {<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    show(half(7));<br>    return 0;<br>}</pre> |

### 6. Tipleri yaz → Write the types

| Türkçe | English |
|---|---|
| İki fonksiyonun dönüş tiplerini yaz. Doğru olunca program 7 yazar. | Write the return types of the two functions. When they're right, the program prints 7. |
| *Fill the gap:* `int`, `void`<br>Hints: `topla` bir tam sayı döndürüyor. · `yazdir` yalnızca yazıyor, bir şey döndürmüyor.<pre>#include &lt;stdio.h><br><br>___ topla(int a, int b) {<br>    return a + b;<br>}<br><br>___ yazdir(int n) {<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    yazdir(topla(2, 5));<br>    return 0;<br>}</pre> | *Fill the gap:* `int`, `void`<br>Hints: `sum` returns a whole number. · `printNumber` only prints; it doesn't return anything.<pre>#include &lt;stdio.h><br><br>___ sum(int a, int b) {<br>    return a + b;<br>}<br><br>___ printNumber(int n) {<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    printNumber(sum(2, 5));<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `ortalama(4, 7)` ondalıklı sonucu döndürsün: çıktı 5.50 olmalı. (İpucu: tam sayı bölmesi.)<br>Expected: `5.50`<pre>#include &lt;stdio.h><br><br>double ortalama(int a, int b) {<br>    return (a + b) / 2;<br>}<br><br>int main() {<br>    printf("%.2f\n", ortalama(4, 7));<br>    return 0;<br>}</pre> | *Challenge:* Make `average(4, 7)` return the decimal result: the output should be 5.50. (Hint: whole-number division.)<br>Expected: `5.50`<pre>#include &lt;stdio.h><br><br>double average(int a, int b) {<br>    return (a + b) / 2;<br>}<br><br>int main() {<br>    printf("%.2f\n", average(4, 7));<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Fonksiyon bir şey alabilir (parametre) ve bir şey döndürebilir (`return`).<br>- Döndürmeyenin tipi `void`'dur.<br>- Ondalıklı sonuç döndürmek için `double` kullan ve tam sayı bölmesine dikkat et. | - A function can take something (parameters) and return something (`return`).<br>- A function that returns nothing has the type `void`.<br>- To return a decimal result, use `double` and watch out for whole-number division. |

---

## ch3-t4 · C Özyineleme

### 1. Kendini çağıran fonksiyon → A function that calls itself

| Türkçe | English |
|---|---|
| Bir fonksiyon kendini çağırabilir: buna **özyineleme** denir. Her çağrı problemi biraz küçültür. Sonunda bir **durma koşulu** gelir ve çağrılar geri döner.<br><br>```c<br>int topla(int n) {<br>    if (n == 0) {<br>        return 0;      // durma koşulu<br>    }<br>    return n + topla(n - 1);<br>}<br>``` | A function can call itself: this is called **recursion**. Each call makes the problem a little smaller. In the end a **stopping condition** is reached and the calls return.<br><br>```c<br>int sum(int n) {<br>    if (n == 0) {<br>        return 0;      // stopping condition<br>    }<br>    return n + sum(n - 1);<br>}<br>``` |
| *Simpler:* Matruşka bebekleri gibi: her bebeğin içinde daha küçük bir bebek var; en küçüğe gelince açmayı bırakırsın. | *Simpler:* Like nesting dolls: inside every doll there's a smaller one; when you reach the smallest, you stop opening. |

### 2. Geri sayım → Countdown

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>void geriSay(int n) {<br>    if (n == 0) {<br>        printf("Kalkis!\n");<br>        return;<br>    }<br>    printf("%d\n", n);<br>    geriSay(n - 1);<br>}<br><br>int main() {<br>    geriSay(3);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>void countdown(int n) {<br>    if (n == 0) {<br>        printf("Liftoff!\n");<br>        return;<br>    }<br>    printf("%d\n", n);<br>    countdown(n - 1);<br>}<br><br>int main() {<br>    countdown(3);<br>    return 0;<br>}</pre> |

### 3. Çağrı yığını → The call stack

| Türkçe | English |
|---|---|
| Her çağrı yığına yeni bir kopya ekler ve bir sonrakini bekler. Durma koşuluna gelince kopyalar sırayla geri döner. | Each call adds a new copy to the stack and waits for the next one. When the stopping condition is reached, the copies return one by one. |
| *Step through:* 1) `topla(3)` çağrılıyor.<br>2) n = 3: 3 == 0 yanlış.<br>3) 3 + topla(2) hesaplanacak: önce `topla(2)` çağrılır; bu kopya bekler.<br>4) Yeni bir kopya: n = 2.<br>5) 2 + topla(1): bir kopya daha.<br>6) n = 1.<br>7) 1 + topla(0).<br>8) n = 0: durma koşulu doğru.<br>9) 0 döndürülür; artık çağrılar geri dönmeye başlar.<br>10) 1 + 0 = 1 döndürülür.<br>11) 2 + 1 = 3 döndürülür.<br>12) 3 + 3 = 6 döndürülür.<br>13) `topla(3)` 6 döndürdü.<pre>#include &lt;stdio.h><br><br>int topla(int n) {<br>    if (n == 0) {<br>        return 0;<br>    }<br>    return n + topla(n - 1);<br>}<br><br>int main() {<br>    printf("%d\n", topla(3));<br>    return 0;<br>}</pre> | *Step through:* 1) `sum(3)` is being called.<br>2) n = 3: 3 == 0 is false.<br>3) 3 + sum(2) needs working out: first `sum(2)` is called; this copy waits.<br>4) A new copy: n = 2.<br>5) 2 + sum(1): one more copy.<br>6) n = 1.<br>7) 1 + sum(0).<br>8) n = 0: the stopping condition is true.<br>9) 0 is returned; now the calls start returning.<br>10) 1 + 0 = 1 is returned.<br>11) 2 + 1 = 3 is returned.<br>12) 3 + 3 = 6 is returned.<br>13) `sum(3)` returned 6.<pre>#include &lt;stdio.h><br><br>int sum(int n) {<br>    if (n == 0) {<br>        return 0;<br>    }<br>    return n + sum(n - 1);<br>}<br><br>int main() {<br>    printf("%d\n", sum(3));<br>    return 0;<br>}</pre> |

### 4. Ne yazılır? → What gets printed?

| Türkçe | English |
|---|---|
| *Predict:* `1<br>2<br>3`<br>Options: 3<br>2<br>1 · 1<br>2<br>3 · 3<pre>#include &lt;stdio.h><br><br>void yaz(int n) {<br>    if (n == 0) {<br>        return;<br>    }<br>    yaz(n - 1);<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    yaz(3);<br>    return 0;<br>}</pre> | *Predict:* `1<br>2<br>3`<br>Options: 3<br>2<br>1 · 1<br>2<br>3 · 3<pre>#include &lt;stdio.h><br><br>void show(int n) {<br>    if (n == 0) {<br>        return;<br>    }<br>    show(n - 1);<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    show(3);<br>    return 0;<br>}</pre> |
| *Simpler:* `printf` çağrıdan **sonra** geliyor: önce en derindeki çağrı (n = 1) yazar, sonra geri dönerken diğerleri. | *Simpler:* The `printf` comes **after** the call: the deepest call (n = 1) prints first, then the others as they return. |

### 5. Durmayan çağrı → A call that never stops

| Türkçe | English |
|---|---|
| Bu program hiç bitmiyor (ya da çöküyor). Hatalı satırı bul. | This program never ends (or it crashes). Find the wrong line. |
| *Spot the bug:* line 4 — Durma koşulu yok: `topla` kendini sonsuza kadar çağırır. Bu satırdan önce `if (n == 0) { return 0; }` gerekir.<br>line 8: Çağrı doğru; sorun fonksiyonun içinde.<pre>#include &lt;stdio.h><br><br>int topla(int n) {<br>    return n + topla(n - 1);<br>}<br><br>int main() {<br>    printf("%d\n", topla(3));<br>    return 0;<br>}</pre> | *Spot the bug:* line 4 — There's no stopping condition: `sum` calls itself forever. Before this line you need `if (n == 0) { return 0; }`.<br>line 8: The call is right; the problem is inside the function.<pre>#include &lt;stdio.h><br><br>int sum(int n) {<br>    return n + sum(n - 1);<br>}<br><br>int main() {<br>    printf("%d\n", sum(3));<br>    return 0;<br>}</pre> |

### 6. Olmazsa olmaz → A must-have

| Türkçe | English |
|---|---|
| *Quiz:* Her özyinelemeli fonksiyonda mutlaka ne olmalı?<br>✅ Kendini çağırmadan döndüğü bir durma koşulu — Evet: yoksa çağrılar hiç bitmez ve program çöker.<br>◻️ Bir döngü — Özyineleme döngünün yerini tutar; ayrıca döngü gerekmez.<br>◻️ Global bir değişken — Gerekmez: her çağrının kendi parametreleri vardır. | *Quiz:* What must every recursive function have?<br>✅ A stopping condition where it returns without calling itself — Yes: otherwise the calls never end and the program crashes.<br>◻️ A loop — Recursion takes the place of a loop; no extra loop is needed.<br>◻️ A global variable — Not needed: every call has its own parameters. |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `us(taban, kuvvet)` özyinelemeyle üs alsın: `us(2, 10)` için çıktı 1024 olmalı.<br>Expected: `1024`<pre>#include &lt;stdio.h><br><br>int us(int taban, int kuvvet) {<br>    if (kuvvet == 0) {<br>        return 1;<br>    }<br>    return taban + us(taban, kuvvet - 1);<br>}<br><br>int main() {<br>    printf("%d\n", us(2, 10));<br>    return 0;<br>}</pre> | *Challenge:* Make `power(base, exponent)` work out the power with recursion: for `power(2, 10)` the output should be 1024.<br>Expected: `1024`<pre>#include &lt;stdio.h><br><br>int power(int base, int exponent) {<br>    if (exponent == 0) {<br>        return 1;<br>    }<br>    return base + power(base, exponent - 1);<br>}<br><br>int main() {<br>    printf("%d\n", power(2, 10));<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Özyineleme: fonksiyon kendini daha küçük bir problemle çağırır.<br>- Durma koşulu şart.<br>- Her çağrı yığına kendi kopyasıyla eklenir; dönüşler ters sırada olur. | - Recursion: a function calls itself with a smaller problem.<br>- A stopping condition is a must.<br>- Every call is added to the stack with its own copy; they return in reverse order. |
| *In your own words:* Özyinelemede durma koşulu neden gerekli? Bir örnekle anlat. | *In your own words:* Why does recursion need a stopping condition? Explain it with an example. |

---

## ch3-t5 · C Depolama Sınıfı

### 1. Değişken nerede yaşar? → Where does a variable live?

| Türkçe | English |
|---|---|
| Bir değişken tanımlandığı [[block\|bloğun]] içinde yaşar:<br><br>- **Yerel** değişken: bir fonksiyonun ya da bloğun içinde. Blok bitince silinir.<br>- **Global** değişken: tüm fonksiyonların dışında. Program boyunca yaşar ve her yerden görülür.<br><br>C'de dört depolama sınıfı vardır: `auto` (yerellerin varsayılanı), `static`, `extern` ve `register`. | A variable lives inside the [[block]] it's declared in:<br><br>- A **local** variable: inside a function or a block. It's removed when the block ends.<br>- A **global** variable: outside all functions. It lives as long as the program and can be seen from everywhere.<br><br>C has four storage classes: `auto` (the default for locals), `static`, `extern` and `register`. |

### 2. Yerel ve global → Local and global

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int sayac = 0;<br><br>void artir() {<br>    sayac++;<br>}<br><br>int main() {<br>    artir();<br>    artir();<br>    printf("%d\n", sayac);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int counter = 0;<br><br>void increase() {<br>    counter++;<br>}<br><br>int main() {<br>    increase();<br>    increase();<br>    printf("%d\n", counter);<br>    return 0;<br>}</pre> |
| `sayac` global olduğu için `artir` onu değiştirebiliyor. Global değişkenleri az kullan: kimin değiştirdiğini izlemek zorlaşır. | Because `counter` is global, `increase` can change it. Use global variables sparingly: it gets hard to track who changes them. |

### 3. static: hatırlayan yerel → static: a local that remembers

| Türkçe | English |
|---|---|
| `static` yerel bir değişken yalnızca bir kez oluşturulur ve çağrılar arasında değerini korur. | A `static` local variable is created only once and keeps its value between calls. |
| *Step through:* 1) `say()` ilk kez çağrılıyor.<br>2) `static int kez = 0;` yalnızca bir kez çalışır; şimdi `kez` 1.<br>3) line 6<br>4) `say()` bitti ama `kez` silinmedi; ikinci kez çağrılıyor.<br>5) `kez` yeniden 0 olmadı: 1'den 2'ye çıktı.<br>6) line 6<br>7) line 12<pre>#include &lt;stdio.h><br><br>void say() {<br>    static int kez = 0;<br>    kez++;<br>    printf("%d. kez\n", kez);<br>}<br><br>int main() {<br>    say();<br>    say();<br>    return 0;<br>}</pre> | *Step through:* 1) `count()` is called for the first time.<br>2) `static int times = 0;` runs only once; now `times` is 1.<br>3) line 6<br>4) `count()` ended, but `times` wasn't removed; it's called a second time.<br>5) `times` didn't go back to 0: it went from 1 to 2.<br>6) line 6<br>7) line 12<pre>#include &lt;stdio.h><br><br>void count() {<br>    static int times = 0;<br>    times++;<br>    printf("call %d\n", times);<br>}<br><br>int main() {<br>    count();<br>    count();<br>    return 0;<br>}</pre> |

### 4. static mi değil mi? → static or not?

| Türkçe | English |
|---|---|
| *Predict:* `1 1 1 1 2 3`<br>Options: 1 1 1 1 2 3 · 1 2 3 1 2 3 · 1 1 1 1 1 1<pre>#include &lt;stdio.h><br><br>void a() {<br>    int x = 0;<br>    x++;<br>    printf("%d ", x);<br>}<br><br>void b() {<br>    static int y = 0;<br>    y++;<br>    printf("%d ", y);<br>}<br><br>int main() {<br>    a();<br>    a();<br>    a();<br>    b();<br>    b();<br>    b();<br>    printf("\n");<br>    return 0;<br>}</pre> | *Predict:* `1 1 1 1 2 3`<br>Options: 1 1 1 1 2 3 · 1 2 3 1 2 3 · 1 1 1 1 1 1<pre>#include &lt;stdio.h><br><br>void a() {<br>    int x = 0;<br>    x++;<br>    printf("%d ", x);<br>}<br><br>void b() {<br>    static int y = 0;<br>    y++;<br>    printf("%d ", y);<br>}<br><br>int main() {<br>    a();<br>    a();<br>    a();<br>    b();<br>    b();<br>    b();<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 5. Bloğun dışında → Outside the block

| Türkçe | English |
|---|---|
| Bu program derlenmiyor. Hatalı satırı bul. | This program doesn't compile. Find the wrong line. |
| *Spot the bug:* line 8 — `sonuc` `if` bloğunun içinde tanımlandı ve blok bitince silindi. Dışarıda kullanmak için bloktan önce tanımla.<br>line 6: Burada `sonuc` tanımlanıyor; sorun onu nerede kullandığın.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int puan = 80;<br>    if (puan > 50) {<br>        int sonuc = 1;<br>    }<br>    printf("%d\n", sonuc);<br>    return 0;<br>}</pre> | *Spot the bug:* line 8 — `result` was declared inside the `if` block and removed when the block ended. To use it outside, declare it before the block.<br>line 6: `result` is declared here; the problem is where you use it.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int score = 80;<br>    if (score > 50) {<br>        int result = 1;<br>    }<br>    printf("%d\n", result);<br>    return 0;<br>}</pre> |

### 6. Aynı ad → The same name

| Türkçe | English |
|---|---|
| *Quiz:* Global bir `x` varken bir fonksiyonun içinde `int x = 3;` tanımlarsan, o fonksiyonda `x` hangisidir?<br>✅ Yerel olan (3); global `x`'i gölgeler — Evet: en yakın tanım kazanır. Global `x` değişmeden kalır.<br>◻️ Global olan — İçeride aynı adla yeni bir değişken tanımlayınca o kullanılır.<br>◻️ Derleyici hata verir — Hata vermez ama kafa karıştırır; farklı adlar seçmek iyi bir alışkanlık. | *Quiz:* If there's a global `x` and you declare `int x = 3;` inside a function, which `x` is it in that function?<br>✅ The local one (3); it hides the global `x` — Yes: the nearest declaration wins. The global `x` stays unchanged.<br>◻️ The global one — Once you declare a new variable with the same name inside, that one is used.<br>◻️ The compiler gives an error — It doesn't give an error, but it's confusing; choosing different names is a good habit. |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* Her çağrıda bir sonraki bilet numarasını döndüren `bilet()` yaz: üç çağrı 1, 2, 3 yazsın.<br>Expected: `1<br>2<br>3`<pre>#include &lt;stdio.h><br><br>int bilet() {<br>    int no = 0;<br>    no++;<br>    return no;<br>}<br><br>int main() {<br>    printf("%d\n", bilet());<br>    printf("%d\n", bilet());<br>    printf("%d\n", bilet());<br>    return 0;<br>}</pre> | *Challenge:* Write `ticket()` so it returns the next ticket number on every call: three calls should print 1, 2, 3.<br>Expected: `1<br>2<br>3`<pre>#include &lt;stdio.h><br><br>int ticket() {<br>    int no = 0;<br>    no++;<br>    return no;<br>}<br><br>int main() {<br>    printf("%d\n", ticket());<br>    printf("%d\n", ticket());<br>    printf("%d\n", ticket());<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Yerel değişken bloğunda yaşar; blok bitince silinir.<br>- Global değişken her yerden görülür; az kullan.<br>- `static` yerel, çağrılar arasında değerini korur.<br>- `extern` başka dosyadaki bir globali bildirir; `register` bugün pek kullanılmaz. | - A local variable lives in its block; it's removed when the block ends.<br>- A global variable can be seen from everywhere; use it sparingly.<br>- A `static` local keeps its value between calls.<br>- `extern` declares a global from another file; `register` is hardly used today. |

---

## ch3-t6 · C Fonksiyon Örnekleri

### 1. Küçük parçalar → Small pieces

| Türkçe | English |
|---|---|
| İyi bir fonksiyon tek bir iş yapar ve adı o işi söyler: `asalMi`, `ortalama`, `buyukHarf`. Böylece `main` bir hikâye gibi okunur. | A good function does one job and its name says what that job is: `isPrime`, `average`, `toUpper`. That way `main` reads like a story. |

### 2. Asal sayılar → Prime numbers

| Türkçe | English |
|---|---|
| `asalMi` 1 (doğru) ya da 0 (yanlış) döndürür. `main` onu bir döngüde kullanıyor: | `isPrime` returns 1 (true) or 0 (false). `main` uses it in a loop: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int asalMi(int n) {<br>    if (n &lt; 2) {<br>        return 0;<br>    }<br>    for (int i = 2; i * i &lt;= n; i++) {<br>        if (n % i == 0) {<br>            return 0;<br>        }<br>    }<br>    return 1;<br>}<br><br>int main() {<br>    for (int n = 2; n &lt;= 20; n++) {<br>        if (asalMi(n)) {<br>            printf("%d ", n);<br>        }<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int isPrime(int n) {<br>    if (n &lt; 2) {<br>        return 0;<br>    }<br>    for (int i = 2; i * i &lt;= n; i++) {<br>        if (n % i == 0) {<br>            return 0;<br>        }<br>    }<br>    return 1;<br>}<br><br>int main() {<br>    for (int n = 2; n &lt;= 20; n++) {<br>        if (isPrime(n)) {<br>            printf("%d ", n);<br>        }<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 3. asalMi(9) adım adım → isPrime(9) step by step

| Türkçe | English |
|---|---|
| `i * i <= n` yeterli: 9'un bir böleni varsa 3'ten büyük olmayan bir böleni de vardır. | `i * i <= n` is enough: if 9 has a divisor, it also has one that's no bigger than 3. |
| *Step through:* 1) `asalMi(9)` çağrılıyor.<br>2) 9 < 2 yanlış.<br>3) i = 2: 2 * 2 = 4 <= 9 doğru.<br>4) 9 % 2 = 1: bölünmüyor.<br>5) i = 3: 3 * 3 = 9 <= 9 doğru.<br>6) 9 % 3 = 0: bölünüyor!<br>7) Asal değil: 0 döndürülür, döngü de biter.<br>8) line 16<pre>#include &lt;stdio.h><br><br>int asalMi(int n) {<br>    if (n &lt; 2) {<br>        return 0;<br>    }<br>    for (int i = 2; i * i &lt;= n; i++) {<br>        if (n % i == 0) {<br>            return 0;<br>        }<br>    }<br>    return 1;<br>}<br><br>int main() {<br>    printf("%d\n", asalMi(9));<br>    return 0;<br>}</pre> | *Step through:* 1) `isPrime(9)` is being called.<br>2) 9 < 2 is false.<br>3) i = 2: 2 * 2 = 4 <= 9 is true.<br>4) 9 % 2 = 1: not divisible.<br>5) i = 3: 3 * 3 = 9 <= 9 is true.<br>6) 9 % 3 = 0: divisible!<br>7) Not a prime: 0 is returned, and the loop ends too.<br>8) line 16<pre>#include &lt;stdio.h><br><br>int isPrime(int n) {<br>    if (n &lt; 2) {<br>        return 0;<br>    }<br>    for (int i = 2; i * i &lt;= n; i++) {<br>        if (n % i == 0) {<br>            return 0;<br>        }<br>    }<br>    return 1;<br>}<br><br>int main() {<br>    printf("%d\n", isPrime(9));<br>    return 0;<br>}</pre> |

### 4. Fonksiyonu kur → Build the function

| Türkçe | English |
|---|---|
| İki sayının büyüğünü döndüren fonksiyonu ve onu kullanan `main`'i kur. Girinti de önemli. | Build the function that returns the larger of two numbers, and the `main` that uses it. Indentation matters too. |
| *Put the lines in order:*<pre>#include &lt;stdio.h><br>int buyuk(int a, int b) {<br>    if (a > b) {<br>        return a;<br>    }<br>    return b;<br>}<br>int main() {<br>    printf("%d\n", buyuk(3, 8));<br>    return 0;<br>}</pre> | *Put the lines in order:*<pre>#include &lt;stdio.h><br>int larger(int a, int b) {<br>    if (a > b) {<br>        return a;<br>    }<br>    return b;<br>}<br>int main() {<br>    printf("%d\n", larger(3, 8));<br>    return 0;<br>}</pre> |

### 5. Su ihtiyacı → How much water?

| Türkçe | English |
|---|---|
| `double` alan ve `double` döndüren bir fonksiyon. Bu program ne yazar? | A function that takes a `double` and returns a `double`. What does this program print? |
| *Predict:* `2.10`<br>Options: 2.10 · 2 · 21.00<pre>#include &lt;stdio.h><br><br>double suIhtiyaci(double kilo) {<br>    return kilo * 0.035;<br>}<br><br>int main() {<br>    printf("%.2f\n", suIhtiyaci(60));<br>    return 0;<br>}</pre> | *Predict:* `2.10`<br>Options: 2.10 · 2 · 21.00<pre>#include &lt;stdio.h><br><br>double waterNeeded(double kg) {<br>    return kg * 0.035;<br>}<br><br>int main() {<br>    printf("%.2f\n", waterNeeded(60));<br>    return 0;<br>}</pre> |

### 6. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `basamakSayisi(4721)` 4 döndürsün: sayıyı 10'a bölerek basamakları say.<br>Expected: `4`<pre>#include &lt;stdio.h><br><br>int basamakSayisi(int n) {<br>    int sayac = 0;<br>    while (n > 0) {<br>        n = n / 10;<br>    }<br>    return sayac;<br>}<br><br>int main() {<br>    printf("%d\n", basamakSayisi(4721));<br>    return 0;<br>}</pre> | *Challenge:* Make `digitCount(4721)` return 4: count the digits by dividing the number by 10.<br>Expected: `4`<pre>#include &lt;stdio.h><br><br>int digitCount(int n) {<br>    int counter = 0;<br>    while (n > 0) {<br>        n = n / 10;<br>    }<br>    return counter;<br>}<br><br>int main() {<br>    printf("%d\n", digitCount(4721));<br>    return 0;<br>}</pre> |

### 7. Özet → Summary

| Türkçe | English |
|---|---|
| - Her fonksiyon tek bir iş yapsın; adı o işi söylesin.<br>- 1/0 döndüren fonksiyonlar `if` içinde doğrudan kullanılabilir.<br>- Önce küçük fonksiyonları yaz ve dene, sonra `main`'de birleştir. | - Each function should do one job, and its name should say what.<br>- Functions that return 1/0 can be used directly inside an `if`.<br>- Write and test the small functions first, then put them together in `main`. |
| *In your own words:* Bir programı fonksiyonlara bölmek neden işe yarar? Kendi cümlenle anlat. | *In your own words:* Why is it useful to split a program into functions? Explain it in your own words. |

---

## ch4-t1 · Diziler

### 1. Aynı tipten birçok değer → Many values of the same type

| Türkçe | English |
|---|---|
| Bir [[array\|dizi]], aynı tipten değerleri yan yana tutar. Her elemana bir [[index\|indisle]] ulaşırsın ve indis **0'dan** başlar:<br><br>```c<br>int notlar[5] = {70, 85, 90, 60, 75};<br>printf("%d\n", notlar[0]);   // 70<br>printf("%d\n", notlar[4]);   // 75<br>```<br><br>5 elemanlı bir dizinin son indisi 4'tür. | An [[array]] keeps values of the same type side by side. You reach each element with an [[index]], and the index starts at **0**:<br><br>```c<br>int grades[5] = {70, 85, 90, 60, 75};<br>printf("%d\n", grades[0]);   // 70<br>printf("%d\n", grades[4]);   // 75<br>```<br><br>In an array of 5 elements, the last index is 4. |
| *Simpler:* Dizi, numaralı dolaplar sırası gibidir. İlk dolabın numarası 0'dır. | *Simpler:* An array is like a row of numbered lockers. The first locker is number 0. |

### 2. Hepsini yazdır → Print them all

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int notlar[5] = {70, 85, 90, 60, 75};<br>    for (int i = 0; i &lt; 5; i++) {<br>        printf("%d. not: %d\n", i, notlar[i]);<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int grades[5] = {70, 85, 90, 60, 75};<br>    for (int i = 0; i &lt; 5; i++) {<br>        printf("Grade %d: %d\n", i, grades[i]);<br>    }<br>    return 0;<br>}</pre> |
| Döngünün `i`'si dizinin indisi olarak kullanılıyor. Bir not daha ekle (dizinin boyunu ve döngüyü de değiştirmeyi unutma). | The loop's `i` is used as the array index. Add one more grade (don't forget to change the array size and the loop too). |

### 3. Bellekte yan yana → Side by side in memory

| Türkçe | English |
|---|---|
| Dizinin elemanları bellekte arka arkaya durur. `int` 4 bayt olduğu için her kutunun [[address\|adresi]] bir öncekinden 4 fazladır. | An array's elements sit one after another in memory. Because an `int` is 4 bytes, each box's [[address]] is 4 more than the one before. |
| *Step through:* 1) Üç kutu yan yana: `a[0]` 0x20'de, `a[1]` 0x24'te, `a[2]` 0x28'de.<br>2) Yalnızca `a[1]` değişti.<br>3) 10 + 25 = 35.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {10, 20, 30};<br>    a[1] = 25;<br>    printf("%d\n", a[0] + a[1]);<br>    return 0;<br>}</pre> | *Step through:* 1) Three boxes side by side: `a[0]` at 0x20, `a[1]` at 0x24, `a[2]` at 0x28.<br>2) Only `a[1]` changed.<br>3) 10 + 25 = 35.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {10, 20, 30};<br>    a[1] = 25;<br>    printf("%d\n", a[0] + a[1]);<br>    return 0;<br>}</pre> |

### 4. Hangi eleman? → Which element?

| Türkçe | English |
|---|---|
| *Predict:* `2`<br>Options: 8 · 2 · 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {5, 8, 2, 9};<br>    printf("%d\n", a[2]);<br>    return 0;<br>}</pre> | *Predict:* `2`<br>Options: 8 · 2 · 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {5, 8, 2, 9};<br>    printf("%d\n", a[2]);<br>    return 0;<br>}</pre> |

### 5. Kaç kez geçiyor? → How many times?

| Türkçe | English |
|---|---|
| Bir dizide bir değeri aramak için her elemana bakarsın. Bu program 3'ün kaç kez geçtiğini sayıyor: | To look for a value in an array, you check every element. This program counts how many times 3 appears: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayilar[6] = {3, 1, 3, 7, 3, 2};<br>    int kez = 0;<br>    for (int i = 0; i &lt; 6; i++) {<br>        if (sayilar[i] == 3) {<br>            kez++;<br>        }<br>    }<br>    printf("%d kez\n", kez);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int numbers[6] = {3, 1, 3, 7, 3, 2};<br>    int times = 0;<br>    for (int i = 0; i &lt; 6; i++) {<br>        if (numbers[i] == 3) {<br>            times++;<br>        }<br>    }<br>    printf("%d times\n", times);<br>    return 0;<br>}</pre> |

### 6. Bir fazla → One too many

| Türkçe | English |
|---|---|
| Bu program 5 elemanlı diziyi yazdırırken sonda tuhaf bir sayı da yazıyor. Hatalı satırı bul. | While printing a 5-element array, this program also prints a strange number at the end. Find the wrong line. |
| *Spot the bug:* line 5 — İndisler 0'dan 4'e kadar. `i <= 5`, dizinin dışındaki `a[5]`'i de okur. `i < 5` olmalı.<br>line 4: Dizi doğru tanımlanmış: 5 eleman.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[5] = {1, 2, 3, 4, 5};<br>    for (int i = 0; i &lt;= 5; i++) {<br>        printf("%d\n", a[i]);<br>    }<br>    return 0;<br>}</pre> | *Spot the bug:* line 5 — The indexes go from 0 to 4. `i <= 5` also reads `a[5]`, which is outside the array. It should be `i < 5`.<br>line 4: The array is declared correctly: 5 elements.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[5] = {1, 2, 3, 4, 5};<br>    for (int i = 0; i &lt;= 5; i++) {<br>        printf("%d\n", a[i]);<br>    }<br>    return 0;<br>}</pre> |

### 7. Toplamı bul → Find the total

| Türkçe | English |
|---|---|
| Dizinin toplamını bulan programı tamamla. Doğru olunca 15 yazar. | Finish the program that adds up the array. When it's right, it prints 15. |
| *Fill the gap:* `5`, `i`<br>Hints: Dizide kaç eleman var? · Her turda hangi indisteki elemanı eklemelisin?<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayilar[5] = {1, 2, 3, 4, 5};<br>    int toplam = 0;<br>    for (int i = 0; i &lt; ___; i++) {<br>        toplam += sayilar[___];<br>    }<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Fill the gap:* `5`, `i`<br>Hints: How many elements are in the array? · Which index should you add in each round?<pre>#include &lt;stdio.h><br><br>int main() {<br>    int numbers[5] = {1, 2, 3, 4, 5};<br>    int sum = 0;<br>    for (int i = 0; i &lt; ___; i++) {<br>        sum += numbers[___];<br>    }<br>    printf("%d\n", sum);<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* Diziyi sondan başa doğru yazdır: her sayı ayrı satırda.<br>Expected: `9<br>2<br>8<br>5`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {5, 8, 2, 9};<br>    for (int i = 0; i &lt; 4; i++) {<br>        printf("%d\n", a[i]);<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Print the array from the end to the start, each number on its own line.<br>Expected: `9<br>2<br>8<br>5`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {5, 8, 2, 9};<br>    for (int i = 0; i &lt; 4; i++) {<br>        printf("%d\n", a[i]);<br>    }<br>    return 0;<br>}</pre> |

### 9. Özet → Summary

| Türkçe | English |
|---|---|
| - `tip ad[boyut] = {...};`<br>- İndis 0'dan başlar; son indis `boyut - 1`.<br>- Elemanlar bellekte yan yana durur.<br>- Dizinin dışına çıkmak (örneğin `a[5]`) hatadır ve derleyici seni durdurmaz. | - `type name[size] = {...};`<br>- The index starts at 0; the last index is `size - 1`.<br>- The elements sit side by side in memory.<br>- Going outside the array (for example `a[5]`) is a mistake, and the compiler won't stop you. |

---

## ch4-t2 · Çok Boyutlu Diziler

### 1. Satırlar ve sütunlar → Rows and columns

| Türkçe | English |
|---|---|
| İki boyutlu dizi bir tablo gibidir: `int t[2][3]` 2 satır ve 3 sütundur. `t[satır][sütun]` ile bir hücreye ulaşırsın.<br><br>```c<br>int t[2][3] = {<br>    {1, 2, 3},<br>    {4, 5, 6}<br>};<br>printf("%d\n", t[1][2]);   // 6<br>``` | A two-dimensional array is like a table: `int t[2][3]` has 2 rows and 3 columns. You reach a cell with `t[row][column]`.<br><br>```c<br>int t[2][3] = {<br>    {1, 2, 3},<br>    {4, 5, 6}<br>};<br>printf("%d\n", t[1][2]);   // 6<br>``` |

### 2. Tabloyu yazdır → Print the table

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int t[2][3] = {{1, 2, 3}, {4, 5, 6}};<br>    for (int i = 0; i &lt; 2; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            printf("%d ", t[i][j]);<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int t[2][3] = {{1, 2, 3}, {4, 5, 6}};<br>    for (int i = 0; i &lt; 2; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            printf("%d ", t[i][j]);<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> |
| Dıştaki döngü satırları, içteki döngü sütunları geziyor. | The outer loop goes through the rows, the inner loop through the columns. |

### 3. Bellekte bir sıra → One row in memory

| Türkçe | English |
|---|---|
| Bellekte tablo yoktur: satırlar arka arkaya dizilir. `t[1][0]`, 0'dan sayınca 3. kutudur. | There are no tables in memory: the rows are laid out one after another. Counting from 0, `t[1][0]` is box 3. |
| *Step through:* 1) Önce 0. satır (1, 2, 3), hemen ardından 1. satır (4, 5, 6).<br>2) `t[1][0]`: 1. satırın başı, yani 3. kutu.<br>3) `t[1][0]` + `t[0][2]` = 9 + 3.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int t[2][3] = {{1, 2, 3}, {4, 5, 6}};<br>    t[1][0] = 9;<br>    printf("%d\n", t[1][0] + t[0][2]);<br>    return 0;<br>}</pre> | *Step through:* 1) First row 0 (1, 2, 3), straight after it row 1 (4, 5, 6).<br>2) `t[1][0]`: the start of row 1, that is, box 3.<br>3) `t[1][0]` + `t[0][2]` = 9 + 3.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int t[2][3] = {{1, 2, 3}, {4, 5, 6}};<br>    t[1][0] = 9;<br>    printf("%d\n", t[1][0] + t[0][2]);<br>    return 0;<br>}</pre> |

### 4. Köşegen → The diagonal

| Türkçe | English |
|---|---|
| `m[i][i]`, satır ve sütun numarası aynı olan hücrelerdir: köşegen. Bu program ne yazar? | `m[i][i]` are the cells whose row and column numbers are the same: the diagonal. What does this program print? |
| *Predict:* `15`<br>Options: 15 · 45 · 12<pre>#include &lt;stdio.h><br><br>int main() {<br>    int m[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};<br>    int toplam = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        toplam += m[i][i];<br>    }<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Predict:* `15`<br>Options: 15 · 45 · 12<pre>#include &lt;stdio.h><br><br>int main() {<br>    int m[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};<br>    int sum = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        sum += m[i][i];<br>    }<br>    printf("%d\n", sum);<br>    return 0;<br>}</pre> |

### 5. Kaç hücre? → How many cells?

| Türkçe | English |
|---|---|
| *Quiz:* `int x[3][4];` kaç tam sayı tutar?<br>✅ 12 — Evet: 3 satır × 4 sütun.<br>◻️ 7 — Boyutlar toplanmaz, çarpılır: 3 × 4.<br>◻️ 20 — İndisler 0'dan başlasa da hücre sayısı 3 × 4'tür. | *Quiz:* How many whole numbers does `int x[3][4];` hold?<br>✅ 12 — Yes: 3 rows × 4 columns.<br>◻️ 7 — The sizes aren't added, they're multiplied: 3 × 4.<br>◻️ 20 — Even though the indexes start at 0, the number of cells is 3 × 4. |

### 6. Yıldız karesi → A square of stars

| Türkçe | English |
|---|---|
| 3×3 yıldız çizen programı kur. İçteki döngü bir satır çizer; satır bitince alt satıra geçilir. | Build the program that draws a 3×3 square of stars. The inner loop draws one row; when the row is done, it moves to the next line. |
| *Put the lines in order:*<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 0; i &lt; 3; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            printf("*");<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:*<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 0; i &lt; 3; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            printf("*");<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> |

### 7. Küçük bir tahta → A small board

| Türkçe | English |
|---|---|
| Bir oyun tahtası da iki boyutlu bir karakter dizisidir. Taşı başka bir hücreye koyup tekrar çalıştır. | A game board is also a two-dimensional array of characters. Put the piece on another cell and run it again. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char tahta[4][4];<br>    for (int i = 0; i &lt; 4; i++) {<br>        for (int j = 0; j &lt; 4; j++) {<br>            tahta[i][j] = '.';<br>        }<br>    }<br>    tahta[1][2] = 'P';<br>    for (int i = 0; i &lt; 4; i++) {<br>        for (int j = 0; j &lt; 4; j++) {<br>            printf("%c", tahta[i][j]);<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char board[4][4];<br>    for (int i = 0; i &lt; 4; i++) {<br>        for (int j = 0; j &lt; 4; j++) {<br>            board[i][j] = '.';<br>        }<br>    }<br>    board[1][2] = 'P';<br>    for (int i = 0; i &lt; 4; i++) {<br>        for (int j = 0; j &lt; 4; j++) {<br>            printf("%c", board[i][j]);<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* Her satırın toplamını ayrı bir satıra yaz: 6, 15 ve 24.<br>Expected: `6<br>15<br>24`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int m[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};<br>    int toplam = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            toplam += m[i][j];<br>        }<br>    }<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Challenge:* Print the total of each row on its own line: 6, 15 and 24.<br>Expected: `6<br>15<br>24`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int m[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};<br>    int sum = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            sum += m[i][j];<br>        }<br>    }<br>    printf("%d\n", sum);<br>    return 0;<br>}</pre> |

### 9. Özet → Summary

| Türkçe | English |
|---|---|
| - `tip ad[satır][sütun]`; hücre `ad[i][j]`.<br>- İç içe döngülerle gezilir: dıştaki satır, içteki sütun.<br>- Bellekte satırlar arka arkaya durur. | - `type name[rows][columns]`; a cell is `name[i][j]`.<br>- You go through it with nested loops: the outer for rows, the inner for columns.<br>- In memory, the rows sit one after another. |

---

## ch4-t3 · Diziler ve Fonksiyonlar

### 1. Diziyi fonksiyona vermek → Passing an array to a function

| Türkçe | English |
|---|---|
| Bir diziyi fonksiyona verirken boyutunu da ayrıca verirsin:<br><br>```c<br>int toplam(int dizi[], int n) { ... }<br>```<br><br>Önemli fark: `int` gibi tek bir değer kopyalanır, ama dizinin **kopyası gitmez**. Fonksiyon dizinin [[address\|adresini]] alır; elemanları değiştirirse asıl dizi değişir. | When you pass an array to a function, you pass its size separately too:<br><br>```c<br>int sum(int arr[], int n) { ... }<br>```<br><br>An important difference: a single value like an `int` is copied, but **no copy** of the array is made. The function gets the array's [[address]]; if it changes the elements, the original array changes. |

### 2. Toplam → Total

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int toplam(int dizi[], int n) {<br>    int t = 0;<br>    for (int i = 0; i &lt; n; i++) {<br>        t += dizi[i];<br>    }<br>    return t;<br>}<br><br>int main() {<br>    int notlar[4] = {70, 80, 90, 60};<br>    printf("%d\n", toplam(notlar, 4));<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int sum(int arr[], int n) {<br>    int t = 0;<br>    for (int i = 0; i &lt; n; i++) {<br>        t += arr[i];<br>    }<br>    return t;<br>}<br><br>int main() {<br>    int grades[4] = {70, 80, 90, 60};<br>    printf("%d\n", sum(grades, 4));<br>    return 0;<br>}</pre> |

### 3. Asıl dizi değişir → The original array changes

| Türkçe | English |
|---|---|
| `dizi` bir kopya değil, `main`'deki `a`'yı gösteren bir adres. Ok, nereyi gösterdiğini çiziyor. | `arr` isn't a copy; it's an address pointing to `a` in `main`. The arrow shows where it points. |
| *Step through:* 1) `main`'de `a` oluşturuldu.<br>2) `dizi`, `a`'nın adresini (0x10) tutuyor. `dizi[0]` değişince `a[0]` değişti.<br>3) line 5<br>4) line 5<br>5) Fonksiyon bitti; `a`'daki değişiklikler kaldı.<pre>#include &lt;stdio.h><br><br>void ikiyeKatla(int dizi[], int n) {<br>    for (int i = 0; i &lt; n; i++) {<br>        dizi[i] = dizi[i] * 2;<br>    }<br>}<br><br>int main() {<br>    int a[3] = {1, 2, 3};<br>    ikiyeKatla(a, 3);<br>    printf("%d %d %d\n", a[0], a[1], a[2]);<br>    return 0;<br>}</pre> | *Step through:* 1) `a` was created in `main`.<br>2) `arr` holds the address of `a` (0x10). When `arr[0]` changed, `a[0]` changed.<br>3) line 5<br>4) line 5<br>5) The function ended; the changes in `a` stayed.<pre>#include &lt;stdio.h><br><br>void doubleAll(int arr[], int n) {<br>    for (int i = 0; i &lt; n; i++) {<br>        arr[i] = arr[i] * 2;<br>    }<br>}<br><br>int main() {<br>    int a[3] = {1, 2, 3};<br>    doubleAll(a, 3);<br>    printf("%d %d %d\n", a[0], a[1], a[2]);<br>    return 0;<br>}</pre> |

### 4. Ne yazılır? → What gets printed?

| Türkçe | English |
|---|---|
| *Predict:* `0 8`<br>Options: 7 8 · 0 8 · 0 0<pre>#include &lt;stdio.h><br><br>void sifirla(int d[]) {<br>    d[0] = 0;<br>}<br><br>int main() {<br>    int x[2] = {7, 8};<br>    sifirla(x);<br>    printf("%d %d\n", x[0], x[1]);<br>    return 0;<br>}</pre> | *Predict:* `0 8`<br>Options: 7 8 · 0 8 · 0 0<pre>#include &lt;stdio.h><br><br>void reset(int d[]) {<br>    d[0] = 0;<br>}<br><br>int main() {<br>    int x[2] = {7, 8};<br>    reset(x);<br>    printf("%d %d\n", x[0], x[1]);<br>    return 0;<br>}</pre> |

### 5. Boyut neden ayrı? → Why is the size separate?

| Türkçe | English |
|---|---|
| *Quiz:* `int toplam(int dizi[], int n)` fonksiyonunda `n` neden gerekli?<br>✅ Fonksiyon yalnızca dizinin adresini alır; kaç eleman olduğunu bilemez. — Evet: `dizi` bir adrestir. Nerede bittiğini söyleyen bir bilgi yok, bu yüzden boyutu sen verirsin.<br>◻️ C'de her fonksiyon iki parametre almak zorunda. — Böyle bir kural yok.<br>◻️ `n` olmazsa dizi kopyalanır. — Dizi hiçbir zaman kopyalanmaz; `n` yalnızca uzunluğu söyler. | *Quiz:* Why is `n` needed in the function `int sum(int arr[], int n)`?<br>✅ The function only gets the array's address; it can't know how many elements there are. — Yes: `arr` is an address. Nothing says where the array ends, so you pass the size.<br>◻️ Every function in C has to take two parameters. — There's no such rule.<br>◻️ Without `n`, the array is copied. — The array is never copied; `n` only tells the length. |

### 6. Yer değiştirmek → Swapping

| Türkçe | English |
|---|---|
| Sıralamanın temel hareketi: iki elemanın yerini değiştirmek. Bunun için geçici bir kutu gerekir; yoksa bir değer kaybolur. | The basic move of sorting: swapping two elements. You need a temporary box for it; otherwise a value is lost. |
| *Step through:* 1) line 4<br>2) 7 > 3 doğru: yer değiştirilecek.<br>3) 7, `gecici`'ye kopyalandı.<br>4) `a[0]`'a 3 yazıldı. 7 kaybolmadı: `gecici`'de duruyor.<br>5) `a[1]`'e 7 yazıldı.<br>6) Blok bitti, `gecici` silindi.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {7, 3, 5};<br>    if (a[0] > a[1]) {<br>        int gecici = a[0];<br>        a[0] = a[1];<br>        a[1] = gecici;<br>    }<br>    printf("%d %d %d\n", a[0], a[1], a[2]);<br>    return 0;<br>}</pre> | *Step through:* 1) line 4<br>2) 7 > 3 is true: they'll be swapped.<br>3) 7 was copied into `temp`.<br>4) 3 was written into `a[0]`. The 7 wasn't lost: it's waiting in `temp`.<br>5) 7 was written into `a[1]`.<br>6) The block ended and `temp` was removed.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {7, 3, 5};<br>    if (a[0] > a[1]) {<br>        int temp = a[0];<br>        a[0] = a[1];<br>        a[1] = temp;<br>    }<br>    printf("%d %d %d\n", a[0], a[1], a[2]);<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `enKucuk` fonksiyonu dizinin en küçük elemanını döndürsün. Çıktı 1 olmalı.<br>Expected: `1`<pre>#include &lt;stdio.h><br><br>int enKucuk(int dizi[], int n) {<br>    int k = dizi[0];<br>    return k;<br>}<br><br>int main() {<br>    int a[4] = {4, 9, 1, 7};<br>    printf("%d\n", enKucuk(a, 4));<br>    return 0;<br>}</pre> | *Challenge:* Make the `smallest` function return the smallest element of the array. The output should be 1.<br>Expected: `1`<pre>#include &lt;stdio.h><br><br>int smallest(int arr[], int n) {<br>    int k = arr[0];<br>    return k;<br>}<br><br>int main() {<br>    int a[4] = {4, 9, 1, 7};<br>    printf("%d\n", smallest(a, 4));<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Dizi parametresi: `tip ad[]`, yanında boyut.<br>- Fonksiyon dizinin adresini alır; elemanları değiştirirse asıl dizi değişir.<br>- İki elemanın yerini değiştirmek için geçici bir değişken kullan. | - Array parameter: `type name[]`, with the size next to it.<br>- The function gets the array's address; if it changes the elements, the original array changes.<br>- To swap two elements, use a temporary variable. |

---

## ch4-t4 · Dizi Örnekleri

### 1. Metin bir karakter dizisidir → Text is an array of characters

| Türkçe | English |
|---|---|
| C'de bir [[string\|metin]], `char` dizisidir ve sonunda görünmeyen bir [[null-terminator\|`'\0'`]] karakteri vardır. `"Ali"` 3 harftir ama 4 kutu kaplar. | In C, a [[string]] is a `char` array with an invisible [[null-terminator\|`'\0'`]] character at the end. `"Ali"` has 3 letters but takes 4 boxes. |
| *Step through:* 1) 'A', 'l', 'i' ve sonda '\0': dört kutu.<br>2) İlk harf değişti; metin bir dizi olduğu için harfleri tek tek değiştirebilirsin.<br>3) `%s`, '\0' görene kadar yazar.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char ad[4] = "Ali";<br>    ad[0] = 'V';<br>    printf("%s\n", ad);<br>    return 0;<br>}</pre> | *Step through:* 1) 'A', 'l', 'i' and '\0' at the end: four boxes.<br>2) The first letter changed; because text is an array, you can change its letters one by one.<br>3) `%s` prints until it sees '\0'.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char name[4] = "Ali";<br>    name[0] = 'V';<br>    printf("%s\n", name);<br>    return 0;<br>}</pre> |

### 2. Uzunluğu say → Count the length

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "Merhaba";<br>    int n = 0;<br>    while (s[n] != '\0') {<br>        n++;<br>    }<br>    printf("%d\n", n);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "Hello";<br>    int n = 0;<br>    while (s[n] != '\0') {<br>        n++;<br>    }<br>    printf("%d\n", n);<br>    return 0;<br>}</pre> |
| `'\0'` gelene kadar sayıyoruz. `char s[] = ...` yazınca boyutu derleyici kendisi hesaplar. | We count until `'\0'` comes. When you write `char s[] = ...`, the compiler works out the size itself. |

### 3. Harfleri seç → Pick the letters

| Türkçe | English |
|---|---|
| *Predict:* `dk`<br>Options: dk · ko · kd<pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "kod";<br>    printf("%c%c\n", s[2], s[0]);<br>    return 0;<br>}</pre> | *Predict:* `tc`<br>Options: tc · ca · ct<pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "cat";<br>    printf("%c%c\n", s[2], s[0]);<br>    return 0;<br>}</pre> |

### 4. Büyük harfe çevir → To upper case

| Türkçe | English |
|---|---|
| Küçük harfler ASCII'de büyüklerinden 32 fazladır. Metni harf harf gezip çeviriyoruz: | In ASCII, a lower-case letter is 32 more than its upper-case one. We go through the text letter by letter and convert it: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "merhaba";<br>    for (int i = 0; s[i] != '\0'; i++) {<br>        if (s[i] >= 'a' && s[i] &lt;= 'z') {<br>            s[i] = s[i] - 32;<br>        }<br>    }<br>    printf("%s\n", s);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "hello";<br>    for (int i = 0; s[i] != '\0'; i++) {<br>        if (s[i] >= 'a' && s[i] &lt;= 'z') {<br>            s[i] = s[i] - 32;<br>        }<br>    }<br>    printf("%s\n", s);<br>    return 0;<br>}</pre> |

### 5. Harf harf yaz → Print it letter by letter

| Türkçe | English |
|---|---|
| Metnin her harfini ayrı satıra yazan programı kur. Bir satır bu programa ait değil. | Build the program that prints each letter of the text on its own line. One line doesn't belong in this program. |
| *Put the lines in order:* distractors `for (int i = 0; i <= 3; i++) {`<pre>#include &lt;stdio.h><br>int main() {<br>    char s[] = "abc";<br>    for (int i = 0; s[i] != '\0'; i++) {<br>        printf("%c\n", s[i]);<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:* distractors `for (int i = 0; i <= 3; i++) {`<pre>#include &lt;stdio.h><br>int main() {<br>    char s[] = "abc";<br>    for (int i = 0; s[i] != '\0'; i++) {<br>        printf("%c\n", s[i]);<br>    }<br>    return 0;<br>}</pre> |

### 6. Bir kutu eksik → One box short

| Türkçe | English |
|---|---|
| Bu program bazen "Ali"nin arkasına tuhaf karakterler yazıyor. Hatalı satırı bul. | This program sometimes prints strange characters after "Ali". Find the wrong line. |
| *Spot the bug:* line 4 — "Ali" 3 harf ve bir `'\0'`, yani 4 kutu ister. `ad[3]`'te `'\0'`'a yer kalmaz; `%s` nerede duracağını bilemez. `char ad[4]` (ya da `char ad[]`) olmalı.<br>line 5: `%s` doğru; ama metnin sonunu bulması gerekiyor.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char ad[3] = "Ali";<br>    printf("%s\n", ad);<br>    return 0;<br>}</pre> | *Spot the bug:* line 4 — "Ali" needs 3 letters and a `'\0'`, so 4 boxes. In `name[3]` there's no room for `'\0'`, so `%s` can't tell where to stop. It should be `char name[4]` (or `char name[]`).<br>line 5: `%s` is right; but it needs to find the end of the text.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char name[3] = "Ali";<br>    printf("%s\n", name);<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* Dizideki çift sayıların kaç tane olduğunu yaz. Çıktı 3 olmalı.<br>Expected: `3`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[5] = {3, 8, 6, 1, 4};<br>    int sayac = 0;<br>    for (int i = 0; i &lt; 5; i++) {<br>        sayac++;<br>    }<br>    printf("%d\n", sayac);<br>    return 0;<br>}</pre> | *Challenge:* Print how many even numbers are in the array. The output should be 3.<br>Expected: `3`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[5] = {3, 8, 6, 1, 4};<br>    int count = 0;<br>    for (int i = 0; i &lt; 5; i++) {<br>        count++;<br>    }<br>    printf("%d\n", count);<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Metin, `'\0'` ile biten bir `char` dizisidir.<br>- `"Ali"` için 4 kutu gerekir.<br>- Metni gezerken `s[i] != '\0'` koşulunu kullan.<br>- Harfler sayıdır: `'a' - 32` büyük `'A'`'dır. | - Text is a `char` array that ends with `'\0'`.<br>- `"Ali"` needs 4 boxes.<br>- When going through text, use the condition `s[i] != '\0'`.<br>- Letters are numbers: `'a' - 32` is upper-case `'A'`. |
| *In your own words:* Bir metnin sonunda neden `'\0'` var? Olmasaydı ne olurdu? | *In your own words:* Why is there a `'\0'` at the end of a string? What would happen without it? |

---

## ch5-t1 · C İşaretçiler (Pointers)

### 1. Adres tutan değişken → A variable that holds an address

| Türkçe | English |
|---|---|
| Her değişkenin bellekte bir [[address\|adresi]] vardır. Bir [[pointer\|işaretçi]], başka bir değişkenin adresini tutan değişkendir.<br><br>- `&x`: `x`'in adresi<br>- `int *p = &x;`: `p` bir `int` işaretçisi ve `x`'i gösteriyor<br>- `*p`: `p`'nin gösterdiği yerdeki değer | Every variable has an [[address]] in memory. A [[pointer]] is a variable that holds the address of another variable.<br><br>- `&x`: the address of `x`<br>- `int *p = &x;`: `p` is an `int` pointer and points to `x`<br>- `*p`: the value at the place `p` points to |
| *Simpler:* İşaretçi, bir evin adresinin yazılı olduğu kâğıt gibidir. Kâğıdı (`p`) değil, adresteki evi (`*p`) boyarsan ev (`x`) değişir. | *Simpler:* A pointer is like a piece of paper with a house's address on it. If you paint the house at that address (`*p`), not the paper (`p`), the house (`x`) changes. |

### 2. Ok ile izle → Follow the arrow

| Türkçe | English |
|---|---|
| Ok, `p`'nin hangi kutuyu gösterdiğini çiziyor. `*p`'ye yazınca hangi kutu değişiyor? | The arrow shows which box `p` points to. When you write to `*p`, which box changes? |
| *Step through:* 1) line 4<br>2) `&x`, `x`'in adresi (0x10). `p` bu adresi tutuyor.<br>3) `*p = 8`: `p`'nin gösterdiği kutuya 8 yazıldı. `x` değişti!<br>4) line 7<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    int *p = &x;<br>    *p = 8;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Step through:* 1) line 4<br>2) `&x` is the address of `x` (0x10). `p` holds this address.<br>3) `*p = 8`: 8 was written into the box `p` points to. `x` changed!<br>4) line 7<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    int *p = &x;<br>    *p = 8;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |

### 3. Gerçek adresler → Real addresses

| Türkçe | English |
|---|---|
| Gerçek adresler uzundur ve her çalıştırmada değişebilir. `%p` bir adresi yazdırır: | Real addresses are long and can change every time you run the program. `%p` prints an address: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    int *p = &x;<br>    printf("x'in adresi: %p\n", (void *)&x);<br>    printf("p'nin tuttugu: %p\n", (void *)p);<br>    printf("*p: %d\n", *p);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    int *p = &x;<br>    printf("address of x: %p\n", (void *)&x);<br>    printf("p holds: %p\n", (void *)p);<br>    printf("*p: %d\n", *p);<br>    return 0;<br>}</pre> |

### 4. Ne yazılır? → What gets printed?

| Türkçe | English |
|---|---|
| *Predict:* `7 7`<br>Options: 3 7 · 7 7 · 3 3<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 3;<br>    int *p = &a;<br>    *p = *p + 4;<br>    printf("%d %d\n", a, *p);<br>    return 0;<br>}</pre> | *Predict:* `7 7`<br>Options: 3 7 · 7 7 · 3 3<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 3;<br>    int *p = &a;<br>    *p = *p + 4;<br>    printf("%d %d\n", a, *p);<br>    return 0;<br>}</pre> |

### 5. Boş işaretçi → The null pointer

| Türkçe | English |
|---|---|
| `NULL`, hiçbir yeri göstermeyen işaretçidir. Bir işaretçiyi henüz bir yere bağlamadıysan `NULL` yapmak iyi bir alışkanlıktır. Ama `NULL`'ın gösterdiği yere yazamazsın. Hatalı satırı bul. | `NULL` is a pointer that points nowhere. If you haven't connected a pointer to anything yet, setting it to `NULL` is a good habit. But you can't write to where `NULL` points. Find the wrong line. |
| *Spot the bug:* line 5 — `p` `NULL`: hiçbir kutuyu göstermiyor. `*p = 10` olmayan bir yere yazmaya çalışır ve program çöker. Önce `p = &x;` gibi geçerli bir adres ver.<br>line 4: `NULL` ile başlamak güvenli; sorun sonra.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int *p = NULL;<br>    *p = 10;<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> | *Spot the bug:* line 5 — `p` is `NULL`: it doesn't point to any box. `*p = 10` tries to write somewhere that doesn't exist, and the program crashes. First give it a valid address, like `p = &x;`.<br>line 4: Starting with `NULL` is safe; the problem comes later.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int *p = NULL;<br>    *p = 10;<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> |

### 6. İlk değeri yok → No starting value

| Türkçe | English |
|---|---|
| *Quiz:* `int *p;` yazdın ve başka bir şey yapmadın. `p` için hangisi doğru?<br>✅ Rastgele bir yeri gösteriyor olabilir; `*p` kullanmak tehlikeli. — Evet: ilk değer verilmemiş bir işaretçi bilinmeyen bir adres tutar. `NULL` ya da geçerli bir adresle başlat.<br>◻️ Otomatik olarak `NULL`'dır. — Yerel değişkenler kendiliğinden sıfırlanmaz; içinde ne olduğu belli değildir.<br>◻️ 0 değerini tutan bir `int`'i gösterir. — Hiçbir şeyi bilinçli olarak göstermez. | *Quiz:* You wrote `int *p;` and did nothing else. Which is true for `p`?<br>✅ It may point anywhere at random; using `*p` is dangerous. — Yes: a pointer without a starting value holds an unknown address. Start it with `NULL` or a valid address.<br>◻️ It's automatically `NULL`. — Local variables aren't set to zero for you; what's in them is unknown.<br>◻️ It points to an `int` that holds 0. — It doesn't knowingly point to anything. |

### 7. & ve * → & and *

| Türkçe | English |
|---|---|
| Boşluklara `&` ya da `*` koy. Doğru olunca program 12 yazar. | Put `&` or `*` in the gaps. When it's right, the program prints 12. |
| *Fill the gap:* `&`, `*`<br>Hints: `p`'ye `x`'in adresi lazım. · `p`'nin gösterdiği değeri istiyorsun.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 12;<br>    int *p = ___x;<br>    printf("%d\n", ___p);<br>    return 0;<br>}</pre> | *Fill the gap:* `&`, `*`<br>Hints: `p` needs the address of `x`. · You want the value `p` points to.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 12;<br>    int *p = ___x;<br>    printf("%d\n", ___p);<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `x`'e doğrudan dokunmadan, `p` üzerinden `x`'i iki katına çıkar. Çıktı 14 olmalı.<br>Expected: `14`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 7;<br>    int *p = &x;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Challenge:* Without touching `x` directly, double `x` through `p`. The output should be 14.<br>Expected: `14`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 7;<br>    int *p = &x;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |

### 9. Özet → Summary

| Türkçe | English |
|---|---|
| - `&x`: adres; `*p`: adresteki değer.<br>- `int *p = &x;` `p`'yi `x`'e bağlar.<br>- `*p`'ye yazmak `x`'i değiştirir.<br>- `NULL` hiçbir yeri göstermez; onun üzerinden okuyup yazma. | - `&x`: the address; `*p`: the value at the address.<br>- `int *p = &x;` connects `p` to `x`.<br>- Writing to `*p` changes `x`.<br>- `NULL` points nowhere; don't read or write through it. |

---

## ch5-t2 · C İşaretçiler ve Diziler

### 1. Dizinin adı bir adrestir → An array's name is an address

| Türkçe | English |
|---|---|
| Bir dizinin adı, ilk elemanının adresidir: `int *p = a;` ile `p`, `a[0]`'ı gösterir.<br><br>`p + 1` bir sonraki **elemanın** adresidir: `int` için 4 bayt ileri. Bu yüzden `*(p + i)` ile `a[i]` aynı şeydir. | An array's name is the address of its first element: with `int *p = a;`, `p` points to `a[0]`.<br><br>`p + 1` is the address of the next **element**: 4 bytes on for an `int`. That's why `*(p + i)` and `a[i]` are the same thing. |

### 2. p++ ile ilerle → Moving on with p++

| Türkçe | English |
|---|---|
| `p++` işaretçiyi bir eleman ileri taşır. Ok her adımda bir sonraki kutuya kayıyor. | `p++` moves the pointer one element on. At each step the arrow slides to the next box. |
| *Step through:* 1) line 4<br>2) `p = a`: dizinin adı, ilk elemanın adresi (0x20).<br>3) `p++`: bir `int` ileri, yani 4 bayt: 0x24.<br>4) line 7<br>5) Bir eleman daha: 0x28.<br>6) line 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {4, 7, 9};<br>    int *p = a;<br>    p++;<br>    printf("%d\n", *p);<br>    p++;<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> | *Step through:* 1) line 4<br>2) `p = a`: the array's name is the address of the first element (0x20).<br>3) `p++`: one `int` on, that is 4 bytes: 0x24.<br>4) line 7<br>5) One more element: 0x28.<br>6) line 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {4, 7, 9};<br>    int *p = a;<br>    p++;<br>    printf("%d\n", *p);<br>    p++;<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> |

### 3. Harf harf → Letter by letter

| Türkçe | English |
|---|---|
| Bir `char` işaretçisi de metnin harflerini tek tek gezebilir: `'\0'` gelene kadar ilerle. | A `char` pointer can also go through the letters of a string one by one: keep moving until `'\0'` comes. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "kod";<br>    char *p = s;<br>    while (*p != '\0') {<br>        printf("%c-", *p);<br>        p++;<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "cat";<br>    char *p = s;<br>    while (*p != '\0') {<br>        printf("%c-", *p);<br>        p++;<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 4. İki adım ötesi → Two steps on

| Türkçe | English |
|---|---|
| *Predict:* `20 40`<br>Options: 20 40 · 10 30 · 20 30<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {10, 20, 30, 40};<br>    int *p = a + 1;<br>    printf("%d %d\n", *p, *(p + 2));<br>    return 0;<br>}</pre> | *Predict:* `20 40`<br>Options: 20 40 · 10 30 · 20 30<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {10, 20, 30, 40};<br>    int *p = a + 1;<br>    printf("%d %d\n", *p, *(p + 2));<br>    return 0;<br>}</pre> |

### 5. Aynı mı? → The same?

| Türkçe | English |
|---|---|
| *Quiz:* `int a[5];` için `a[2]` ile `*(a + 2)` hakkında hangisi doğru?<br>✅ İkisi de aynı elemanı verir. — Evet: `a[i]`, aslında `*(a + i)`'nin kısa yazılışıdır.<br>◻️ `*(a + 2)`, `a[0] + 2` demektir. — Bu `*a + 2` olurdu: önce `*`, sonra `+`. Parantez burada sırayı değiştiriyor.<br>◻️ `a + 2` 2 bayt ileri gider. — 2 **eleman** ileri gider: `int` için 8 bayt. | *Quiz:* For `int a[5];`, which is true about `a[2]` and `*(a + 2)`?<br>✅ Both give the same element. — Yes: `a[i]` is really just a short way of writing `*(a + i)`.<br>◻️ `*(a + 2)` means `a[0] + 2`. — That would be `*a + 2`: first `*`, then `+`. Here the parentheses change the order.<br>◻️ `a + 2` goes 2 bytes on. — It goes 2 **elements** on: 8 bytes for an `int`. |

### 6. Tersten, işaretçiyle → Backwards, with a pointer

| Türkçe | English |
|---|---|
| Diziyi sondan başa `*(a + i)` ile yazan programı kur. Bir satır bu programa ait değil: önceliğe dikkat! | Build the program that prints the array from the end to the start with `*(a + i)`. One line doesn't belong in this program: watch the precedence! |
| *Put the lines in order:* distractors `printf("%d\n", *a + i);`<pre>#include &lt;stdio.h><br>int main() {<br>    int a[3] = {1, 2, 3};<br>    for (int i = 2; i >= 0; i--) {<br>        printf("%d\n", *(a + i));<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:* distractors `printf("%d\n", *a + i);`<pre>#include &lt;stdio.h><br>int main() {<br>    int a[3] = {1, 2, 3};<br>    for (int i = 2; i >= 0; i--) {<br>        printf("%d\n", *(a + i));<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `p` ile dizide ilerleyerek elemanların **çarpımını** bul. Çıktı 24 olmalı.<br>Expected: `24`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {2, 3, 4};<br>    int *p = a;<br>    int sonuc = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        sonuc += *p;<br>        p++;<br>    }<br>    printf("%d\n", sonuc);<br>    return 0;<br>}</pre> | *Challenge:* Move through the array with `p` and find the **product** of the elements. The output should be 24.<br>Expected: `24`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {2, 3, 4};<br>    int *p = a;<br>    int result = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        result += *p;<br>        p++;<br>    }<br>    printf("%d\n", result);<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Dizinin adı ilk elemanın adresidir.<br>- `p + i`, `i` eleman ilerisidir; `*(p + i)` ile `p[i]` aynıdır.<br>- `p++` işaretçiyi bir eleman ileri taşır.<br>- `*a + i` ile `*(a + i)` farklıdır: parantez önemli. | - An array's name is the address of its first element.<br>- `p + i` is `i` elements on; `*(p + i)` and `p[i]` are the same.<br>- `p++` moves the pointer one element on.<br>- `*a + i` and `*(a + i)` are different: the parentheses matter. |

---

## ch5-t3 · C İşaretçiler ve Fonksiyonlar

### 1. Kopya yerine adres → An address instead of a copy

| Türkçe | English |
|---|---|
| Bir fonksiyona değişkenin kendisini verirsen kopyası gider; fonksiyon asıl değişkeni değiştiremez. **Adresini** verirsen fonksiyon, işaretçi üzerinden asıl değişkene ulaşır:<br><br>```c<br>void sifirla(int *p) {<br>    *p = 0;<br>}<br>...<br>sifirla(&x);<br>``` | If you pass a variable itself to a function, a copy is passed; the function can't change the original. If you pass its **address**, the function reaches the original variable through a pointer:<br><br>```c<br>void reset(int *p) {<br>    *p = 0;<br>}<br>...<br>reset(&x);<br>``` |

### 2. Yer değiştirme → Swapping

| Türkçe | English |
|---|---|
| `degistir`'in `a` ve `b`'si, `main`'deki `x` ve `y`'yi gösteriyor. Oklar fonksiyonun içinden `main`'in kutularına uzanıyor. | `swap`'s `a` and `b` point to `x` and `y` in `main`. The arrows reach from inside the function to `main`'s boxes. |
| *Step through:* 1) line 10<br>2) `a` `x`'in, `b` `y`'nin adresini tutuyor. `*a` (3) `gecici`'ye kopyalandı.<br>3) `*a = *b`: `a`'nın gösterdiği `x`'e, `y`'deki 8 yazıldı.<br>4) `*b = gecici`: `y`'ye 3 yazıldı.<br>5) Fonksiyon bitti; `x` ve `y`'deki değişiklikler kaldı.<pre>#include &lt;stdio.h><br><br>void degistir(int *a, int *b) {<br>    int gecici = *a;<br>    *a = *b;<br>    *b = gecici;<br>}<br><br>int main() {<br>    int x = 3, y = 8;<br>    degistir(&x, &y);<br>    printf("%d %d\n", x, y);<br>    return 0;<br>}</pre> | *Step through:* 1) line 10<br>2) `a` holds the address of `x`, `b` that of `y`. `*a` (3) was copied into `temp`.<br>3) `*a = *b`: the 8 from `y` was written into `x`, which `a` points to.<br>4) `*b = temp`: 3 was written into `y`.<br>5) The function ended; the changes in `x` and `y` stayed.<pre>#include &lt;stdio.h><br><br>void swap(int *a, int *b) {<br>    int temp = *a;<br>    *a = *b;<br>    *b = temp;<br>}<br><br>int main() {<br>    int x = 3, y = 8;<br>    swap(&x, &y);<br>    printf("%d %d\n", x, y);<br>    return 0;<br>}</pre> |

### 3. Kopya mı, adres mi? → A copy or an address?

| Türkçe | English |
|---|---|
| *Predict:* `5 0`<br>Options: 5 0 · 0 0 · 5 5<pre>#include &lt;stdio.h><br><br>void a(int x) {<br>    x = 0;<br>}<br><br>void b(int *x) {<br>    *x = 0;<br>}<br><br>int main() {<br>    int m = 5, n = 5;<br>    a(m);<br>    b(&n);<br>    printf("%d %d\n", m, n);<br>    return 0;<br>}</pre> | *Predict:* `5 0`<br>Options: 5 0 · 0 0 · 5 5<pre>#include &lt;stdio.h><br><br>void a(int x) {<br>    x = 0;<br>}<br><br>void b(int *x) {<br>    *x = 0;<br>}<br><br>int main() {<br>    int m = 5, n = 5;<br>    a(m);<br>    b(&n);<br>    printf("%d %d\n", m, n);<br>    return 0;<br>}</pre> |

### 4. İki sonuç birden → Two results at once

| Türkçe | English |
|---|---|
| Bir fonksiyon yalnızca bir değer döndürebilir. Daha fazla sonuç için adresler kullanılır: | A function can only return one value. For more results, addresses are used: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>void bol(int a, int b, int *bolum, int *kalan) {<br>    *bolum = a / b;<br>    *kalan = a % b;<br>}<br><br>int main() {<br>    int q, r;<br>    bol(17, 5, &q, &r);<br>    printf("Bolum: %d, Kalan: %d\n", q, r);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>void divide(int a, int b, int *quot, int *rem) {<br>    *quot = a / b;<br>    *rem = a % b;<br>}<br><br>int main() {<br>    int q, r;<br>    divide(17, 5, &q, &r);<br>    printf("Quotient: %d, Remainder: %d\n", q, r);<br>    return 0;<br>}</pre> |

### 5. & unutulursa → If you forget &

| Türkçe | English |
|---|---|
| Bu program derlenmiyor. Hatalı satırı bul. | This program doesn't compile. Find the wrong line. |
| *Spot the bug:* line 9 — `sifirla` bir adres bekliyor ama `x`'in değeri (9) gönderiliyor. `sifirla(&x);` olmalı.<br>line 4: Fonksiyon doğru: gösterdiği yere 0 yazıyor.<pre>#include &lt;stdio.h><br><br>void sifirla(int *p) {<br>    *p = 0;<br>}<br><br>int main() {<br>    int x = 9;<br>    sifirla(x);<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Spot the bug:* line 9 — `reset` expects an address, but the value of `x` (9) is passed. It should be `reset(&x);`.<br>line 4: The function is right: it writes 0 where it points.<pre>#include &lt;stdio.h><br><br>void reset(int *p) {<br>    *p = 0;<br>}<br><br>int main() {<br>    int x = 9;<br>    reset(x);<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |

### 6. scanf'teki & → The & in scanf

| Türkçe | English |
|---|---|
| *Quiz:* `scanf("%d", &yas);` satırında neden `&` var?<br>✅ `scanf` okuduğu değeri `yas`'a yazabilsin diye adresini alıyor. — Evet: değeri değil, kutunun adresini verirsin; `scanf` o adrese yazar.<br>◻️ `&` metni sayıya çeviriyor. — Çeviriyi `%d` yapar; `&` yalnızca adresi verir.<br>◻️ Süs; olmasa da çalışır. — Olmazsa `scanf` bir değeri adres sanar ve program çökebilir. | *Quiz:* Why is there a `&` in the line `scanf("%d", &age);`?<br>✅ `scanf` takes the address so it can write the value it reads into `age`. — Yes: you give the box's address, not its value; `scanf` writes to that address.<br>◻️ `&` turns the text into a number. — `%d` does the converting; `&` only gives the address.<br>◻️ It's decoration; it works without it. — Without it, `scanf` takes a value for an address and the program can crash. |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `sifirla` fonksiyonu, `p`'nin gösterdiği değeri 0 yapsın. Çıktı 0 olmalı.<br>Expected: `0`<pre>#include &lt;stdio.h><br><br>void sifirla(int *p) {<br>    p = 0;<br>}<br><br>int main() {<br>    int x = 42;<br>    sifirla(&x);<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Challenge:* Make the `reset` function set the value `p` points to to 0. The output should be 0.<br>Expected: `0`<pre>#include &lt;stdio.h><br><br>void reset(int *p) {<br>    p = 0;<br>}<br><br>int main() {<br>    int x = 42;<br>    reset(&x);<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Fonksiyonun asıl değişkeni değiştirmesi için adresini (`&x`) ver.<br>- Fonksiyonda `*p = ...` gösterilen yere yazar; `p = ...` yalnızca işaretçinin kendi kopyasını değiştirir.<br>- Birden çok sonuç için birden çok işaretçi parametre kullanılabilir. | - For a function to change the original variable, pass its address (`&x`).<br>- In the function, `*p = ...` writes to the place pointed to; `p = ...` only changes the pointer's own copy.<br>- For several results, you can use several pointer parameters. |

---

## ch5-t4 · C Bellek Ayırma

### 1. Stack ve heap → The stack and the heap

| Türkçe | English |
|---|---|
| Şimdiye kadarki değişkenler **stack**'te yaşadı: fonksiyon bitince silinirler ve boyutları önceden bellidir.<br><br>`malloc` ise **heap**'ten, program çalışırken istediğin kadar [[memory\|bellek]] ayırır ve adresini döndürür. İşin bitince `free` ile geri verirsin. İkisi de `<stdlib.h>`'tadır. | So far, your variables have lived on the **stack**: they're removed when their function ends, and their sizes are known in advance.<br><br>`malloc`, on the other hand, sets aside as much [[memory]] as you ask for on the **heap** while the program runs, and returns its address. When you're done, you give it back with `free`. Both are in `<stdlib.h>`. |
| *Simpler:* Stack, masandaki çekmeceler gibidir: hazırdır ama sayısı bellidir. Heap ise depodan istediğin kadar kutu ödünç almak gibidir; işin bitince geri götürmen gerekir. | *Simpler:* The stack is like the drawers in your desk: ready to use, but there's a fixed number of them. The heap is like borrowing as many boxes as you want from a storeroom; when you're done, you have to take them back. |

### 2. malloc ve free → malloc and free

| Türkçe | English |
|---|---|
| `malloc` heap'te bir blok ayırıyor; `p` onu gösteriyor. `free`'den sonra ne olduğuna dikkat et. | `malloc` sets aside a block on the heap; `p` points to it. Watch what happens after `free`. |
| *Step through:* 1) `malloc` heap'te 3 `int`'lik (12 bayt) yer ayırdı ve adresini döndürdü. İçi henüz belirsiz.<br>2) `p[0]`: bloğun ilk kutusu.<br>3) line 7<br>4) line 8<br>5) line 9<br>6) `free`: blok geri verildi. Ama `p` hâlâ eski adresi tutuyor: onu kullanmak tehlikeli!<br>7) `p = NULL`: artık hiçbir yeri göstermiyor. Güvenli.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(3 * sizeof(int));<br>    p[0] = 10;<br>    p[1] = 20;<br>    p[2] = 30;<br>    printf("%d\n", p[0] + p[2]);<br>    free(p);<br>    p = NULL;<br>    return 0;<br>}</pre> | *Step through:* 1) `malloc` set aside room for 3 `int`s (12 bytes) on the heap and returned its address. What's inside is still unknown.<br>2) `p[0]`: the block's first box.<br>3) line 7<br>4) line 8<br>5) line 9<br>6) `free`: the block was given back. But `p` still holds the old address: using it is dangerous!<br>7) `p = NULL`: now it points nowhere. Safe.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(3 * sizeof(int));<br>    p[0] = 10;<br>    p[1] = 20;<br>    p[2] = 30;<br>    printf("%d\n", p[0] + p[2]);<br>    free(p);<br>    p = NULL;<br>    return 0;<br>}</pre> |

### 3. Boyutu sen seç → You choose the size

| Türkçe | English |
|---|---|
| `malloc`'un asıl gücü: boyut çalışırken belli olabilir. `malloc` yer bulamazsa `NULL` döndürür; bunu denetlemek iyi bir alışkanlıktır. | The real power of `malloc`: the size can be decided while the program runs. If `malloc` can't find room, it returns `NULL`; checking for it is a good habit. |
| *Runnable:* <pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int n = 5;<br>    int *kareler = malloc(n * sizeof(int));<br>    if (kareler == NULL) {<br>        return 1;<br>    }<br>    for (int i = 0; i &lt; n; i++) {<br>        kareler[i] = i * i;<br>    }<br>    for (int i = 0; i &lt; n; i++) {<br>        printf("%d ", kareler[i]);<br>    }<br>    printf("\n");<br>    free(kareler);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int n = 5;<br>    int *squares = malloc(n * sizeof(int));<br>    if (squares == NULL) {<br>        return 1;<br>    }<br>    for (int i = 0; i &lt; n; i++) {<br>        squares[i] = i * i;<br>    }<br>    for (int i = 0; i &lt; n; i++) {<br>        printf("%d ", squares[i]);<br>    }<br>    printf("\n");<br>    free(squares);<br>    return 0;<br>}</pre> |
| `n`'i değiştirip tekrar çalıştır. | Change `n` and run it again. |

### 4. İki işaretçi, bir blok → Two pointers, one block

| Türkçe | English |
|---|---|
| *Predict:* `9`<br>Options: 7 · 9 · 0<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(sizeof(int));<br>    *p = 7;<br>    int *q = p;<br>    *q = 9;<br>    printf("%d\n", *p);<br>    free(p);<br>    return 0;<br>}</pre> | *Predict:* `9`<br>Options: 7 · 9 · 0<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(sizeof(int));<br>    *p = 7;<br>    int *q = p;<br>    *q = 9;<br>    printf("%d\n", *p);<br>    free(p);<br>    return 0;<br>}</pre> |
| *Simpler:* `q = p` yeni bir blok ayırmaz: iki işaretçi aynı kutuyu gösterir. | *Simpler:* `q = p` doesn't set aside a new block: the two pointers point to the same box. |

### 5. Geri verilen bellek → Memory that's given back

| Türkçe | English |
|---|---|
| *Quiz:* `malloc` ile ayrılan bellek ne zaman geri verilir?<br>✅ Sen `free` çağırdığında (ya da program bittiğinde) — Evet: stack'teki değişkenlerin aksine kendiliğinden silinmez.<br>◻️ Onu ayıran fonksiyon bitince — Heap'teki blok fonksiyon bitince de yaşar; bu yüzden fonksiyondan döndürülebilir.<br>◻️ Hemen bir sonraki satırda — Hayır; `free` çağırana kadar senindir. | *Quiz:* When is memory set aside with `malloc` given back?<br>✅ When you call `free` (or when the program ends) — Yes: unlike variables on the stack, it isn't removed by itself.<br>◻️ When the function that set it aside ends — A block on the heap lives on after the function ends; that's why it can be returned from a function.<br>◻️ Right on the next line — No; it's yours until you call `free`. |

### 6. Verdikten sonra kullanmak → Using it after giving it back

| Türkçe | English |
|---|---|
| Bu programın son satırında bir sorun var. Hatalı satırı bul. | There's a problem on the last line of this program. Find the wrong line. |
| *Spot the bug:* line 8 — `free(p)`'den sonra blok artık senin değil. `*p` okumak tanımsız davranıştır: bazen çalışır gibi görünür, bazen çöker. Değeri `free`'den önce kullan.<br>line 7: `free` doğru; sorun ondan sonra bloğa dokunmak.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(sizeof(int));<br>    *p = 5;<br>    free(p);<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> | *Spot the bug:* line 8 — After `free(p)` the block isn't yours any more. Reading `*p` is undefined behavior: sometimes it seems to work, sometimes it crashes. Use the value before `free`.<br>line 7: `free` is right; the problem is touching the block after it.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(sizeof(int));<br>    *p = 5;<br>    free(p);<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> |

### 7. malloc'u tamamla → Finish the malloc

| Türkçe | English |
|---|---|
| Boşlukları doldur. Doğru olunca program 9 yazar. | Fill in the gaps. When it's right, the program prints 9. |
| *Fill the gap:* `sizeof`, `free`<br>Hints: Bir `int`'in kaç bayt olduğunu söyleyen operatör. · İşin bitince bloğu geri ver.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *d = malloc(4 * ___(int));<br>    for (int i = 0; i &lt; 4; i++) {<br>        d[i] = i * i;<br>    }<br>    printf("%d\n", d[3]);<br>    ___(d);<br>    return 0;<br>}</pre> | *Fill the gap:* `sizeof`, `free`<br>Hints: The operator that tells you how many bytes an `int` is. · Give the block back when you're done.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *d = malloc(4 * ___(int));<br>    for (int i = 0; i &lt; 4; i++) {<br>        d[i] = i * i;<br>    }<br>    printf("%d\n", d[3]);<br>    ___(d);<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* Heap'te 4 elemanlık bir dizi ayır, içine 1, 2, 3, 4 yaz ve toplamlarını yazdır. Çıktı 10 olmalı.<br>Expected: `10`<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *d = malloc(4 * sizeof(int));<br>    int toplam = 0;<br>    for (int i = 0; i &lt; 4; i++) {<br>        d[i] = i + 1;<br>        toplam += 1;<br>    }<br>    printf("%d\n", toplam);<br>    free(d);<br>    return 0;<br>}</pre> | *Challenge:* Set aside a 4-element array on the heap, write 1, 2, 3, 4 into it and print their total. The output should be 10.<br>Expected: `10`<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *d = malloc(4 * sizeof(int));<br>    int total = 0;<br>    for (int i = 0; i &lt; 4; i++) {<br>        d[i] = i + 1;<br>        total += 1;<br>    }<br>    printf("%d\n", total);<br>    free(d);<br>    return 0;<br>}</pre> |

### 9. Özet → Summary

| Türkçe | English |
|---|---|
| - `malloc(bayt)` heap'ten yer ayırır ve adresini döndürür; olmazsa `NULL`.<br>- Boyut için `n * sizeof(tip)` yaz.<br>- İşin bitince `free(p);`, sonra `p = NULL;`.<br>- `free`'den sonra bloğa dokunma. | - `malloc(bytes)` sets aside room on the heap and returns its address; `NULL` if it can't.<br>- For the size, write `n * sizeof(type)`.<br>- When you're done, `free(p);`, then `p = NULL;`.<br>- Don't touch the block after `free`. |
| *In your own words:* Stack ile heap arasındaki farkı kendi cümlenle anlat. `malloc`'a ne zaman ihtiyaç duyarsın? | *In your own words:* Explain the difference between the stack and the heap in your own words. When do you need `malloc`? |

---

## ch5-t5 · C İşaretçi Örnekler

### 1. İşaretçilerle düşün → Thinking in pointers

| Türkçe | English |
|---|---|
| İşaretçilerle çalışırken iki soruyu sor: işaretçi **neyi** gösteriyor ve **ne zaman** ilerliyor? Bu derste ikisini birlikte kullanacaksın. | When working with pointers, ask two questions: **what** does the pointer point to, and **when** does it move on? In this lesson you'll use both together. |

### 2. Sesli harfler → Vowels

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "programlama";<br>    int sesli = 0;<br>    for (char *p = s; *p != '\0'; p++) {<br>        if (*p == 'a' \|\| *p == 'e' \|\| *p == 'i' \|\| *p == 'o' \|\| *p == 'u') {<br>            sesli++;<br>        }<br>    }<br>    printf("%d\n", sesli);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "programming";<br>    int vowels = 0;<br>    for (char *p = s; *p != '\0'; p++) {<br>        if (*p == 'a' \|\| *p == 'e' \|\| *p == 'i' \|\| *p == 'o' \|\| *p == 'u') {<br>            vowels++;<br>        }<br>    }<br>    printf("%d\n", vowels);<br>    return 0;<br>}</pre> |
| `for` döngüsünün değişkeni bir işaretçi: her turda bir harf ilerliyor. | The `for` loop's variable is a pointer: it moves one letter on each round. |

### 3. *p++ → *p++

| Türkçe | English |
|---|---|
| `*p++` önce `*p`'yi kullanır, **sonra** `p`'yi ilerletir. Bu program ne yazar? | `*p++` uses `*p` first and **then** moves `p` on. What does this program print? |
| *Predict:* `5<br>6`<br>Options: 5<br>6 · 6<br>6 · 5<br>5<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {5, 6, 7};<br>    int *p = a;<br>    printf("%d\n", *p++);<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> | *Predict:* `5<br>6`<br>Options: 5<br>6 · 6<br>6 · 5<br>5<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {5, 6, 7};<br>    int *p = a;<br>    printf("%d\n", *p++);<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> |

### 4. 0'a kadar → Up to 0

| Türkçe | English |
|---|---|
| Dizide 0 görene kadar sayıları yazan programı kur. Bir satır bu programa ait değil. | Build the program that prints the numbers in the array until it sees 0. One line doesn't belong in this program. |
| *Put the lines in order:* distractors `(*p)++;`<pre>#include &lt;stdio.h><br>int main() {<br>    int a[4] = {3, 6, 9, 0};<br>    int *p = a;<br>    while (*p != 0) {<br>        printf("%d\n", *p);<br>        p++;<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:* distractors `(*p)++;`<pre>#include &lt;stdio.h><br>int main() {<br>    int a[4] = {3, 6, 9, 0};<br>    int *p = a;<br>    while (*p != 0) {<br>        printf("%d\n", *p);<br>        p++;<br>    }<br>    return 0;<br>}</pre> |

### 5. İlerlemeyen işaretçi → A pointer that doesn't move

| Türkçe | English |
|---|---|
| Bu program "kod" yazmalıydı ama hep aynı harfi yazıyor ve durmuyor. Hatalı satırı bul. | This program should print "cat", but it keeps printing the same letter and never stops. Find the wrong line. |
| *Spot the bug:* line 7 — `p` hiç ilerlemiyor: hep 'k'yı gösteriyor ve koşul hep doğru. Bu satırdan sonra `p++;` gerekir.<br>line 6: Koşul doğru: `'\0'` gelene kadar dön.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "kod";<br>    char *p = s;<br>    while (*p != '\0') {<br>        printf("%c", *p);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> | *Spot the bug:* line 7 — `p` never moves on: it always points to 'c', so the condition is always true. A `p++;` is needed after this line.<br>line 6: The condition is right: loop until `'\0'` comes.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "cat";<br>    char *p = s;<br>    while (*p != '\0') {<br>        printf("%c", *p);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 6. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `p` ile dizide ilerleyerek en büyük elemanı bul. Çıktı 11 olmalı.<br>Expected: `11`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {4, 11, 7, 2};<br>    int *p = a;<br>    int enBuyuk = *p;<br>    printf("%d\n", enBuyuk);<br>    return 0;<br>}</pre> | *Challenge:* Move through the array with `p` and find the largest element. The output should be 11.<br>Expected: `11`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {4, 11, 7, 2};<br>    int *p = a;<br>    int largest = *p;<br>    printf("%d\n", largest);<br>    return 0;<br>}</pre> |

### 7. Özet → Summary

| Türkçe | English |
|---|---|
| - Bir `char *` ile metni `'\0'`'a kadar gezebilirsin.<br>- `*p++`: önce değer, sonra ilerleme. `(*p)++`: değeri artırır, `p` yerinde kalır.<br>- Döngüde işaretçiyi ilerletmeyi unutma. | - With a `char *` you can go through a string up to `'\0'`.<br>- `*p++`: value first, then move on. `(*p)++`: increases the value; `p` stays where it is.<br>- Don't forget to move the pointer on in a loop. |
| *In your own words:* `*p++` ile `(*p)++` arasındaki farkı bir örnekle anlat. | *In your own words:* Explain the difference between `*p++` and `(*p)++` with an example. |

---

## ch6-t1 · C Yapılar

### 1. Farklı tipleri bir arada tutmak → Keeping different types together

| Türkçe | English |
|---|---|
| Bir [[struct\|yapı]], birbiriyle ilgili ama farklı tipteki değerleri tek bir adla toplar:<br><br>```c<br>struct ogrenci {<br>    char ad[20];<br>    int yas;<br>    double ortalama;<br>};<br>```<br><br>Bu, yeni bir tip tanımlar. Alanlara nokta ile ulaşırsın: `s.yas`. | A [[struct]] gathers related values of different types under one name:<br><br>```c<br>struct student {<br>    char name[20];<br>    int age;<br>    double average;<br>};<br>```<br><br>This defines a new type. You reach the fields with a dot: `s.age`. |
| *Simpler:* Yapı bir kimlik kartı gibidir: ad, yaş ve fotoğraf farklı türde bilgiler ama hepsi aynı kartta durur. | *Simpler:* A struct is like an ID card: the name, the age and the photo are different kinds of information, but they're all on the same card. |

### 2. İlk yapın → Your first struct

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct ogrenci {<br>    char ad[20];<br>    int yas;<br>    double ortalama;<br>};<br><br>int main() {<br>    struct ogrenci s = {"Deniz", 19, 3.4};<br>    printf("%s, %d yasinda, ortalama %.1f\n", s.ad, s.yas, s.ortalama);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct student {<br>    char name[20];<br>    int age;<br>    double average;<br>};<br><br>int main() {<br>    struct student s = {"Deniz", 19, 3.4};<br>    printf("%s, %d years old, average %.1f\n", s.name, s.age, s.average);<br>    return 0;<br>}</pre> |

### 3. Bellekte bir yapı → A struct in memory

| Türkçe | English |
|---|---|
| Bir yapı değişkeni, alanlarını içinde taşıyan tek bir kutudur. | A struct variable is a single box that carries its fields inside it. |
| *Step through:* 1) `p` iki alanıyla birlikte oluşturuldu: `x` 3, `y` 4.<br>2) `p.x = 7`: yalnızca `x` alanı değişti.<br>3) line 11<pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct nokta p = {3, 4};<br>    p.x = 7;<br>    printf("%d %d\n", p.x, p.y);<br>    return 0;<br>}</pre> | *Step through:* 1) `p` was created together with its two fields: `x` is 3, `y` is 4.<br>2) `p.x = 7`: only the `x` field changed.<br>3) line 11<pre>#include &lt;stdio.h><br><br>struct point {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct point p = {3, 4};<br>    p.x = 7;<br>    printf("%d %d\n", p.x, p.y);<br>    return 0;<br>}</pre> |

### 4. Alanların yeri → Where the fields go

| Türkçe | English |
|---|---|
| Derleyici her alanı, tipinin sevdiği bir adrese koyar; aralarda **boşluk** (padding) kalabilir. Alanların sırasını değiştir ve `sizeof`'un nasıl değiştiğine bak. | The compiler puts each field at an address its type likes; **gaps** (padding) can be left in between. Change the order of the fields and watch how `sizeof` changes. |
| *Struct layout:* `struct kayit { char harf; int yas; char sinif; }` | *Struct layout:* `struct record { char letter; int age; char group; }` |

### 5. Yapı kopyalanır → A struct is copied

| Türkçe | English |
|---|---|
| Bir yapıyı başka bir yapıya atadığında tüm alanları kopyalanır. Bu program ne yazar? | When you assign one struct to another, all of its fields are copied. What does this program print? |
| *Predict:* `5 9`<br>Options: 5 9 · 9 9 · 5 5<pre>#include &lt;stdio.h><br><br>struct sayac {<br>    int n;<br>};<br><br>int main() {<br>    struct sayac a = {5};<br>    struct sayac b = a;<br>    b.n = 9;<br>    printf("%d %d\n", a.n, b.n);<br>    return 0;<br>}</pre> | *Predict:* `5 9`<br>Options: 5 9 · 9 9 · 5 5<pre>#include &lt;stdio.h><br><br>struct counter {<br>    int n;<br>};<br><br>int main() {<br>    struct counter a = {5};<br>    struct counter b = a;<br>    b.n = 9;<br>    printf("%d %d\n", a.n, b.n);<br>    return 0;<br>}</pre> |

### 6. Noktalı virgül → The semicolon

| Türkçe | English |
|---|---|
| Bu program derlenmiyor. Hatalı satırı bul. | This program doesn't compile. Find the wrong line. |
| *Spot the bug:* line 5 — Yapı tanımı `};` ile biter: kapanan süslü parantezden sonra noktalı virgül gerekir.<br>line 8: Değişken doğru tanımlanmış.<pre>#include &lt;stdio.h><br><br>struct kitap {<br>    int sayfa;<br>}<br><br>int main() {<br>    struct kitap k = {320};<br>    printf("%d\n", k.sayfa);<br>    return 0;<br>}</pre> | *Spot the bug:* line 5 — A struct definition ends with `};`: you need a semicolon after the closing curly brace.<br>line 8: The variable is declared correctly.<pre>#include &lt;stdio.h><br><br>struct book {<br>    int pages;<br>}<br><br>int main() {<br>    struct book k = {320};<br>    printf("%d\n", k.pages);<br>    return 0;<br>}</pre> |

### 7. Yapıyı kullan → Use the struct

| Türkçe | English |
|---|---|
| Boşlukları doldur. Doğru olunca program 320 yazar. | Fill in the gaps. When it's right, the program prints 320. |
| *Fill the gap:* `struct`, `sayfa`<br>Hints: Yapı tipinin adı iki kelimedir. · Hangi alanda 320 var?<pre>#include &lt;stdio.h><br><br>struct kitap {<br>    int sayfa;<br>    int yil;<br>};<br><br>int main() {<br>    ___ kitap k = {320, 2020};<br>    printf("%d\n", k.___);<br>    return 0;<br>}</pre> | *Fill the gap:* `struct`, `pages`<br>Hints: The struct type's name is two words. · Which field holds 320?<pre>#include &lt;stdio.h><br><br>struct book {<br>    int pages;<br>    int year;<br>};<br><br>int main() {<br>    ___ book k = {320, 2020};<br>    printf("%d\n", k.___);<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* Dikdörtgenin alanını (`en` × `boy`) yazdır. Çıktı 20 olmalı.<br>Expected: `20`<pre>#include &lt;stdio.h><br><br>struct dikdortgen {<br>    int en;<br>    int boy;<br>};<br><br>int main() {<br>    struct dikdortgen d = {4, 5};<br>    printf("%d\n", d.en + d.boy);<br>    return 0;<br>}</pre> | *Challenge:* Print the area of the rectangle (`width` × `height`). The output should be 20.<br>Expected: `20`<pre>#include &lt;stdio.h><br><br>struct rect {<br>    int width;<br>    int height;<br>};<br><br>int main() {<br>    struct rect d = {4, 5};<br>    printf("%d\n", d.width + d.height);<br>    return 0;<br>}</pre> |

### 9. Özet → Summary

| Türkçe | English |
|---|---|
| - `struct ad { alanlar };` yeni bir tip tanımlar; sonunda `;` var.<br>- `struct ad degisken = {...};` ve `degisken.alan`.<br>- Atama tüm alanları kopyalar.<br>- Alanların arasında boşluk olabilir; `sizeof` toplamdan büyük çıkabilir. | - `struct name { fields };` defines a new type; there's a `;` at the end.<br>- `struct name variable = {...};` and `variable.field`.<br>- Assignment copies all the fields.<br>- There can be gaps between fields; `sizeof` can be bigger than the sum. |

---

## ch6-t2 · C Yapılar ve İşaretçiler

### 1. Yapıyı gösteren işaretçi → A pointer to a struct

| Türkçe | English |
|---|---|
| Bir yapının adresini bir işaretçide tutabilirsin: `struct nokta *p = &a;`<br><br>Alanlara işaretçi üzerinden ulaşmak için `->` kullanılır: `p->x`, `(*p).x`'in kısa yazılışıdır. | You can keep a struct's address in a pointer: `struct point *p = &a;`<br><br>To reach the fields through a pointer, you use `->`: `p->x` is short for `(*p).x`. |

### 2. Ok ile alan → A field through an arrow

| Türkçe | English |
|---|---|
| *Step through:* 1) line 9<br>2) `p`, `a`'nın adresini tutuyor.<br>3) `p->y = 10`: `p`'nin gösterdiği yapının `y` alanı değişti.<br>4) line 12<pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct nokta a = {1, 2};<br>    struct nokta *p = &a;<br>    p->y = 10;<br>    printf("%d %d\n", a.x, a.y);<br>    return 0;<br>}</pre> | *Step through:* 1) line 9<br>2) `p` holds the address of `a`.<br>3) `p->y = 10`: the `y` field of the struct `p` points to changed.<br>4) line 12<pre>#include &lt;stdio.h><br><br>struct point {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct point a = {1, 2};<br>    struct point *p = &a;<br>    p->y = 10;<br>    printf("%d %d\n", a.x, a.y);<br>    return 0;<br>}</pre> |

### 3. İki nokta → Two points

| Türkçe | English |
|---|---|
| İki noktanın x ve y farkları, aralarındaki uzaklığın temelidir. Bu program uzaklığın **karesini** hesaplıyor: | The x and y differences of two points are the basis of the distance between them. This program works out the **square** of the distance: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>int uzaklikKare(struct nokta *a, struct nokta *b) {<br>    int dx = b->x - a->x;<br>    int dy = b->y - a->y;<br>    return dx * dx + dy * dy;<br>}<br><br>int main() {<br>    struct nokta p = {1, 1};<br>    struct nokta q = {7, 9};<br>    printf("%d\n", uzaklikKare(&p, &q));<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct point {<br>    int x;<br>    int y;<br>};<br><br>int distSquared(struct point *a, struct point *b) {<br>    int dx = b->x - a->x;<br>    int dy = b->y - a->y;<br>    return dx * dx + dy * dy;<br>}<br><br>int main() {<br>    struct point p = {1, 1};<br>    struct point q = {7, 9};<br>    printf("%d\n", distSquared(&p, &q));<br>    return 0;<br>}</pre> |

### 4. İki yazılış → Two ways to write it

| Türkçe | English |
|---|---|
| *Predict:* `7`<br>Options: 7 · 3 · 34<pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct nokta a = {3, 4};<br>    struct nokta *p = &a;<br>    printf("%d\n", (*p).x + p->y);<br>    return 0;<br>}</pre> | *Predict:* `7`<br>Options: 7 · 3 · 34<pre>#include &lt;stdio.h><br><br>struct point {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct point a = {3, 4};<br>    struct point *p = &a;<br>    printf("%d\n", (*p).x + p->y);<br>    return 0;<br>}</pre> |

### 5. Parantez neden? → Why the parentheses?

| Türkçe | English |
|---|---|
| *Quiz:* `*p.x` neden çalışmaz?<br>✅ `.` önce uygulanır: `*(p.x)` olur, ama `p` bir yapı değil, işaretçi. — Evet: `.`'nın önceliği `*`'tan yüksek. Bu yüzden `(*p).x` ya da kısaca `p->x` yazılır.<br>◻️ `*` yapılarla hiç kullanılamaz. — Kullanılır: `(*p).x` geçerlidir.<br>◻️ Çalışır; `p->x` ile aynıdır. — Parantez olmadan anlamı değişir ve derlenmez. | *Quiz:* Why doesn't `*p.x` work?<br>✅ `.` is applied first: it becomes `*(p.x)`, but `p` isn't a struct, it's a pointer. — Yes: `.` has higher precedence than `*`. That's why you write `(*p).x`, or simply `p->x`.<br>◻️ `*` can never be used with structs. — It can: `(*p).x` is valid.<br>◻️ It works; it's the same as `p->x`. — Without the parentheses the meaning changes and it doesn't compile. |

### 6. Heap'te bir yapı → A struct on the heap

| Türkçe | English |
|---|---|
| `malloc` ile bir yapı için de yer ayırabilirsin: | You can set aside room for a struct with `malloc` too: |
| *Runnable:* <pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>struct urun {<br>    int stok;<br>    double fiyat;<br>};<br><br>int main() {<br>    struct urun *u = malloc(sizeof(struct urun));<br>    if (u == NULL) {<br>        return 1;<br>    }<br>    u->stok = 12;<br>    u->fiyat = 4.5;<br>    printf("%d adet, toplam %.2f\n", u->stok, u->stok * u->fiyat);<br>    free(u);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>struct product {<br>    int stock;<br>    double price;<br>};<br><br>int main() {<br>    struct product *u = malloc(sizeof(struct product));<br>    if (u == NULL) {<br>        return 1;<br>    }<br>    u->stock = 12;<br>    u->price = 4.5;<br>    printf("%d items, total %.2f\n", u->stock, u->stock * u->price);<br>    free(u);<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `p` üzerinden noktayı x'te 2, y'de 3 kaydır. Çıktı "5 7" olmalı.<br>Expected: `5 7`<pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct nokta a = {3, 4};<br>    struct nokta *p = &a;<br>    printf("%d %d\n", a.x, a.y);<br>    return 0;<br>}</pre> | *Challenge:* Through `p`, move the point by 2 in x and 3 in y. The output should be "5 7".<br>Expected: `5 7`<pre>#include &lt;stdio.h><br><br>struct point {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct point a = {3, 4};<br>    struct point *p = &a;<br>    printf("%d %d\n", a.x, a.y);<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - `struct tip *p = &degisken;`<br>- `p->alan` ile `(*p).alan` aynıdır.<br>- `*p.alan` yanlıştır: `.` önce uygulanır.<br>- Heap'te yapı: `malloc(sizeof(struct tip))`, sonra `free`. | - `struct type *p = &variable;`<br>- `p->field` and `(*p).field` are the same.<br>- `*p.field` is wrong: `.` is applied first.<br>- A struct on the heap: `malloc(sizeof(struct type))`, then `free`. |

---

## ch6-t3 · C Yapılar ve Fonksiyonlar

### 1. Kopya ya da adres → A copy or an address

| Türkçe | English |
|---|---|
| Bir yapıyı fonksiyona doğrudan verirsen **kopyası** gider; fonksiyon asıl yapıyı değiştiremez. Adresini verirsen değiştirebilir. Büyük yapılarda adres vermek, kopyalamaktan da hızlıdır. | If you pass a struct straight to a function, a **copy** is passed; the function can't change the original. If you pass its address, it can. For big structs, passing the address is also faster than copying. |

### 2. İki fonksiyon, iki sonuç → Two functions, two results

| Türkçe | English |
|---|---|
| `yatir` kopyaya, `yatirGercek` asıl hesaba para yatırıyor. Adım adım izle. | `deposit` puts money into a copy, `depositReal` into the real account. Follow it step by step. |
| *Step through:* 1) line 16<br>2) `h`, `a`'nın kopyası; 50 kopyaya eklendi. `a` hâlâ 100.<br>3) Bu kez `h`, `a`'nın adresini tutuyor: 50 asıl hesaba eklendi.<br>4) line 19<pre>#include &lt;stdio.h><br><br>struct hesap {<br>    int bakiye;<br>};<br><br>void yatir(struct hesap h) {<br>    h.bakiye += 50;<br>}<br><br>void yatirGercek(struct hesap *h) {<br>    h->bakiye += 50;<br>}<br><br>int main() {<br>    struct hesap a = {100};<br>    yatir(a);<br>    yatirGercek(&a);<br>    printf("%d\n", a.bakiye);<br>    return 0;<br>}</pre> | *Step through:* 1) line 16<br>2) `h` is a copy of `a`; 50 was added to the copy. `a` is still 100.<br>3) This time `h` holds the address of `a`: 50 was added to the real account.<br>4) line 19<pre>#include &lt;stdio.h><br><br>struct account {<br>    int balance;<br>};<br><br>void deposit(struct account h) {<br>    h.balance += 50;<br>}<br><br>void depositReal(struct account *h) {<br>    h->balance += 50;<br>}<br><br>int main() {<br>    struct account a = {100};<br>    deposit(a);<br>    depositReal(&a);<br>    printf("%d\n", a.balance);<br>    return 0;<br>}</pre> |

### 3. Yapı döndürmek → Returning a struct

| Türkçe | English |
|---|---|
| Bir fonksiyon bir yapı da döndürebilir: | A function can return a struct too: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>struct nokta orta(struct nokta a, struct nokta b) {<br>    struct nokta m = {(a.x + b.x) / 2, (a.y + b.y) / 2};<br>    return m;<br>}<br><br>int main() {<br>    struct nokta p = {0, 0};<br>    struct nokta q = {8, 6};<br>    struct nokta m = orta(p, q);<br>    printf("(%d, %d)\n", m.x, m.y);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct point {<br>    int x;<br>    int y;<br>};<br><br>struct point middle(struct point a, struct point b) {<br>    struct point m = {(a.x + b.x) / 2, (a.y + b.y) / 2};<br>    return m;<br>}<br><br>int main() {<br>    struct point p = {0, 0};<br>    struct point q = {8, 6};<br>    struct point m = middle(p, q);<br>    printf("(%d, %d)\n", m.x, m.y);<br>    return 0;<br>}</pre> |

### 4. Hangisi değişti? → Which one changed?

| Türkçe | English |
|---|---|
| *Predict:* `4 0`<br>Options: 4 0 · 0 0 · 4 4<pre>#include &lt;stdio.h><br><br>struct s {<br>    int n;<br>};<br><br>void f(struct s x) {<br>    x.n = 0;<br>}<br><br>void g(struct s *x) {<br>    x->n = 0;<br>}<br><br>int main() {<br>    struct s a = {4}, b = {4};<br>    f(a);<br>    g(&b);<br>    printf("%d %d\n", a.n, b.n);<br>    return 0;<br>}</pre> | *Predict:* `4 0`<br>Options: 4 0 · 0 0 · 4 4<pre>#include &lt;stdio.h><br><br>struct s {<br>    int n;<br>};<br><br>void f(struct s x) {<br>    x.n = 0;<br>}<br><br>void g(struct s *x) {<br>    x->n = 0;<br>}<br><br>int main() {<br>    struct s a = {4}, b = {4};<br>    f(a);<br>    g(&b);<br>    printf("%d %d\n", a.n, b.n);<br>    return 0;<br>}</pre> |

### 5. Noktayı yazdır → Print the point

| Türkçe | English |
|---|---|
| Bir noktayı işaretçiyle alıp yazdıran fonksiyonu ve `main`'i kur. | Build the function that takes a point through a pointer and prints it, and the `main` that uses it. |
| *Put the lines in order:*<pre>#include &lt;stdio.h><br>struct nokta {<br>    int x;<br>    int y;<br>};<br>void yaz(struct nokta *p) {<br>    printf("(%d, %d)\n", p->x, p->y);<br>}<br>int main() {<br>    struct nokta a = {2, 5};<br>    yaz(&a);<br>    return 0;<br>}</pre> | *Put the lines in order:*<pre>#include &lt;stdio.h><br>struct point {<br>    int x;<br>    int y;<br>};<br>void show(struct point *p) {<br>    printf("(%d, %d)\n", p->x, p->y);<br>}<br>int main() {<br>    struct point a = {2, 5};<br>    show(&a);<br>    return 0;<br>}</pre> |

### 6. Neden adres? → Why an address?

| Türkçe | English |
|---|---|
| *Quiz:* 100 alanlı büyük bir yapıyı yalnızca okuyacak bir fonksiyona neden adresini vermek iyi bir fikir?<br>✅ Tüm alanları kopyalamak yerine yalnızca bir adres gider; daha hızlıdır. — Evet. Değiştirmeyecekse `const struct tip *p` yazarak bunu açıkça söyleyebilirsin.<br>◻️ Yapılar fonksiyona başka türlü verilemez. — Verilebilir; kopya olarak gider.<br>◻️ Adres verince yapı küçülür. — Yapı aynı kalır; yalnızca kopyalanmaz. | *Quiz:* Why is it a good idea to pass the address of a big struct with 100 fields to a function that only reads it?<br>✅ Only an address is passed instead of copying every field; it's faster. — Yes. If it won't change it, you can say so clearly by writing `const struct type *p`.<br>◻️ There's no other way to pass a struct to a function. — There is; it's passed as a copy.<br>◻️ Passing the address makes the struct smaller. — The struct stays the same; it just isn't copied. |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `buyut` dikdörtgenin enini ve boyunu iki katına çıkarsın. Çıktı "8 10" olmalı.<br>Expected: `8 10`<pre>#include &lt;stdio.h><br><br>struct dikdortgen {<br>    int en;<br>    int boy;<br>};<br><br>void buyut(struct dikdortgen d) {<br>    d.en = d.en * 2;<br>    d.boy = d.boy * 2;<br>}<br><br>int main() {<br>    struct dikdortgen r = {4, 5};<br>    buyut(r);<br>    printf("%d %d\n", r.en, r.boy);<br>    return 0;<br>}</pre> | *Challenge:* Make `enlarge` double the rectangle's width and height. The output should be "8 10".<br>Expected: `8 10`<pre>#include &lt;stdio.h><br><br>struct rect {<br>    int width;<br>    int height;<br>};<br><br>void enlarge(struct rect d) {<br>    d.width = d.width * 2;<br>    d.height = d.height * 2;<br>}<br><br>int main() {<br>    struct rect r = {4, 5};<br>    enlarge(r);<br>    printf("%d %d\n", r.width, r.height);<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Yapıyı doğrudan vermek: kopya gider, asıl değişmez.<br>- Adresini vermek (`&a`, `struct tip *p`): fonksiyon asıl yapıyı değiştirebilir.<br>- Fonksiyonlar yapı döndürebilir. | - Passing a struct directly: a copy is passed and the original doesn't change.<br>- Passing its address (`&a`, `struct type *p`): the function can change the original.<br>- Functions can return structs. |

---

## ch6-t4 · C Unions

### 1. Aynı yeri paylaşan alanlar → Fields that share the same place

| Türkçe | English |
|---|---|
| `union` bir yapıya benzer ama tüm alanları **aynı belleği** paylaşır. Boyutu en büyük alanınki kadardır ve bir anda yalnızca bir alan anlamlıdır: en son yazdığın.<br><br>```c<br>union kutu {<br>    int i;<br>    double d;<br>};<br>``` | A `union` looks like a struct, but all its fields share **the same memory**. Its size is that of its largest field, and only one field means anything at a time: the one you wrote last.<br><br>```c<br>union box {<br>    int i;<br>    double d;<br>};<br>``` |
| *Simpler:* Tek kişilik bir dolap düşün: içine ya ceket ya da şemsiye koyabilirsin; ikisini birden değil. | *Simpler:* Think of a locker with room for one thing: you can put a coat or an umbrella in it, but not both. |

### 2. Boyutları karşılaştır → Compare the sizes

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct s {<br>    int i;<br>    double d;<br>};<br><br>union u {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    printf("struct: %zu bayt\n", sizeof(struct s));<br>    printf("union: %zu bayt\n", sizeof(union u));<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct s {<br>    int i;<br>    double d;<br>};<br><br>union u {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    printf("struct: %zu bytes\n", sizeof(struct s));<br>    printf("union: %zu bytes\n", sizeof(union u));<br>    return 0;<br>}</pre> |
| `struct` iki alanı yan yana tutar; `union` ise yalnızca en büyüğü kadar yer kaplar. | A `struct` keeps both fields side by side; a `union` only takes as much room as its largest field. |

### 3. Son yazılan kazanır → The last one written wins

| Türkçe | English |
|---|---|
| *Predict:* `2.5`<br>Options: 3 · 2.5 · 5.5<pre>#include &lt;stdio.h><br><br>union kutu {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    union kutu k;<br>    k.i = 3;<br>    k.d = 2.5;<br>    printf("%.1f\n", k.d);<br>    return 0;<br>}</pre> | *Predict:* `2.5`<br>Options: 3 · 2.5 · 5.5<pre>#include &lt;stdio.h><br><br>union box {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    union box k;<br>    k.i = 3;<br>    k.d = 2.5;<br>    printf("%.1f\n", k.d);<br>    return 0;<br>}</pre> |
| `k.d = 2.5` yazılınca `k.i`'deki 3'ün üzerine yazıldı. Artık `k.i` anlamsız bir değer tutuyor. | When `k.d = 2.5` was written, it overwrote the 3 in `k.i`. Now `k.i` holds a meaningless value. |

### 4. Kaç bayt? → How many bytes?

| Türkçe | English |
|---|---|
| *Quiz:* `union { char c; int i; double d; }` kaç bayt kaplar?<br>✅ En büyük alan kadar: 8 — Evet: alanlar aynı yeri paylaşır; en büyüğü `double` (8 bayt).<br>◻️ Hepsinin toplamı: 13 — Toplam bir `struct` için geçerli olurdu (boşluklarla birlikte daha da büyük).<br>◻️ En küçüğü kadar: 1 — En büyük alan sığmalı. | *Quiz:* How many bytes does `union { char c; int i; double d; }` take?<br>✅ As many as the largest field: 8 — Yes: the fields share the same place; the largest is the `double` (8 bytes).<br>◻️ All of them added up: 13 — Adding up would apply to a `struct` (even bigger, with the gaps).<br>◻️ As many as the smallest: 1 — The largest field has to fit. |

### 5. Etiketli union → A tagged union

| Türkçe | English |
|---|---|
| Hangi alanın geçerli olduğunu hatırlamak için union genellikle bir **etiketle** birlikte kullanılır: | To remember which field is valid, a union is usually used together with a **tag**: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct deger {<br>    char tur;<br>    union {<br>        int i;<br>        double d;<br>    } v;<br>};<br><br>void yaz(struct deger x) {<br>    if (x.tur == 'i') {<br>        printf("%d\n", x.v.i);<br>    } else {<br>        printf("%.2f\n", x.v.d);<br>    }<br>}<br><br>int main() {<br>    struct deger a = {'i', {.i = 42}};<br>    struct deger b = {'d', {.d = 3.75}};<br>    yaz(a);<br>    yaz(b);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct value {<br>    char kind;<br>    union {<br>        int i;<br>        double d;<br>    } v;<br>};<br><br>void show(struct value x) {<br>    if (x.kind == 'i') {<br>        printf("%d\n", x.v.i);<br>    } else {<br>        printf("%.2f\n", x.v.d);<br>    }<br>}<br><br>int main() {<br>    struct value a = {'i', {.i = 42}};<br>    struct value b = {'d', {.d = 3.75}};<br>    show(a);<br>    show(b);<br>    return 0;<br>}</pre> |

### 6. Yanlış alan → The wrong field

| Türkçe | English |
|---|---|
| Bu program anlamsız bir sayı yazıyor. Hatalı satırı bul. | This program prints a meaningless number. Find the wrong line. |
| *Spot the bug:* line 11 — En son `d`'ye yazıldı; `i` aynı baytları bir tam sayı gibi okur ve anlamsız bir değer verir. `printf("%.1f\n", k.d);` olmalı.<br>line 10: `d`'ye yazmak doğru; sorun sonra hangi alanın okunduğu.<pre>#include &lt;stdio.h><br><br>union kutu {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    union kutu k;<br>    k.d = 1.5;<br>    printf("%d\n", k.i);<br>    return 0;<br>}</pre> | *Spot the bug:* line 11 — The last write was to `d`; `i` reads the same bytes as if they were a whole number and gives a meaningless value. It should be `printf("%.1f\n", k.d);`.<br>line 10: Writing to `d` is right; the problem is which field is read afterwards.<pre>#include &lt;stdio.h><br><br>union box {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    union box k;<br>    k.d = 1.5;<br>    printf("%d\n", k.i);<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* `tur` 'd' iken `d` alanını iki basamakla yazdır. Çıktı 2.50 olmalı.<br>Expected: `2.50`<pre>#include &lt;stdio.h><br><br>int main() {<br>    char tur = 'd';<br>    union {<br>        int i;<br>        double d;<br>    } v;<br>    v.d = 2.5;<br>    if (tur == 'i') {<br>        printf("%d\n", v.i);<br>    }<br>    return 0;<br>}</pre> | *Challenge:* When `kind` is 'd', print the `d` field with two decimal places. The output should be 2.50.<br>Expected: `2.50`<pre>#include &lt;stdio.h><br><br>int main() {<br>    char kind = 'd';<br>    union {<br>        int i;<br>        double d;<br>    } v;<br>    v.d = 2.5;<br>    if (kind == 'i') {<br>        printf("%d\n", v.i);<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - `union`'ın alanları aynı belleği paylaşır; boyutu en büyük alan kadardır.<br>- Yalnızca en son yazılan alan anlamlıdır.<br>- Hangi alanın geçerli olduğunu bir etiketle (`tur`) takip et. | - A `union`'s fields share the same memory; its size is that of the largest field.<br>- Only the field written last means anything.<br>- Keep track of which field is valid with a tag (`kind`). |

---

## ch6-t5 · C Yapı (Struct) Örnekleri

### 1. Yapı dizileri → Arrays of structs

| Türkçe | English |
|---|---|
| Bir sınıfın öğrencileri, bir mağazanın ürünleri… Aynı türden birçok kaydı bir **yapı dizisinde** tutarsın: `s[i].puan`, `i`'nci kaydın puanıdır. | The students in a class, the products in a shop… You keep many records of the same kind in an **array of structs**: `s[i].score` is the score of record `i`. |

### 2. Sınıf ortalaması → The class average

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct ogrenci {<br>    char ad[10];<br>    int puan;<br>};<br><br>int main() {<br>    struct ogrenci s[3] = {{"Ece", 70}, {"Can", 90}, {"Ada", 80}};<br>    int toplam = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        printf("%s: %d\n", s[i].ad, s[i].puan);<br>        toplam += s[i].puan;<br>    }<br>    printf("Ortalama: %.1f\n", toplam / 3.0);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct student {<br>    char name[10];<br>    int score;<br>};<br><br>int main() {<br>    struct student s[3] = {{"Ece", 70}, {"Can", 90}, {"Ada", 80}};<br>    int total = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        printf("%s: %d\n", s[i].name, s[i].score);<br>        total += s[i].score;<br>    }<br>    printf("Average: %.1f\n", total / 3.0);<br>    return 0;<br>}</pre> |

### 3. En iyisini bul → Find the best

| Türkçe | English |
|---|---|
| Şimdiye kadarki en iyinin **indisini** tutup her kaydı onunla karşılaştırıyoruz. | We keep the **index** of the best so far and compare every record with it. |
| *Step through:* 1) Şimdilik en iyi 0. kayıt: Ece (70).<br>2) line 11<br>3) Can'ın 90'ı > Ece'nin 70'i: doğru.<br>4) line 13<br>5) line 11<br>6) Ada'nın 80'i > Can'ın 90'ı: yanlış.<br>7) line 16<pre>#include &lt;stdio.h><br><br>struct ogrenci {<br>    char ad[10];<br>    int puan;<br>};<br><br>int main() {<br>    struct ogrenci s[3] = {{"Ece", 70}, {"Can", 90}, {"Ada", 80}};<br>    int enIyi = 0;<br>    for (int i = 1; i &lt; 3; i++) {<br>        if (s[i].puan > s[enIyi].puan) {<br>            enIyi = i;<br>        }<br>    }<br>    printf("%s\n", s[enIyi].ad);<br>    return 0;<br>}</pre> | *Step through:* 1) For now, the best is record 0: Ece (70).<br>2) line 11<br>3) Can's 90 > Ece's 70: true.<br>4) line 13<br>5) line 11<br>6) Ada's 80 > Can's 90: false.<br>7) line 16<pre>#include &lt;stdio.h><br><br>struct student {<br>    char name[10];<br>    int score;<br>};<br><br>int main() {<br>    struct student s[3] = {{"Ece", 70}, {"Can", 90}, {"Ada", 80}};<br>    int best = 0;<br>    for (int i = 1; i &lt; 3; i++) {<br>        if (s[i].score > s[best].score) {<br>            best = i;<br>        }<br>    }<br>    printf("%s\n", s[best].name);<br>    return 0;<br>}</pre> |

### 4. Sırayı düzenle → Reorder the fields

| Türkçe | English |
|---|---|
| Bir kayıttaki alanları büyükten küçüğe sıralamak boşluğu azaltır. Dene: `sizeof` kaça kadar iniyor? | Ordering a record's fields from largest to smallest reduces the gaps. Try it: how low does `sizeof` go? |
| *Struct layout:* `struct kayit { char harf; double ortalama; char sinif; int yas; }` | *Struct layout:* `struct record { char letter; double average; char group; int age; }` |

### 5. İlk harf → The first letter

| Türkçe | English |
|---|---|
| *Predict:* `C 70`<br>Options: C 70 · E 90 · Can 70<pre>#include &lt;stdio.h><br><br>struct ogrenci {<br>    char ad[10];<br>    int puan;<br>};<br><br>int main() {<br>    struct ogrenci s[2] = {{"Ece", 70}, {"Can", 90}};<br>    printf("%c %d\n", s[1].ad[0], s[0].puan);<br>    return 0;<br>}</pre> | *Predict:* `C 70`<br>Options: C 70 · E 90 · Can 70<pre>#include &lt;stdio.h><br><br>struct student {<br>    char name[10];<br>    int score;<br>};<br><br>int main() {<br>    struct student s[2] = {{"Ece", 70}, {"Can", 90}};<br>    printf("%c %d\n", s[1].name[0], s[0].score);<br>    return 0;<br>}</pre> |

### 6. Ürünleri yazdır → Print the products

| Türkçe | English |
|---|---|
| Bir yapı dizisindeki ürünleri yazdıran programı kur. | Build the program that prints the products in an array of structs. |
| *Put the lines in order:*<pre>#include &lt;stdio.h><br>struct urun {<br>    char ad[10];<br>    int fiyat;<br>};<br>int main() {<br>    struct urun u[2] = {{"Kalem", 5}, {"Defter", 12}};<br>    for (int i = 0; i &lt; 2; i++) {<br>        printf("%s: %d\n", u[i].ad, u[i].fiyat);<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:*<pre>#include &lt;stdio.h><br>struct product {<br>    char name[10];<br>    int price;<br>};<br>int main() {<br>    struct product u[2] = {{"Pen", 5}, {"Notebook", 12}};<br>    for (int i = 0; i &lt; 2; i++) {<br>        printf("%s: %d\n", u[i].name, u[i].price);<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* Ürünlerin toplam fiyatını yazdır. Çıktı 17 olmalı.<br>Expected: `17`<pre>#include &lt;stdio.h><br><br>struct urun {<br>    char ad[10];<br>    int fiyat;<br>};<br><br>int main() {<br>    struct urun u[2] = {{"Kalem", 5}, {"Defter", 12}};<br>    int toplam = 0;<br>    for (int i = 0; i &lt; 2; i++) {<br>        toplam++;<br>    }<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Challenge:* Print the total price of the products. The output should be 17.<br>Expected: `17`<pre>#include &lt;stdio.h><br><br>struct product {<br>    char name[10];<br>    int price;<br>};<br><br>int main() {<br>    struct product u[2] = {{"Pen", 5}, {"Notebook", 12}};<br>    int total = 0;<br>    for (int i = 0; i &lt; 2; i++) {<br>        total++;<br>    }<br>    printf("%d\n", total);<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Yapı dizisi: `struct tip ad[n]`, eleman `ad[i].alan`.<br>- "En iyi" gibi aramalarda değeri değil, indisi tutmak işe yarar.<br>- Alanları büyükten küçüğe sıralamak boşluğu azaltır. | - An array of structs: `struct type name[n]`, element `name[i].field`.<br>- For searches like "the best", keeping the index rather than the value is useful.<br>- Ordering the fields from largest to smallest reduces the gaps. |

---

## ch6-t6 · C Dosya İşleme

### 1. Dosyalar → Files

| Türkçe | English |
|---|---|
| Program bitince değişkenler kaybolur; kalıcı bir şey için [[file\|dosyaya]] yazarsın.<br><br>- `FILE *f = fopen("ad.txt", "w");` açar. Modlar: `"w"` yaz (siler, yoksa oluşturur), `"r"` oku, `"a"` sona ekle.<br>- `fprintf(f, ...)` yazar, `fscanf(f, ...)` ya da `fgets` okur.<br>- `fclose(f);` kapatır.<br><br>Açılamazsa `fopen` `NULL` döndürür. | When a program ends, its variables are gone; for something that lasts, you write to a [[file]].<br><br>- `FILE *f = fopen("name.txt", "w");` opens it. Modes: `"w"` write (empties it, or creates it if it doesn't exist), `"r"` read, `"a"` append to the end.<br>- `fprintf(f, ...)` writes; `fscanf(f, ...)` or `fgets` reads.<br>- `fclose(f);` closes it.<br><br>If it can't be opened, `fopen` returns `NULL`. |

### 2. Yaz, sonra oku → Write, then read

| Türkçe | English |
|---|---|
| Dosya paneli, program ilerledikçe dosyanın içinde ne olduğunu gösteriyor. | The file pane shows what's in the file as the program goes on. |
| *Step through:* 1) `"w"`: dosya boş olarak açıldı (yoksa oluşturuldu).<br>2) line 5<br>3) line 6<br>4) `fclose`: yazılanlar kaydedildi.<br>5) Şimdi okumak için açıldı; okuma dosyanın başından başlar.<br>6) `fscanf` bir kelime ve bir sayı okudu: ilk satır.<br>7) line 12<br>8) line 13<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("notlar.txt", "w");<br>    fprintf(f, "Ali 85\n");<br>    fprintf(f, "Ece 92\n");<br>    fclose(f);<br>    f = fopen("notlar.txt", "r");<br>    char ad[10];<br>    int puan;<br>    fscanf(f, "%s %d", ad, &puan);<br>    printf("%s: %d\n", ad, puan);<br>    fclose(f);<br>    return 0;<br>}</pre> | *Step through:* 1) `"w"`: the file was opened empty (or created if it didn't exist).<br>2) line 5<br>3) line 6<br>4) `fclose`: what was written is saved.<br>5) Now it's opened for reading; reading starts at the beginning of the file.<br>6) `fscanf` read a word and a number: the first line.<br>7) line 12<br>8) line 13<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("grades.txt", "w");<br>    fprintf(f, "Ali 85\n");<br>    fprintf(f, "Ece 92\n");<br>    fclose(f);<br>    f = fopen("grades.txt", "r");<br>    char name[10];<br>    int score;<br>    fscanf(f, "%s %d", name, &score);<br>    printf("%s: %d\n", name, score);<br>    fclose(f);<br>    return 0;<br>}</pre> |

### 3. Sona ekle → Append to the end

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("gunluk.txt", "w");<br>    fprintf(f, "Pazartesi: 2 saat\n");<br>    fclose(f);<br><br>    f = fopen("gunluk.txt", "a");<br>    fprintf(f, "Sali: 1 saat\n");<br>    fclose(f);<br><br>    f = fopen("gunluk.txt", "r");<br>    char satir[50];<br>    while (fgets(satir, 50, f) != NULL) {<br>        printf("%s", satir);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("diary.txt", "w");<br>    fprintf(f, "Monday: 2 hours\n");<br>    fclose(f);<br><br>    f = fopen("diary.txt", "a");<br>    fprintf(f, "Tuesday: 1 hour\n");<br>    fclose(f);<br><br>    f = fopen("diary.txt", "r");<br>    char line[50];<br>    while (fgets(line, 50, f) != NULL) {<br>        printf("%s", line);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> |
| `"a"` yerine `"w"` yazıp çalıştır: Pazartesi satırı kaybolur. | Write `"w"` instead of `"a"` and run it: the Monday line disappears. |

### 4. Yeniden w → w again

| Türkçe | English |
|---|---|
| *Predict:* `iki`<br>Options: bir · iki · bir<br>iki<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("a.txt", "w");<br>    fprintf(f, "bir\n");<br>    fclose(f);<br>    f = fopen("a.txt", "w");<br>    fprintf(f, "iki\n");<br>    fclose(f);<br>    f = fopen("a.txt", "r");<br>    char s[10];<br>    fgets(s, 10, f);<br>    printf("%s", s);<br>    fclose(f);<br>    return 0;<br>}</pre> | *Predict:* `two`<br>Options: one · two · one<br>two<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("a.txt", "w");<br>    fprintf(f, "one\n");<br>    fclose(f);<br>    f = fopen("a.txt", "w");<br>    fprintf(f, "two\n");<br>    fclose(f);<br>    f = fopen("a.txt", "r");<br>    char s[10];<br>    fgets(s, 10, f);<br>    printf("%s", s);<br>    fclose(f);<br>    return 0;<br>}</pre> |

### 5. Hangi mod? → Which mode?

| Türkçe | English |
|---|---|
| *Quiz:* Bir kayıt dosyasının sonuna, eskileri silmeden yeni bir satır eklemek istiyorsun. Hangi mod?<br>✅ `"a"` — Evet: "append", yani sona ekle.<br>◻️ `"w"` — `"w"` dosyayı açarken içini siler.<br>◻️ `"r"` — `"r"` yalnızca okur; yazamazsın. | *Quiz:* You want to add a new line to the end of a log file without deleting the old ones. Which mode?<br>✅ `"a"` — Yes: "append", that is, add to the end.<br>◻️ `"w"` — `"w"` empties the file when it opens it.<br>◻️ `"r"` — `"r"` only reads; you can't write. |

### 6. Olmayan dosya → A file that isn't there

| Türkçe | English |
|---|---|
| `yok.txt` diye bir dosya yoksa bu program çöker. Hatalı satırı bul. | If there's no file called `missing.txt`, this program crashes. Find the wrong line. |
| *Spot the bug:* line 6 — Dosya açılamazsa `f` `NULL` olur ve `fgets` olmayan bir dosyadan okumaya çalışır. Önce `if (f == NULL) { ... }` ile denetle.<br>line 4: `fopen` doğru; ama başarısız olabilir. Sonucu ne zaman denetliyorsun?<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("yok.txt", "r");<br>    char s[20];<br>    fgets(s, 20, f);<br>    printf("%s", s);<br>    fclose(f);<br>    return 0;<br>}</pre> | *Spot the bug:* line 6 — If the file can't be opened, `f` is `NULL` and `fgets` tries to read from a file that doesn't exist. Check first with `if (f == NULL) { ... }`.<br>line 4: `fopen` is right, but it can fail. When do you check the result?<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("missing.txt", "r");<br>    char s[20];<br>    fgets(s, 20, f);<br>    printf("%s", s);<br>    fclose(f);<br>    return 0;<br>}</pre> |

### 7. Aç ve kapat → Open and close

| Türkçe | English |
|---|---|
| Boşlukları doldur. Doğru olunca program "Yazildi" yazar. | Fill in the gaps. When it's right, the program prints "Written". |
| *Fill the gap:* `w`, `fclose`<br>Hints: Yazmak için açıyorsun. · İşin bitince dosyayı kapat.<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("sayilar.txt", "___");<br>    for (int i = 1; i &lt;= 3; i++) {<br>        fprintf(f, "%d\n", i);<br>    }<br>    ___(f);<br>    printf("Yazildi\n");<br>    return 0;<br>}</pre> | *Fill the gap:* `w`, `fclose`<br>Hints: You're opening it to write. · Close the file when you're done.<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("numbers.txt", "___");<br>    for (int i = 1; i &lt;= 3; i++) {<br>        fprintf(f, "%d\n", i);<br>    }<br>    ___(f);<br>    printf("Written\n");<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* Dosyaya yazılan üç sayıyı okuyup toplamını yazdır. Çıktı 6 olmalı.<br>Expected: `6`<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("s.txt", "w");<br>    fprintf(f, "1 2 3\n");<br>    fclose(f);<br>    f = fopen("s.txt", "r");<br>    int x, toplam = 0;<br>    fscanf(f, "%d", &x);<br>    toplam += x;<br>    fclose(f);<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Challenge:* Read the three numbers written to the file and print their total. The output should be 6.<br>Expected: `6`<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("s.txt", "w");<br>    fprintf(f, "1 2 3\n");<br>    fclose(f);<br>    f = fopen("s.txt", "r");<br>    int x, total = 0;<br>    fscanf(f, "%d", &x);<br>    total += x;<br>    fclose(f);<br>    printf("%d\n", total);<br>    return 0;<br>}</pre> |

### 9. Özet → Summary

| Türkçe | English |
|---|---|
| - `fopen(ad, mod)` → `FILE *`; başarısızsa `NULL`.<br>- `"w"` siler ve yazar, `"a"` sona ekler, `"r"` okur.<br>- `fprintf` yazar; `fscanf` ve `fgets` okur.<br>- Her `fopen`'ın bir `fclose`'u olsun. | - `fopen(name, mode)` → `FILE *`; `NULL` if it fails.<br>- `"w"` empties and writes, `"a"` appends to the end, `"r"` reads.<br>- `fprintf` writes; `fscanf` and `fgets` read.<br>- Every `fopen` should have an `fclose`. |

---

## ch6-t7 · C Dosya Örnekleri

### 1. Dosyayı sonuna kadar oku → Reading a file to the end

| Türkçe | English |
|---|---|
| Bir dosyada kaç satır olduğunu çoğu zaman bilmezsin. İki yaygın kalıp:<br><br>- `while (fgets(satir, boyut, f) != NULL)`: satır satır, dosya bitince `NULL`.<br>- `while (fscanf(f, "%d", &x) == 1)`: `fscanf` okuyabildiği öğe sayısını döndürür; dosya bitince 1 olmaz. | You often don't know how many lines a file has. Two common patterns:<br><br>- `while (fgets(line, size, f) != NULL)`: line by line; `NULL` when the file ends.<br>- `while (fscanf(f, "%d", &x) == 1)`: `fscanf` returns how many items it could read; when the file ends, that isn't 1. |

### 2. Ortalamayı bul → Find the average

| Türkçe | English |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("puanlar.txt", "w");<br>    fprintf(f, "70 85 90 60\n");<br>    fclose(f);<br><br>    f = fopen("puanlar.txt", "r");<br>    int x, toplam = 0, adet = 0;<br>    while (fscanf(f, "%d", &x) == 1) {<br>        toplam += x;<br>        adet++;<br>    }<br>    fclose(f);<br>    printf("%d puan, ortalama %.2f\n", adet, (double)toplam / adet);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("scores.txt", "w");<br>    fprintf(f, "70 85 90 60\n");<br>    fclose(f);<br><br>    f = fopen("scores.txt", "r");<br>    int x, total = 0, count = 0;<br>    while (fscanf(f, "%d", &x) == 1) {<br>        total += x;<br>        count++;<br>    }<br>    fclose(f);<br>    printf("%d scores, average %.2f\n", count, (double)total / count);<br>    return 0;<br>}</pre> |

### 3. Satırları say → Count the lines

| Türkçe | English |
|---|---|
| `fgets` her turda bir satır okuyor; dosya bitince `NULL` döndürüyor. | `fgets` reads one line each round; when the file ends, it returns `NULL`. |
| *Step through:* 1) line 4<br>2) line 5<br>3) Okumak için yeniden açıldı.<br>4) `fgets` ilk satırı okudu (sonundaki satır sonuyla birlikte).<br>5) line 11<br>6) line 10<br>7) line 11<br>8) Okunacak satır kalmadı: `fgets` `NULL` döndürdü, döngü bitti.<br>9) line 14<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("liste.txt", "w");<br>    fprintf(f, "elma\narmut\n");<br>    fclose(f);<br>    f = fopen("liste.txt", "r");<br>    char satir[20];<br>    int n = 0;<br>    while (fgets(satir, 20, f) != NULL) {<br>        n++;<br>    }<br>    fclose(f);<br>    printf("%d satir\n", n);<br>    return 0;<br>}</pre> | *Step through:* 1) line 4<br>2) line 5<br>3) It was opened again for reading.<br>4) `fgets` read the first line (with the line break at its end).<br>5) line 11<br>6) line 10<br>7) line 11<br>8) No lines left to read: `fgets` returned `NULL` and the loop ended.<br>9) line 14<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("list.txt", "w");<br>    fprintf(f, "apple\narmut\n");<br>    fclose(f);<br>    f = fopen("list.txt", "r");<br>    char line[20];<br>    int n = 0;<br>    while (fgets(line, 20, f) != NULL) {<br>        n++;<br>    }<br>    fclose(f);<br>    printf("%d lines\n", n);<br>    return 0;<br>}</pre> |

### 4. w sonra a → w, then a

| Türkçe | English |
|---|---|
| *Predict:* `A<br>B`<br>Options: A<br>B · B · A<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("g.txt", "w");<br>    fprintf(f, "A\n");<br>    fclose(f);<br>    f = fopen("g.txt", "a");<br>    fprintf(f, "B\n");<br>    fclose(f);<br>    f = fopen("g.txt", "r");<br>    char s[5];<br>    while (fgets(s, 5, f) != NULL) {<br>        printf("%s", s);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> | *Predict:* `A<br>B`<br>Options: A<br>B · B · A<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("g.txt", "w");<br>    fprintf(f, "A\n");<br>    fclose(f);<br>    f = fopen("g.txt", "a");<br>    fprintf(f, "B\n");<br>    fclose(f);<br>    f = fopen("g.txt", "r");<br>    char s[5];<br>    while (fgets(s, 5, f) != NULL) {<br>        printf("%s", s);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> |

### 5. fscanf ne döndürür? → What does fscanf return?

| Türkçe | English |
|---|---|
| *Quiz:* `fscanf(f, "%d %d", &a, &b)` dosyanın sonunda çağrılırsa ne döndürür?<br>✅ Okuyabildiği öğe sayısından azını (dosya bitince `EOF`) — Evet: başarılı okumada 2 döndürür. Bu yüzden döngüde `== 2` diye denetlersin.<br>◻️ Her zaman 0 — Başarılı okumada okunan öğe sayısını döndürür.<br>◻️ Okuduğu sayıların toplamını — Sayıları değişkenlere yazar; döndürdüğü şey kaç tane okuduğudur. | *Quiz:* What does `fscanf(f, "%d %d", &a, &b)` return if it's called at the end of the file?<br>✅ Fewer than the number of items it should read (`EOF` when the file has ended) — Yes: on a successful read it returns 2. That's why you check `== 2` in the loop.<br>◻️ Always 0 — On a successful read it returns how many items were read.<br>◻️ The total of the numbers it read — It writes the numbers into the variables; what it returns is how many it read. |

### 6. Kayıtları sakla → Saving records

| Türkçe | English |
|---|---|
| Yapılar ve dosyalar birlikte: kayıtları dosyaya yaz, sonra geri oku. | Structs and files together: write the records to a file, then read them back. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct ogrenci {<br>    char ad[10];<br>    int puan;<br>};<br><br>int main() {<br>    struct ogrenci s[2] = {{"Ece", 70}, {"Can", 90}};<br>    FILE *f = fopen("sinif.txt", "w");<br>    for (int i = 0; i &lt; 2; i++) {<br>        fprintf(f, "%s %d\n", s[i].ad, s[i].puan);<br>    }<br>    fclose(f);<br><br>    f = fopen("sinif.txt", "r");<br>    struct ogrenci o;<br>    while (fscanf(f, "%s %d", o.ad, &o.puan) == 2) {<br>        printf("%s -> %d\n", o.ad, o.puan);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct student {<br>    char name[10];<br>    int score;<br>};<br><br>int main() {<br>    struct student s[2] = {{"Ece", 70}, {"Can", 90}};<br>    FILE *f = fopen("group.txt", "w");<br>    for (int i = 0; i &lt; 2; i++) {<br>        fprintf(f, "%s %d\n", s[i].name, s[i].score);<br>    }<br>    fclose(f);<br><br>    f = fopen("group.txt", "r");<br>    struct student o;<br>    while (fscanf(f, "%s %d", o.name, &o.score) == 2) {<br>        printf("%s -> %d\n", o.name, o.score);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| *Challenge:* Dosyadaki sayıların en büyüğünü yazdır. Çıktı 9 olmalı.<br>Expected: `9`<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("n.txt", "w");<br>    fprintf(f, "4 9 2\n");<br>    fclose(f);<br>    f = fopen("n.txt", "r");<br>    int x, enBuyuk = 0;<br>    while (fscanf(f, "%d", &x) == 1) {<br>        enBuyuk = x;<br>    }<br>    fclose(f);<br>    printf("%d\n", enBuyuk);<br>    return 0;<br>}</pre> | *Challenge:* Print the largest of the numbers in the file. The output should be 9.<br>Expected: `9`<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("n.txt", "w");<br>    fprintf(f, "4 9 2\n");<br>    fclose(f);<br>    f = fopen("n.txt", "r");<br>    int x, largest = 0;<br>    while (fscanf(f, "%d", &x) == 1) {<br>        largest = x;<br>    }<br>    fclose(f);<br>    printf("%d\n", largest);<br>    return 0;<br>}</pre> |

### 8. Özet → Summary

| Türkçe | English |
|---|---|
| - Satır satır: `while (fgets(...) != NULL)`.<br>- Değer değer: `while (fscanf(...) == okunacak_sayi)`.<br>- Yapıları `fprintf` ile satır satır yazıp `fscanf` ile geri okuyabilirsin. | - Line by line: `while (fgets(...) != NULL)`.<br>- Value by value: `while (fscanf(...) == items_to_read)`.<br>- You can write structs line by line with `fprintf` and read them back with `fscanf`. |
| *In your own words:* Bir programın verilerini dosyaya yazması neden önemli? Kendi hayatından bir örnek ver. | *In your own words:* Why does it matter that a program can write its data to a file? Give an example from your own life. |

---

**Total:** 36 lessons, 297 cards.
