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

**Total:** 14 lessons, 117 cards.
