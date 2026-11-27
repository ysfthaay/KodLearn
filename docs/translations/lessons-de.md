# Lessons — Türkçe ↔ Deutsch (review)

**Status:** draft by Claude, waiting for Yusuf's review · **Plan:** `docs/lessons-plan.md` (decision 4)

Source: `content/lessons/de/*.json`, generated into this file by `node content/generate.mjs`.

---

## ch1-t1 · C Dilini Tanıyalım

### 1. C nedir? → Was ist C?

| Türkçe | Deutsch |
|---|---|
| C bir programlama dilidir. 1972'de Bell Labs'te **Dennis Ritchie** tarafından geliştirildi.<br><br>C hızlıdır ve bilgisayarın donanımına yakındır. Bu yüzden işletim sistemleri (örneğin Linux), oyun motorları ve çamaşır makinesi gibi cihazlardaki küçük bilgisayarlar çoğunlukla C ile yazılır. | C ist eine Programmiersprache. Sie wurde 1972 von **Dennis Ritchie** bei den Bell Labs entwickelt.<br><br>C ist schnell und nah an der Hardware des Computers. Deshalb sind Betriebssysteme (zum Beispiel Linux), Spiele-Engines und die kleinen Computer in Geräten wie Waschmaschinen oft in C geschrieben. |

### 2. Neden C öğrenmeli? → Warum C lernen?

| Türkçe | Deutsch |
|---|---|
| - Bilgisayarın belleği nasıl kullandığını adım adım görürsün.<br>- C++, Java ve Python gibi birçok dil C'den etkilenmiştir; C'yi bilen onları daha kolay öğrenir.<br>- Küçük ve sade bir dildir: az kural, çok pratik. | - Du siehst Schritt für Schritt, wie ein Computer seinen Speicher nutzt.<br>- Viele Sprachen wie C++, Java und Python wurden von C beeinflusst; wer C kann, lernt sie leichter.<br>- C ist eine kleine, schlichte Sprache: wenige Regeln, viel Übung. |

### 3. İlk programın → Dein erstes Programm

| Türkçe | Deutsch |
|---|---|
| Çoğu programcı yeni bir dile ekrana bir selam yazdırarak başlar. C'de bu program şöyle görünür: | Die meisten fangen mit einer neuen Sprache an, indem sie einen Gruß ausgeben. In C sieht dieses Programm so aus: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Merhaba Dunya!\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Hallo Welt!\n");<br>    return 0;<br>}</pre> |
| Program çalışınca ekranda `Merhaba Dunya!` yazar. **Çalıştır**'a basıp dene; istersen metni değiştirip tekrar çalıştır. | Wenn das Programm läuft, steht auf dem Bildschirm `Hallo Welt!`. Drück auf **Ausführen**, um es auszuprobieren; ändere ruhig den Text und führ es noch einmal aus. |

### 4. Satır satır → Zeile für Zeile

| Türkçe | Deutsch |
|---|---|
| <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Merhaba Dunya!\n");<br>    return 0;<br>}</pre> | <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Hallo Welt!\n");<br>    return 0;<br>}</pre> |
| - `#include <stdio.h>`: ekrana yazmak için gereken araçları (`printf` gibi) programa ekler.<br>- `int main()`: programın başladığı yer. Her C programında bir `main` vardır.<br>- `printf("...")`: tırnak içindeki metni ekrana yazar. `\n` satır sonu demektir.<br>- `return 0;`: programın sorunsuz bittiğini söyler.<br>- `{ }` süslü parantezler bir bloğun başını ve sonunu gösterir; `;` her komutun sonuna gelir. | - `#include <stdio.h>`: bindet die Werkzeuge zum Ausgeben (wie `printf`) ins Programm ein.<br>- `int main()`: hier beginnt das Programm. Jedes C-Programm hat ein `main`.<br>- `printf("...")`: gibt den Text in Anführungszeichen aus. `\n` bedeutet neue Zeile.<br>- `return 0;`: sagt, dass das Programm ohne Probleme beendet wurde.<br>- Geschweifte Klammern `{ }` markieren Anfang und Ende eines Blocks; `;` steht am Ende jeder Anweisung. |

### 5. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| Şimdi küçük bir değişiklik yap. Sadece tırnak içindeki metni değiştirmen yeterli. | Jetzt eine kleine Änderung. Du musst nur den Text in den Anführungszeichen ändern. |
| *Challenge:* Programı, ekrana Merhaba KodLearn! yazacak şekilde değiştir.<br>Expected: `Merhaba KodLearn!`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Merhaba Dunya!\n");<br>    return 0;<br>}</pre> | *Challenge:* Ändere das Programm so, dass es Hallo KodLearn! ausgibt.<br>Expected: `Hallo KodLearn!`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Hallo Welt!\n");<br>    return 0;<br>}</pre> |

### 6. Kod nasıl çalışır? → Wie läuft Code?

| Türkçe | Deutsch |
|---|---|
| Bilgisayar C kodunu doğrudan anlamaz. **Derleyici** denen bir program (örneğin `gcc`) kodunu bilgisayarın anladığı makine koduna çevirir; sonra bu kod çalışır.<br><br>KodLearn bunu senin için yapar: editörde **Çalıştır**'a bastığında kodun derlenir ve çalıştırılır. Bir yazım hatası varsa derleyici hangi satırda olduğunu söyler. | Ein Computer versteht C-Code nicht direkt. Ein Programm namens **Compiler** (zum Beispiel `gcc`) übersetzt deinen Code in Maschinencode, den der Computer versteht; dann läuft dieser Code.<br><br>KodLearn macht das für dich: Wenn du im Editor auf **Ausführen** drückst, wird dein Code kompiliert und ausgeführt. Bei einem Tippfehler sagt dir der Compiler, in welcher Zeile er steht. |

### 7. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - C, hızlı ve donanıma yakın bir programlama dilidir.<br>- Her C programı `main` fonksiyonundan başlar.<br>- `printf` ekrana yazar, `\n` yeni satıra geçer.<br>- Derleyici kodu çalıştırılabilir hâle getirir.<br><br>Sıradaki adım: ilk problemi çözerek kendi `printf` satırını yaz. | - C ist eine schnelle Programmiersprache, nah an der Hardware.<br>- Jedes C-Programm beginnt in der Funktion `main`.<br>- `printf` gibt etwas auf dem Bildschirm aus, `\n` beginnt eine neue Zeile.<br>- Ein Compiler macht aus Code etwas, das laufen kann.<br><br>Nächster Schritt: Löse die erste Aufgabe und schreib deine eigene `printf`-Zeile. |

---

**Total:** 1 lessons, 7 cards.
