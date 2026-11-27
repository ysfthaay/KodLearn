# Lessons — Türkçe ↔ English (review)

**Status:** draft by Claude, waiting for Yusuf's review · **Plan:** `docs/lessons-plan.md` (decision 4)

Source: `content/lessons/en/*.json`, generated into this file by `node content/generate.mjs`.

---

## ch1-t1 · C Dilini Tanıyalım

### 1. C nedir? → What is C?

| Türkçe | English |
|---|---|
| C bir programlama dilidir. 1972'de Bell Labs'te **Dennis Ritchie** tarafından geliştirildi.<br><br>C hızlıdır ve bilgisayarın donanımına yakındır. Bu yüzden işletim sistemleri (örneğin Linux), oyun motorları ve çamaşır makinesi gibi cihazlardaki küçük bilgisayarlar çoğunlukla C ile yazılır. | C is a programming language. It was created in 1972 by **Dennis Ritchie** at Bell Labs.<br><br>C is fast and close to the computer's hardware. That's why operating systems (such as Linux), game engines and the small computers inside devices like washing machines are often written in C. |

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

### 5. Kendin dene → Try it yourself

| Türkçe | English |
|---|---|
| Şimdi küçük bir değişiklik yap. Sadece tırnak içindeki metni değiştirmen yeterli. | Now make one small change. You only need to change the text in quotes. |
| *Challenge:* Programı, ekrana Merhaba KodLearn! yazacak şekilde değiştir.<br>Expected: `Merhaba KodLearn!`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Merhaba Dunya!\n");<br>    return 0;<br>}</pre> | *Challenge:* Change the program so it prints Hello KodLearn!.<br>Expected: `Hello KodLearn!`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Hello World!\n");<br>    return 0;<br>}</pre> |

### 6. Kod nasıl çalışır? → How does code run?

| Türkçe | English |
|---|---|
| Bilgisayar C kodunu doğrudan anlamaz. **Derleyici** denen bir program (örneğin `gcc`) kodunu bilgisayarın anladığı makine koduna çevirir; sonra bu kod çalışır.<br><br>KodLearn bunu senin için yapar: editörde **Çalıştır**'a bastığında kodun derlenir ve çalıştırılır. Bir yazım hatası varsa derleyici hangi satırda olduğunu söyler. | A computer doesn't understand C code directly. A program called a **compiler** (for example `gcc`) translates your code into machine code the computer understands; then that code runs.<br><br>KodLearn does this for you: when you press **Run** in the editor, your code is compiled and run. If there's a typo, the compiler tells you which line it's on. |

### 7. Özet → Summary

| Türkçe | English |
|---|---|
| - C, hızlı ve donanıma yakın bir programlama dilidir.<br>- Her C programı `main` fonksiyonundan başlar.<br>- `printf` ekrana yazar, `\n` yeni satıra geçer.<br>- Derleyici kodu çalıştırılabilir hâle getirir.<br><br>Sıradaki adım: ilk problemi çözerek kendi `printf` satırını yaz. | - C is a fast programming language that is close to the hardware.<br>- Every C program starts in the `main` function.<br>- `printf` prints to the screen, and `\n` moves to a new line.<br>- A compiler turns code into something that can run.<br><br>Next step: solve the first problem by writing your own `printf` line. |

---

**Total:** 1 lessons, 7 cards.
