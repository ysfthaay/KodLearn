# Lessons — Türkçe ↔ Deutsch (review)

**Status:** draft by Claude, waiting for Yusuf's review · **Plan:** `docs/lessons-plan.md` (decision 4)

Source: `content/lessons/de/*.json`, generated into this file by `node content/generate.mjs`.

---

## ch1-t1 · C Dilini Tanıyalım

### 1. C nedir? → Was ist C?

| Türkçe | Deutsch |
|---|---|
| C bir programlama dilidir. 1972'de Bell Labs'te **Dennis Ritchie** tarafından geliştirildi.<br><br>C hızlıdır ve bilgisayarın donanımına yakındır. Bu yüzden işletim sistemleri (örneğin Linux), oyun motorları ve çamaşır makinesi gibi cihazlardaki küçük bilgisayarlar çoğunlukla C ile yazılır. | C ist eine Programmiersprache. Sie wurde 1972 von **Dennis Ritchie** bei den Bell Labs entwickelt.<br><br>C ist schnell und nah an der Hardware des Computers. Deshalb sind Betriebssysteme (zum Beispiel Linux), Spiele-Engines und die kleinen Computer in Geräten wie Waschmaschinen oft in C geschrieben. |
| *Simpler:* C, bilgisayara ne yapacağını söylediğimiz bir dildir. Hızlıdır; telefonlarda, oyunlarda ve ev aletlerinde çalışan programlar çoğu zaman C ile yazılır. | *Simpler:* C ist eine Sprache, mit der wir einem Computer sagen, was er tun soll. Sie ist schnell, deshalb sind Programme in Handys, Spielen und Haushaltsgeräten oft in C geschrieben. |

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
| *Quiz:* `printf` içindeki `\n` ne yapar?<br>✅ Yeni bir satıra geçer. — `\n` "satır sonu" karakteridir; sonra yazılanlar bir alt satırda başlar.<br>◻️ Ekrana ters bölü ve n harfi yazar. — Ters bölü bir kaçış işaretidir: `\n` iki harf değil, tek bir özel karakterdir.<br>◻️ Programı bitirir. — Programı bitiren `return 0;` satırıdır; `\n` sadece satır atlar. | *Quiz:* Was macht `\n` in `printf`?<br>✅ Es beginnt eine neue Zeile. — `\n` ist das Zeichen für "neue Zeile"; was danach ausgegeben wird, beginnt eine Zeile tiefer.<br>◻️ Es gibt einen Rückwärtsschrägstrich und den Buchstaben n aus. — Der Rückwärtsschrägstrich ist ein Escape-Zeichen: `\n` sind nicht zwei Buchstaben, sondern ein besonderes Zeichen.<br>◻️ Es beendet das Programm. — `return 0;` beendet das Programm; `\n` beginnt nur eine neue Zeile. |

### 5. Önce düşün → Erst nachdenken

| Türkçe | Deutsch |
|---|---|
| Çalıştırmadan önce düşün: iki `printf` arka arkaya ne yazar? | Denk nach, bevor du es ausführst: Was geben zwei `printf` hintereinander aus? |
| *Predict:* `C ogreniyorum`<br>Options: C<br>ogreniyorum · C ogreniyorum · Cogreniyorum<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("C ");<br>    printf("ogreniyorum\n");<br>    return 0;<br>}</pre> | *Predict:* `C macht Spass`<br>Options: C<br>macht Spass · C macht Spass · Cmacht Spass<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("C ");<br>    printf("macht Spass\n");<br>    return 0;<br>}</pre> |

### 6. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| Şimdi küçük bir değişiklik yap. Sadece tırnak içindeki metni değiştirmen yeterli. | Jetzt eine kleine Änderung. Du musst nur den Text in den Anführungszeichen ändern. |
| *Challenge:* Programı, ekrana Merhaba KodLearn! yazacak şekilde değiştir.<br>Expected: `Merhaba KodLearn!`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Merhaba Dunya!\n");<br>    return 0;<br>}</pre> | *Challenge:* Ändere das Programm so, dass es Hallo KodLearn! ausgibt.<br>Expected: `Hallo KodLearn!`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Hallo Welt!\n");<br>    return 0;<br>}</pre> |

### 7. Eksik parçalar → Fehlende Teile

| Türkçe | Deutsch |
|---|---|
| Eksik iki parçayı yaz, sonra **Kontrol et**'e bas. | Schreib die zwei fehlenden Teile und drück dann auf **Prüfen**. |
| *Fill the gap:* `stdio.h`, `printf`<br>Hints: İlk boşluk, ekrana yazma araçlarını getiren kütüphanenin adı. · İkinci boşluk, ekrana metin yazan fonksiyon.<pre>#include &lt;___><br><br>int main() {<br>    ___("Merhaba!\n");<br>    return 0;<br>}</pre> | *Fill the gap:* `stdio.h`, `printf`<br>Hints: Die erste Lücke ist der Name der Bibliothek mit den Werkzeugen zum Ausgeben. · Die zweite Lücke ist die Funktion, die Text ausgibt.<pre>#include &lt;___><br><br>int main() {<br>    ___("Hallo!\n");<br>    return 0;<br>}</pre> |

### 8. Bir şey eksik → Da fehlt etwas

| Türkçe | Deutsch |
|---|---|
| Bu program derlenmiyor. Hangi satırda bir şey eksik? | Dieses Programm lässt sich nicht kompilieren. In welcher Zeile fehlt etwas? |
| *Spot the bug:* line 4 — 4. satırın sonunda `;` eksik. C'de her komut noktalı virgülle biter.<br>line 1: Bu satır doğru: `stdio.h` eklenmiş.<br>line 3: `main` doğru yazılmış; süslü parantez de açılmış.<br>line 5: `return 0;` doğru, sonunda `;` var.<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Merhaba Dunya!\n")<br>    return 0;<br>}</pre> | *Spot the bug:* line 4 — Am Ende von Zeile 4 fehlt ein `;`. In C endet jede Anweisung mit einem Semikolon.<br>line 1: Diese Zeile stimmt: `stdio.h` ist eingebunden.<br>line 3: `main` ist richtig geschrieben, und die geschweifte Klammer ist geöffnet.<br>line 5: `return 0;` stimmt; es endet mit `;`.<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("Hallo Welt!\n")<br>    return 0;<br>}</pre> |

### 9. Kod nasıl çalışır? → Wie läuft Code?

| Türkçe | Deutsch |
|---|---|
| Bilgisayar C kodunu doğrudan anlamaz. [[compiler\|Derleyici]] denen bir program (örneğin `gcc`) kodunu bilgisayarın anladığı makine koduna çevirir; sonra bu kod çalışır.<br><br>KodLearn bunu senin için yapar: editörde **Çalıştır**'a bastığında kodun derlenir ve çalıştırılır. Bir yazım hatası varsa derleyici hangi satırda olduğunu söyler. | Ein Computer versteht C-Code nicht direkt. Ein Programm namens [[compiler\|Compiler]] (zum Beispiel `gcc`) übersetzt deinen Code in Maschinencode, den der Computer versteht; dann läuft dieser Code.<br><br>KodLearn macht das für dich: Wenn du im Editor auf **Ausführen** drückst, wird dein Code kompiliert und ausgeführt. Bei einem Tippfehler sagt dir der Compiler, in welcher Zeile er steht. |
| *Simpler:* Sen C ile yazarsın, bilgisayar başka bir dil konuşur. **Derleyici** bir çevirmen gibidir: senin kodunu bilgisayarın diline çevirir. | *Simpler:* Du schreibst in C, aber der Computer spricht eine andere Sprache. Ein **Compiler** ist wie ein Übersetzer: Er übersetzt deinen Code in die Sprache des Computers. |
| *In your own words:* **Derleyici** ne iş yapar? Bir arkadaşına anlatır gibi bir iki cümleyle yaz. | *In your own words:* Was macht ein **Compiler**? Schreib ein, zwei Sätze, als würdest du es einem Freund erklären. |

### 10. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - C, hızlı ve donanıma yakın bir programlama dilidir.<br>- Her C programı [[main\|main]] fonksiyonundan başlar.<br>- `printf` ekrana yazar, `\n` yeni satıra geçer.<br>- Derleyici kodu çalıştırılabilir hâle getirir.<br><br>Sıradaki adım: ilk problemi çözerek kendi `printf` satırını yaz. | - C ist eine schnelle Programmiersprache, nah an der Hardware.<br>- Jedes C-Programm beginnt in der Funktion `main`.<br>- `printf` gibt etwas auf dem Bildschirm aus, `\n` beginnt eine neue Zeile.<br>- Ein Compiler macht aus Code etwas, das laufen kann.<br><br>Nächster Schritt: Löse die erste Aufgabe und schreib deine eigene `printf`-Zeile. |

---

## ch1-t2 · C Anahtar Kelimeler ve Tanımlayıcılar

### 1. C'nin ayrılmış kelimeleri → Die reservierten Wörter von C

| Türkçe | Deutsch |
|---|---|
| C bazı kelimeleri kendine ayırmıştır. Bunlara [[keyword\|anahtar kelime]] (keyword) denir. Her birinin sabit bir anlamı vardır; onları başka bir şeyin adı olarak kullanamazsın.<br><br>Bugüne kadar gördüğün `int` ve `return` birer anahtar kelimedir. | C reserviert einige Wörter für sich. Man nennt sie [[keyword\|Schlüsselwörter]] (keywords). Jedes hat eine feste Bedeutung; du kannst es nicht als Namen für etwas anderes verwenden.<br><br>`int` und `return`, die du schon kennst, sind Schlüsselwörter. |

### 2. Sık gördüğün anahtar kelimeler → Häufige Schlüsselwörter

| Türkçe | Deutsch |
|---|---|
| <pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayi = 7;<br>    if (sayi > 5) {<br>        printf("Buyuk\n");<br>    } else {<br>        printf("Kucuk\n");<br>    }<br>    return 0;<br>}</pre> | <pre>#include &lt;stdio.h><br><br>int main() {<br>    int zahl = 7;<br>    if (zahl > 5) {<br>        printf("Gross\n");<br>    } else {<br>        printf("Klein\n");<br>    }<br>    return 0;<br>}</pre> |
| - `int`, `float`, `char`: veri tipleri.<br>- `if`, `else`: karar verme.<br>- `for`, `while`: tekrar (döngü).<br>- `return`: fonksiyondan çıkıp bir değer döndürme.<br><br>Editör anahtar kelimeleri farklı renkte gösterir; bu, onları tanımana yardım eder. | - `int`, `float`, `char`: Datentypen.<br>- `if`, `else`: Entscheidungen treffen.<br>- `for`, `while`: wiederholen (Schleifen).<br>- `return`: eine Funktion verlassen und einen Wert zurückgeben.<br><br>Der Editor zeigt Schlüsselwörter in einer anderen Farbe; so erkennst du sie leichter. |

### 3. Tanımlayıcı nedir? → Was ist ein Bezeichner?

| Türkçe | Deutsch |
|---|---|
| Senin verdiğin isimlere [[identifier\|tanımlayıcı]] (identifier) denir: değişkenlerin, fonksiyonların adları.<br><br>Aşağıdaki programda `yas`, `boy` ve `main` birer tanımlayıcıdır. | Die Namen, die du vergibst, heißen [[identifier\|Bezeichner]] (identifier): die Namen von Variablen und Funktionen.<br><br>Im Programm unten sind `alter`, `groesse` und `main` Bezeichner. |
| <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    float boy = 1.75;<br>    printf("%d %.2f\n", yas, boy);<br>    return 0;<br>}</pre> | <pre>#include &lt;stdio.h><br><br>int main() {<br>    int alter = 20;<br>    float groesse = 1.75;<br>    printf("%d %.2f\n", alter, groesse);<br>    return 0;<br>}</pre> |

### 4. İsim verme kuralları → Regeln für Namen

| Türkçe | Deutsch |
|---|---|
| - Harfle ya da alt çizgiyle (`_`) başlar, rakamla başlamaz.<br>- Harf, rakam ve `_` içerebilir; boşluk içeremez.<br>- Bir anahtar kelime olamaz (`int` adında bir değişken olmaz).<br>- Büyük ve küçük harf farklıdır: `sayi` ile `Sayi` iki ayrı isimdir.<br>- Türkçe karakterleri (ç, ğ, ı, ö, ş, ü) kullanma; `ogrenci` gibi yaz. | - Beginnt mit einem Buchstaben oder einem Unterstrich (`_`), nie mit einer Ziffer.<br>- Darf Buchstaben, Ziffern und `_` enthalten, aber keine Leerzeichen.<br>- Darf kein Schlüsselwort sein (eine Variable namens `int` gibt es nicht).<br>- Groß- und Kleinschreibung zählen: `zahl` und `Zahl` sind zwei verschiedene Namen.<br>- Verwende keine Umlaute oder ß; schreibe zum Beispiel `schueler`. |
| *Quiz:* Hangisi geçerli bir tanımlayıcıdır?<br>✅ `ogrenci_sayisi` — Harfle başlıyor; yalnızca harf ve `_` içeriyor.<br>◻️ `2sayi` — Tanımlayıcılar rakamla başlayamaz.<br>◻️ `int` — `int` bir anahtar kelime; isim olarak kullanılamaz.<br>◻️ `toplam puan` — İsimde boşluk olamaz; `toplam_puan` yazabilirsin. | *Quiz:* Welcher ist ein gültiger Bezeichner?<br>✅ `anzahl_schueler` — Er beginnt mit einem Buchstaben und enthält nur Buchstaben und `_`.<br>◻️ `2zahl` — Bezeichner dürfen nicht mit einer Ziffer beginnen.<br>◻️ `int` — `int` ist ein Schlüsselwort und kann nicht als Name verwendet werden.<br>◻️ `gesamt punkte` — Ein Name darf kein Leerzeichen enthalten; du könntest `gesamt_punkte` schreiben. |

### 5. Büyük harf, küçük harf → Groß und klein

| Türkçe | Deutsch |
|---|---|
| C, harflerin büyük ya da küçük olmasını önemser. Çalıştırmadan önce tahmin et: | C unterscheidet Groß- und Kleinbuchstaben. Rate, bevor du es ausführst: |
| *Predict:* `1 2`<br>Options: 1 1 · 1 2 · 2 2<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayi = 1;<br>    int Sayi = 2;<br>    printf("%d %d\n", sayi, Sayi);<br>    return 0;<br>}</pre> | *Predict:* `1 2`<br>Options: 1 1 · 1 2 · 2 2<pre>#include &lt;stdio.h><br><br>int main() {<br>    int zahl = 1;<br>    int Zahl = 2;<br>    printf("%d %d\n", zahl, Zahl);<br>    return 0;<br>}</pre> |

### 6. Bir isim yanlış → Ein Name ist falsch

| Türkçe | Deutsch |
|---|---|
| Bu program derlenmiyor. Sorun hangi satırda? | Dieses Programm lässt sich nicht kompilieren. In welcher Zeile liegt das Problem? |
| *Spot the bug:* line 5 — `float` bir anahtar kelime; değişken adı olarak kullanılamaz. Örneğin `int adet = 3;` yazabilirsin.<br>line 4: `yas` geçerli bir isim: harfle başlıyor.<br>line 6: Bu `printf` satırı doğru.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    int float = 3;<br>    printf("%d\n", yas);<br>    return 0;<br>}</pre> | *Spot the bug:* line 5 — `float` ist ein Schlüsselwort und kann kein Variablenname sein. Du könntest zum Beispiel `int anzahl = 3;` schreiben.<br>line 4: `alter` ist ein gültiger Name: Er beginnt mit einem Buchstaben.<br>line 6: Diese `printf`-Zeile ist richtig.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int alter = 20;<br>    int float = 3;<br>    printf("%d\n", alter);<br>    return 0;<br>}</pre> |

### 7. İyi isimler seç → Gute Namen wählen

| Türkçe | Deutsch |
|---|---|
| Kurallara uyan her isim çalışır, ama iyi bir isim kodu okumayı kolaylaştırır.<br><br>- `x` yerine `ogrenci_sayisi` ne tuttuğunu söyler.<br>- Çok kısa ya da çok uzun isimlerden kaçın.<br>- Bir yazım biçimi seç ve ona sadık kal: `toplam_puan` ya da `toplamPuan`. | Jeder Name, der die Regeln einhält, funktioniert, aber ein guter Name macht Code leichter lesbar.<br><br>- `anzahl_schueler` sagt, was darin steckt; `x` nicht.<br>- Vermeide sehr kurze und sehr lange Namen.<br>- Wähle eine Schreibweise und bleib dabei: `gesamt_punkte` oder `gesamtPunkte`. |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Anahtar kelimeler C'ye aittir: `int`, `if`, `return`…<br>- Tanımlayıcılar senin verdiğin isimlerdir.<br>- İsimler harf ya da `_` ile başlar, boşluk içermez, anahtar kelime olamaz.<br>- `sayi` ile `Sayi` farklıdır. | - Schlüsselwörter gehören zu C: `int`, `if`, `return`…<br>- Bezeichner sind die Namen, die du vergibst.<br>- Namen beginnen mit einem Buchstaben oder `_`, enthalten keine Leerzeichen und sind keine Schlüsselwörter.<br>- `zahl` und `Zahl` sind verschieden. |

---

## ch1-t3 · Değişkenler ve Sabitler

### 1. Değişken nedir? → Was ist eine Variable?

| Türkçe | Deutsch |
|---|---|
| Bir [[variable\|değişken]], bellekte bir değer tutan, adı olan bir kutudur. Bir değişkeni kullanmadan önce tanımlarsın: önce tipini, sonra adını, istersen bir ilk değer yazarsın.<br><br>`int yas = 20;` → tipi `int`, adı `yas`, değeri `20`. | Eine [[variable\|Variable]] ist ein Kasten mit Namen im Speicher, der einen Wert enthält. Bevor du eine Variable benutzt, deklarierst du sie: zuerst den Typ, dann den Namen und, wenn du willst, einen Anfangswert.<br><br>`int alter = 20;` → Typ `int`, Name `alter`, Wert `20`. |
| *Simpler:* Değişken, üstünde isim yazan bir kutu gibidir. Kutunun içine bir sayı koyarsın; sonra o sayıyı ismiyle çağırırsın. | *Simpler:* Eine Variable ist wie ein Kasten mit einem Namen darauf. Du legst eine Zahl hinein und rufst sie später über ihren Namen ab. |
| Bellekte nasıl göründüğüne bak. Her değişkenin bir adı, bir tipi, bir değeri ve bir [[address\|adresi]] vardır. Adres, kutunun [[memory\|bellekteki]] yeridir. | Sieh dir an, wie das im Speicher aussieht. Jede Variable hat einen Namen, einen Typ, einen Wert und eine [[address\|Adresse]]. Die Adresse ist der Ort des Kastens im [[memory\|Speicher]]. |
| *Step through:* 1) Bellekte `yas` adında 4 baytlık bir kutu açıldı ve içine 20 kondu. Kutunun adresi `0x10`.<br>2) Aynı kutuya 21 yazıldı. Kutu ve adres aynı kaldı; sadece içindeki değer değişti.<br>3) `printf` kutudaki değeri okudu ve yazdı.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    yas = 21;<br>    printf("%d\n", yas);<br>    return 0;<br>}</pre> | *Step through:* 1) Im Speicher wurde ein 4 Byte großer Kasten namens `alter` angelegt und 20 hineingelegt. Seine Adresse ist `0x10`.<br>2) In denselben Kasten wurde 21 geschrieben. Kasten und Adresse blieben gleich; nur der Wert darin hat sich geändert.<br>3) `printf` hat den Wert aus dem Kasten gelesen und ausgegeben.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int alter = 20;<br>    alter = 21;<br>    printf("%d\n", alter);<br>    return 0;<br>}</pre> |
| *In your own words:* Değişken nedir? Kendi cümlenle, bir arkadaşına anlatır gibi yaz. | *In your own words:* Was ist eine Variable? Schreib es in deinen eigenen Worten, als würdest du es einem Freund erklären. |

### 2. İlk değişkenin → Deine erste Variable

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    printf("Yasim: %d\n", yas);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int alter = 20;<br>    printf("Mein Alter: %d\n", alter);<br>    return 0;<br>}</pre> |
| `%d`, `printf`'e "buraya bir tam sayı gelecek" der; virgülden sonraki `yas` o sayıyı verir. Değeri değiştirip tekrar çalıştır. | `%d` sagt `printf`: „Hier kommt eine ganze Zahl hin“; das `alter` nach dem Komma liefert diese Zahl. Ändere den Wert und führe es noch einmal aus. |

### 3. Değeri değiştirmek → Den Wert ändern

| Türkçe | Deutsch |
|---|---|
| Bir değişkene `=` ile yeni bir değer verebilirsin; eski değer silinir. Tahmin et: | Mit `=` gibst du einer Variable einen neuen Wert; der alte ist dann weg. Rate: |
| *Predict:* `25`<br>Options: 10 · 25 · 35<pre>#include &lt;stdio.h><br><br>int main() {<br>    int puan = 10;<br>    puan = 25;<br>    printf("%d\n", puan);<br>    return 0;<br>}</pre> | *Predict:* `25`<br>Options: 10 · 25 · 35<pre>#include &lt;stdio.h><br><br>int main() {<br>    int punkte = 10;<br>    punkte = 25;<br>    printf("%d\n", punkte);<br>    return 0;<br>}</pre> |

### 4. Kendisiyle güncellemek → Mit sich selbst aktualisieren

| Türkçe | Deutsch |
|---|---|
| `sayac = sayac + 2;` önce sağ tarafı hesaplar, sonra sonucu `sayac`'a yazar. Bu kez tahminini kendin yaz: | `zaehler = zaehler + 2;` rechnet zuerst die rechte Seite aus und schreibt das Ergebnis dann in `zaehler`. Diesmal tippst du deine Vermutung selbst ein: |
| *Predict:* `10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayac = 3;<br>    sayac = sayac + 2;<br>    sayac = sayac * 2;<br>    printf("%d\n", sayac);<br>    return 0;<br>}</pre> | *Predict:* `10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int zaehler = 3;<br>    zaehler = zaehler + 2;<br>    zaehler = zaehler * 2;<br>    printf("%d\n", zaehler);<br>    return 0;<br>}</pre> |
| Şimdi adım adım izle: her satırda değişkenler nasıl değişiyor? | Verfolge es jetzt Schritt für Schritt: Wie ändern sich die Variablen in jeder Zeile? |
| *Step through:* 1) `sayac` 3 değeriyle oluşturuldu.<br>2) Önce sağ taraf hesaplandı: 3 + 2 = 5. Sonuç `sayac`'a yazıldı.<br>3) 5 * 2 = 10. Eski değer silindi.<br>4) `printf`, `sayac`'ın şu anki değerini yazdı.<br>5) `return 0;` ile program bitti.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayac = 3;<br>    sayac = sayac + 2;<br>    sayac = sayac * 2;<br>    printf("%d\n", sayac);<br>    return 0;<br>}</pre> | *Step through:* 1) `zaehler` wurde mit dem Wert 3 angelegt.<br>2) Zuerst wurde die rechte Seite ausgerechnet: 3 + 2 = 5. Das Ergebnis wurde in `zaehler` geschrieben.<br>3) 5 * 2 = 10. Der alte Wert ist weg.<br>4) `printf` hat den aktuellen Wert von `zaehler` ausgegeben.<br>5) Mit `return 0;` endete das Programm.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int zaehler = 3;<br>    zaehler = zaehler + 2;<br>    zaehler = zaehler * 2;<br>    printf("%d\n", zaehler);<br>    return 0;<br>}</pre> |

### 5. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `elma` değişkeninin değerini 8 yap; program `Elma: 8` yazsın.<br>Expected: `Elma: 8`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int elma = 3;<br>    printf("Elma: %d\n", elma);<br>    return 0;<br>}</pre> | *Challenge:* Setze `kekse` auf 8, damit das Programm `Kekse: 8` ausgibt.<br>Expected: `Kekse: 8`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int kekse = 3;<br>    printf("Kekse: %d\n", kekse);<br>    return 0;<br>}</pre> |

### 6. Sabitler → Konstanten

| Türkçe | Deutsch |
|---|---|
| Bazı değerler hiç değişmez: haftadaki gün sayısı, pi sayısı. Bunlar için [[constant\|sabit]] kullanırsın:<br><br>- `const int HAFTA = 7;` değiştirilemeyen bir değişken.<br>- `#define PI 3.14` derlemeden önce her `PI`'yi `3.14` ile değiştirir.<br><br>Sabit isimleri genelde BÜYÜK harfle yazılır; böylece kodda hemen fark edilir. | Manche Werte ändern sich nie: die Anzahl der Tage einer Woche, die Zahl Pi. Dafür verwendest du eine [[constant\|Konstante]]:<br><br>- `const int WOCHENTAGE = 7;` eine Variable, die nicht geändert werden kann.<br>- `#define PI 3.14` ersetzt vor dem Kompilieren jedes `PI` durch `3.14`.<br><br>Namen von Konstanten schreibt man meist in GROSSBUCHSTABEN; so fallen sie im Code sofort auf. |
| *Runnable:* <pre>#include &lt;stdio.h><br>#define PI 3.14<br><br>int main() {<br>    const int HAFTA = 7;<br>    printf("Bir haftada %d gun var.\n", HAFTA);<br>    printf("Pi yaklasik %.2f\n", PI);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br>#define PI 3.14<br><br>int main() {<br>    const int WOCHENTAGE = 7;<br>    printf("Eine Woche hat %d Tage.\n", WOCHENTAGE);<br>    printf("Pi ist etwa %.2f\n", PI);<br>    return 0;<br>}</pre> |

### 7. Bir sabit değişmez → Eine Konstante ändert sich nicht

| Türkçe | Deutsch |
|---|---|
| Bu program derlenmiyor. Hangi satır bir kuralı bozuyor? | Dieses Programm lässt sich nicht kompilieren. Welche Zeile verletzt eine Regel? |
| *Spot the bug:* line 6 — `max` bir `const`: değeri tanımlandıktan sonra değiştirilemez. Değişmesi gerekiyorsa `const` yazma.<br>line 4: `const` tanımı doğru; ilk değer burada verilir.<br>line 5: `sayi` sıradan bir değişken, sorun yok.<pre>#include &lt;stdio.h><br><br>int main() {<br>    const int max = 100;<br>    int sayi = 50;<br>    max = 200;<br>    printf("%d %d\n", max, sayi);<br>    return 0;<br>}</pre> | *Spot the bug:* line 6 — `max` ist eine `const`: Ihr Wert kann nach der Deklaration nicht mehr geändert werden. Wenn er sich ändern soll, lass `const` weg.<br>line 4: Die `const`-Deklaration ist richtig; der Anfangswert wird hier vergeben.<br>line 5: `zahl` ist eine normale Variable; hier gibt es kein Problem.<pre>#include &lt;stdio.h><br><br>int main() {<br>    const int max = 100;<br>    int zahl = 50;<br>    max = 200;<br>    printf("%d %d\n", max, zahl);<br>    return 0;<br>}</pre> |

### 8. İlk değer vermezsen? → Und ohne Anfangswert?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* İlk değer vermeden tanımlanan bir yerel değişkenin (`int x;`) değeri nedir?<br>✅ Belirsizdir: içinde rastgele bir sayı olabilir. — C yerel değişkenleri kendiliğinden sıfırlamaz. Kullanmadan önce mutlaka bir değer ver.<br>◻️ Her zaman 0 olur. — Bazen 0 görünebilir, ama buna güvenemezsin.<br>◻️ Program derlenmez. — Genellikle derlenir; sorun çalışırken yanlış sonuç olarak çıkar. | *Quiz:* Welchen Wert hat eine lokale Variable, die ohne Anfangswert deklariert wurde (`int x;`)?<br>✅ Unbestimmt: Es kann eine beliebige Zahl darin stehen. — C setzt lokale Variablen nicht von selbst auf null. Gib immer einen Wert, bevor du sie benutzt.<br>◻️ Er ist immer 0. — Manchmal siehst du vielleicht 0, aber darauf kannst du dich nicht verlassen.<br>◻️ Das Programm lässt sich nicht kompilieren. — Meist lässt es sich kompilieren; das Problem zeigt sich erst beim Ausführen als falsches Ergebnis. |

### 9. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Değişken: tipi, adı ve değeri olan bir kutu (`int yas = 20;`).<br>- `=` yeni değer verir; `sayac = sayac + 1` kendini günceller.<br>- Sabitler değişmez: `const` ya da `#define`.<br>- Bir değişkeni kullanmadan önce mutlaka ilk değer ver. | - Variable: ein Kasten mit Typ, Name und Wert (`int alter = 20;`).<br>- `=` gibt einen neuen Wert; `zaehler = zaehler + 1` aktualisiert sich selbst.<br>- Konstanten ändern sich nicht: `const` oder `#define`.<br>- Gib einer Variable immer einen Anfangswert, bevor du sie benutzt. |

---

## ch1-t4 · C Veri Tipleri

### 1. Neden tipler var? → Warum gibt es Typen?

| Türkçe | Deutsch |
|---|---|
| Her değişkenin bir [[data-type\|tipi]] vardır. Tip, değişkenin ne tür bir değer tuttuğunu ve bellekte ne kadar yer kapladığını söyler: tam sayı mı, ondalıklı sayı mı, tek bir karakter mi? | Jede Variable hat einen [[data-type\|Typ]]. Der Typ sagt, welche Art von Wert die Variable enthält und wie viel Platz sie im Speicher braucht: eine ganze Zahl, eine Kommazahl oder ein einzelnes Zeichen? |

### 2. Temel tipler → Die Grundtypen

| Türkçe | Deutsch |
|---|---|
| - `int`: tam sayı (`42`, `-7`). `printf`'te `%d`.<br>- `float`: ondalıklı sayı (`1.75`). `printf`'te `%f`.<br>- `double`: daha hassas ondalıklı sayı. `printf`'te `%f`, `scanf`'te `%lf`.<br>- `char`: tek bir karakter, tek tırnakla (`'K'`). `printf`'te `%c`. | - `int`: eine ganze Zahl (`42`, `-7`). In `printf` `%d`.<br>- `float`: eine Kommazahl (`1.75`). In `printf` `%f`.<br>- `double`: eine genauere Kommazahl. In `printf` `%f`, in `scanf` `%lf`.<br>- `char`: ein einzelnes Zeichen in einfachen Anführungszeichen (`'K'`). In `printf` `%c`.<br><br>Achtung: In C schreibt man Kommazahlen mit Punkt: `1.75`. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    float boy = 1.75;<br>    char harf = 'K';<br>    printf("Yas: %d\n", yas);<br>    printf("Boy: %.2f\n", boy);<br>    printf("Harf: %c\n", harf);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int alter = 20;<br>    float groesse = 1.75;<br>    char buchstabe = 'K';<br>    printf("Alter: %d\n", alter);<br>    printf("Groesse: %.2f\n", groesse);<br>    printf("Buchstabe: %c\n", buchstabe);<br>    return 0;<br>}</pre> |

### 3. Tam sayı bölmesi → Ganzzahldivision

| Türkçe | Deutsch |
|---|---|
| İki `int`'i böldüğünde sonuç da `int` olur: küsurat atılır. Tahmin et: | Wenn du zwei `int`s teilst, ist das Ergebnis auch ein `int`: Der Rest hinter dem Komma fällt weg. Rate: |
| *Predict:* `3`<br>Options: 3 · 3.5 · 4<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 7 / 2);<br>    return 0;<br>}</pre> | *Predict:* `3`<br>Options: 3 · 3.5 · 4<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 7 / 2);<br>    return 0;<br>}</pre> |

### 4. Ondalıklı bölme → Division mit Kommazahlen

| Türkçe | Deutsch |
|---|---|
| Sayılardan biri ondalıklıysa (`7.0`) bölme de ondalıklı yapılır. `%.1f` virgülden sonra bir basamak gösterir. Tahminini yaz: | Ist eine der Zahlen eine Kommazahl (`7.0`), wird auch mit Kommastellen geteilt. `%.1f` zeigt eine Stelle nach dem Punkt. Tippe deine Vermutung: |
| *Predict:* `3.5`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%.1f\n", 7.0 / 2);<br>    return 0;<br>}</pre> | *Predict:* `3.5`<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%.1f\n", 7.0 / 2);<br>    return 0;<br>}</pre> |

### 5. Kaç bayt? → Wie viele Bytes?

| Türkçe | Deutsch |
|---|---|
| `sizeof` bir tipin bellekte kaç [[byte\|bayt]] kapladığını söyler. Sonuçlar bilgisayara göre değişebilir; çoğu bilgisayarda `int` 4 bayttır. | `sizeof` sagt dir, wie viele [[byte\|Bytes]] ein Typ im Speicher belegt. Die Ergebnisse können sich je nach Computer unterscheiden; auf den meisten ist ein `int` 4 Bytes groß. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("char:   %zu bayt\n", sizeof(char));<br>    printf("int:    %zu bayt\n", sizeof(int));<br>    printf("float:  %zu bayt\n", sizeof(float));<br>    printf("double: %zu bayt\n", sizeof(double));<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("char:   %zu Bytes\n", sizeof(char));<br>    printf("int:    %zu Bytes\n", sizeof(int));<br>    printf("float:  %zu Bytes\n", sizeof(float));<br>    printf("double: %zu Bytes\n", sizeof(double));<br>    return 0;<br>}</pre> |
| Şimdi bu kutuları bellekte yan yana gör. Her kutunun boyu tipine göre değişir. | Sieh dir diese Kästen jetzt nebeneinander im Speicher an. Wie groß ein Kasten ist, hängt von seinem Typ ab. |
| *Step through:* 1) `harf` 1 bayt kaplar: adresi `0x10`.<br>2) `yas` 4 bayt kaplar. `0x11`'den değil `0x14`'ten başladı: bilgisayar `int`'leri 4'ün katı olan adreslere koymayı sever.<br>3) `boy` 8 bayt kaplar ve `0x18`'den başlar.<br>4) `sizeof` her kutunun boyunu verdi: 1, 4 ve 8 bayt.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char harf = 'K';<br>    int yas = 20;<br>    double boy = 1.75;<br>    printf("%zu %zu %zu\n", sizeof harf, sizeof yas, sizeof boy);<br>    return 0;<br>}</pre> | *Step through:* 1) `buchstabe` belegt 1 Byte; seine Adresse ist `0x10`.<br>2) `alter` belegt 4 Bytes. Es beginnt bei `0x14`, nicht bei `0x11`: Der Computer legt `int`s gern an Adressen, die ein Vielfaches von 4 sind.<br>3) `groesse` belegt 8 Bytes und beginnt bei `0x18`.<br>4) `sizeof` hat die Größe jedes Kastens geliefert: 1, 4 und 8 Bytes.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char buchstabe = 'K';<br>    int alter = 20;<br>    double groesse = 1.75;<br>    printf("%zu %zu %zu\n", sizeof buchstabe, sizeof alter, sizeof groesse);<br>    return 0;<br>}</pre> |

### 6. Doğru format tutucu → Der richtige Formatplatzhalter

| Türkçe | Deutsch |
|---|---|
| Her tipin kendi format tutucusu vardır. Boşlukları doldur: | Jeder Typ hat seinen eigenen Formatplatzhalter. Fülle die Lücken: |
| *Fill the gap:* `d / i`, `f`<br>Hints: Tam sayılar için `printf`'te kullandığın harfi hatırla. · Ondalıklı sayılar için kullanılan harf `float` kelimesinin ilk harfi.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int adet = 3;<br>    float fiyat = 2.5;<br>    printf("%___ adet\n", adet);<br>    printf("%.2___ TL\n", fiyat);<br>    return 0;<br>}</pre> | *Fill the gap:* `d / i`, `f`<br>Hints: Denk an den Buchstaben, den du in `printf` für ganze Zahlen benutzt. · Der Buchstabe für Kommazahlen ist der erste Buchstabe des Wortes `float`.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int anzahl = 3;<br>    float preis = 2.5;<br>    printf("%___ Stueck\n", anzahl);<br>    printf("%.2___ Euro\n", preis);<br>    return 0;<br>}</pre> |

### 7. Tek tırnak, çift tırnak → Einfache und doppelte Anführungszeichen

| Türkçe | Deutsch |
|---|---|
| *Quiz:* Hangisi bir `char` değeridir?<br>✅ `'A'` — Tek tırnak, tek bir karakter demektir.<br>◻️ `"A"` — Çift tırnak bir metindir (string), tek karakter değil.<br>◻️ `A` — Tırnaksız `A`, bir değişkenin adı gibi okunur. | *Quiz:* Welches ist ein `char`-Wert?<br>✅ `'A'` — Einfache Anführungszeichen bedeuten ein einzelnes Zeichen.<br>◻️ `"A"` — Doppelte Anführungszeichen bilden einen Text (String), kein einzelnes Zeichen.<br>◻️ `A` — Ohne Anführungszeichen wird `A` wie der Name einer Variable gelesen. |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `int` tam sayı, `float`/`double` ondalıklı sayı, `char` tek karakter tutar.<br>- Format tutucular: `%d`, `%f`, `%c`.<br>- İki tam sayının bölmesi küsuratı atar: `7 / 2` → `3`.<br>- `sizeof` bir tipin kaç bayt olduğunu söyler. | - `int` enthält eine ganze Zahl, `float`/`double` eine Kommazahl, `char` ein einzelnes Zeichen.<br>- Formatplatzhalter: `%d`, `%f`, `%c`.<br>- Beim Teilen zweier ganzer Zahlen fallen die Kommastellen weg: `7 / 2` → `3`.<br>- `sizeof` sagt, wie viele Bytes ein Typ belegt. |

---

## ch1-t5 · C Giriş / Çıkış

### 1. printf ile yazdırmak → Ausgeben mit printf

| Türkçe | Deutsch |
|---|---|
| `printf` ekrana yazar. Metnin içine [[format-specifier\|format tutucular]] koyarsın; virgülden sonra gelen değerler sırayla onların yerine geçer. | `printf` gibt auf dem Bildschirm aus. In den Text setzt du [[format-specifier\|Formatplatzhalter]]; die Werte nach dem Komma treten der Reihe nach an ihre Stelle. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 4;<br>    int b = 6;<br>    printf("%d ile %d toplami %d\n", a, b, a + b);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 4;<br>    int b = 6;<br>    printf("%d plus %d ist %d\n", a, b, a + b);<br>    return 0;<br>}</pre> |

### 2. Biçimle oyna → Spiel mit dem Format

| Türkçe | Deutsch |
|---|---|
| Format tutucuya bir sayı ekleyerek çıktının genişliğini ve kaç basamak gösterileceğini seçebilirsin:<br><br>- `%5d`: en az 5 karakter, sağa yaslı<br>- `%-5d`: en az 5 karakter, sola yaslı<br>- `%.2f`: noktadan sonra 2 basamak<br><br>Bir biçim seç, değeri değiştir ve çıktının nasıl değiştiğine bak. | Mit einer Zahl im Formatplatzhalter bestimmst du, wie breit die Ausgabe ist und wie viele Stellen sie zeigt:<br><br>- `%5d`: mindestens 5 Zeichen, rechtsbündig<br>- `%-5d`: mindestens 5 Zeichen, linksbündig<br>- `%.2f`: 2 Stellen nach dem Punkt<br><br>Wähle ein Format, ändere den Wert und sieh, wie sich die Ausgabe ändert. |
| *printf bench:* `%d` `%5d` `%-5d` `%05d` `%f` `%.2f` `%8.3f` `%c` `%s` `%10s` `%-10s` | *printf bench:* `%d` `%5d` `%-5d` `%05d` `%f` `%.2f` `%8.3f` `%c` `%s` `%10s` `%-10s` |
| *Simpler:* Sayıdan önce yazdığın genişlik, çıktıya ayrılan yer gibidir. Sayı kısa kalırsa boş yerler boşlukla dolar. | *Simpler:* Die Breite vor der Zahl ist wie der Platz, der für die Ausgabe reserviert wird. Ist die Zahl kürzer, werden die freien Stellen mit Leerzeichen gefüllt. |

### 3. Özel karakterler → Sonderzeichen

| Türkçe | Deutsch |
|---|---|
| Bazı karakterler ters bölüyle yazılır:<br><br>- `\n` yeni satır<br>- `\t` sekme (tab)<br>- `\\` ters bölü<br>- `%%` yüzde işareti (çünkü tek `%` bir format tutucuyu başlatır)<br><br>Tahmin et: | Manche Zeichen schreibt man mit einem Backslash:<br><br>- `\n` neue Zeile<br>- `\t` Tabulator<br>- `\\` Backslash<br>- `%%` Prozentzeichen (weil ein einzelnes `%` einen Formatplatzhalter beginnt)<br><br>Rate: |
| *Predict:* `100%`<br>Options: 100%% · 100% · 100<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("100%%\n");<br>    return 0;<br>}</pre> | *Predict:* `100%`<br>Options: 100%% · 100% · 100<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("100%%\n");<br>    return 0;<br>}</pre> |

### 4. scanf ile okumak → Einlesen mit scanf

| Türkçe | Deutsch |
|---|---|
| `scanf` klavyeden okur. `&` işareti, okunan değerin hangi değişkene yazılacağını söyler (değişkenin [[address\|adresi]]).<br><br>**Çalıştır**'a bas: program senden bir sayı isteyecek. Terminaldeki kutuya yaz ve Enter'a bas. | `scanf` liest von der Tastatur. Das `&`-Zeichen sagt, in welche Variable der Wert geschrieben wird (die [[address\|Adresse]] der Variable).<br><br>Drücke **Ausführen**: Das Programm fragt dich nach einer Zahl. Tippe sie in das Feld im Terminal und drücke Enter. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 0;<br>    printf("Yasini gir: ");<br>    scanf("%d", &yas);<br>    printf("Gelecek yil %d olacaksin.\n", yas + 1);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int alter = 0;<br>    printf("Wie alt bist du? ");<br>    scanf("%d", &alter);<br>    printf("In einem Jahr bist du %d.\n", alter + 1);<br>    return 0;<br>}</pre> |

### 5. & unutulmasın → Vergiss das & nicht

| Türkçe | Deutsch |
|---|---|
| Bu program bir sayı okuyup iki katını yazmalı, ama bir satırda önemli bir şey eksik. | Dieses Programm soll eine Zahl einlesen und ihr Doppeltes ausgeben, aber in einer Zeile fehlt etwas Wichtiges. |
| *Spot the bug:* line 6 — `scanf` değerin yazılacağı adresi ister: `&sayi` yazılmalı. `&` olmadan program çökebilir.<br>line 5: Kullanıcıya ne yazacağını söyleyen satır; doğru.<br>line 7: İki katını yazdıran satır doğru.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayi = 0;<br>    printf("Bir sayi gir: ");<br>    scanf("%d", sayi);<br>    printf("%d\n", sayi * 2);<br>    return 0;<br>}</pre> | *Spot the bug:* line 6 — `scanf` braucht die Adresse, an die der Wert geschrieben wird: Es muss `&zahl` heißen. Ohne `&` kann das Programm abstürzen.<br>line 5: Diese Zeile sagt dem Benutzer, was er eingeben soll; sie ist richtig.<br>line 7: Die Zeile, die das Doppelte ausgibt, ist richtig.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int zahl = 0;<br>    printf("Gib eine Zahl ein: ");<br>    scanf("%d", zahl);<br>    printf("%d\n", zahl * 2);<br>    return 0;<br>}</pre> |

### 6. Ondalıklı bir sayı oku → Eine Kommazahl einlesen

| Türkçe | Deutsch |
|---|---|
| *Fill the gap:* `f`, `&`<br>Hints: `float` okurken kullanılan harf, yazdırırken kullandığınla aynı. · İkinci boşluk, değişkenin adresini veren işaret.<pre>#include &lt;stdio.h><br><br>int main() {<br>    float boy = 0;<br>    printf("Boyunu gir: ");<br>    scanf("%___", ___boy);<br>    printf("Boyun %.2f\n", boy);<br>    return 0;<br>}</pre> | *Fill the gap:* `f`, `&`<br>Hints: Der Buchstabe zum Einlesen eines `float` ist derselbe wie beim Ausgeben. · Die zweite Lücke ist das Zeichen, das die Adresse einer Variable liefert.<pre>#include &lt;stdio.h><br><br>int main() {<br>    float groesse = 0;<br>    printf("Wie gross bist du (in m)? ");<br>    scanf("%___", ___groesse);<br>    printf("Du bist %.2f m gross\n", groesse);<br>    return 0;<br>}</pre> |

### 7. Doğru tutucu → Der richtige Platzhalter

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `double` tipinde bir değişkeni `scanf` ile okurken hangi format tutucuyu kullanırsın?<br>✅ `%lf` — `scanf` `double` için `%lf` ister (`printf`'te `%f` yeterli).<br>◻️ `%d` — `%d` tam sayılar içindir.<br>◻️ `%c` — `%c` tek bir karakter okur. | *Quiz:* Welchen Formatplatzhalter verwendest du, um eine `double`-Variable mit `scanf` einzulesen?<br>✅ `%lf` — `scanf` braucht für `double` `%lf` (in `printf` reicht `%f`).<br>◻️ `%d` — `%d` ist für ganze Zahlen.<br>◻️ `%c` — `%c` liest ein einzelnes Zeichen. |

### 8. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* Programı `4 + 6 = 10` yazacak şekilde değiştir. Sonucu elle yazma; `a + b` kullan.<br>Expected: `4 + 6 = 10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 4;<br>    int b = 6;<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> | *Challenge:* Ändere das Programm so, dass es `4 + 6 = 10` ausgibt. Schreib das Ergebnis nicht selbst hin; verwende `a + b`.<br>Expected: `4 + 6 = 10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 4;<br>    int b = 6;<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> |

### 9. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `printf` yazar, `scanf` okur.<br>- Format tutucular değerlerin yerini gösterir: `%d`, `%f`, `%c`, `%lf` (`scanf` ile `double`).<br>- `scanf`'te değişkenin önüne `&` koy.<br>- `\n` yeni satır, `%%` yüzde işareti. | - `printf` gibt aus, `scanf` liest ein.<br>- Formatplatzhalter zeigen, wo die Werte hinkommen: `%d`, `%f`, `%c`, `%lf` (`double` mit `scanf`).<br>- Setze in `scanf` ein `&` vor die Variable.<br>- `\n` ist eine neue Zeile, `%%` ein Prozentzeichen. |

---

## ch1-t6 · C Operatörleri

### 1. Aritmetik operatörler → Arithmetische Operatoren

| Türkçe | Deutsch |
|---|---|
| - `+` toplama, `-` çıkarma, `*` çarpma, `/` bölme<br>- `%` [[modulo\|kalan (mod)]]: bölmeden kalan sayı | - `+` Addition, `-` Subtraktion, `*` Multiplikation, `/` Division<br>- `%` [[modulo\|Rest (Modulo)]]: was beim Teilen übrig bleibt |
| *Simpler:* Operatörler hesap makinesinin tuşları gibidir: `+` toplar, `-` çıkarır, `*` çarpar, `/` böler. `%` ise bölmeden ne kaldığını söyler: 7 elmayı 2 kişiye paylaştırınca 1 elma kalır. | *Simpler:* Operatoren sind wie die Tasten eines Taschenrechners: `+` addiert, `-` subtrahiert, `*` multipliziert, `/` teilt. `%` sagt, was beim Teilen übrig bleibt: Verteilst du 7 Äpfel an 2 Personen, bleibt 1 Apfel übrig. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 17;<br>    int b = 5;<br>    printf("%d + %d = %d\n", a, b, a + b);<br>    printf("%d - %d = %d\n", a, b, a - b);<br>    printf("%d * %d = %d\n", a, b, a * b);<br>    printf("%d / %d = %d\n", a, b, a / b);<br>    printf("%d %% %d = %d\n", a, b, a % b);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 17;<br>    int b = 5;<br>    printf("%d + %d = %d\n", a, b, a + b);<br>    printf("%d - %d = %d\n", a, b, a - b);<br>    printf("%d * %d = %d\n", a, b, a * b);<br>    printf("%d / %d = %d\n", a, b, a / b);<br>    printf("%d %% %d = %d\n", a, b, a % b);<br>    return 0;<br>}</pre> |

### 2. Kalan operatörü → Der Rest-Operator

| Türkçe | Deutsch |
|---|---|
| `%` bölmeden kalanı verir. Bir sayının çift olup olmadığını anlamanın en kolay yolu budur: `sayi % 2` 0 ise sayı çifttir. Tahmin et: | `%` liefert den Rest einer Division. So erkennst du am einfachsten, ob eine Zahl gerade ist: Ist `zahl % 2` gleich 0, ist die Zahl gerade. Rate: |
| *Predict:* `2`<br>Options: 2 · 3 · 3.4<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 17 % 5);<br>    return 0;<br>}</pre> | *Predict:* `2`<br>Options: 2 · 3 · 3.4<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 17 % 5);<br>    return 0;<br>}</pre> |

### 3. İşlem önceliği → Rangfolge der Operatoren

| Türkçe | Deutsch |
|---|---|
| C'de de matematikteki gibi bir [[precedence\|işlem önceliği]] vardır: `*`, `/` ve `%`, `+` ve `-`'den önce yapılır. Önce yapılmasını istediğin işlemi paranteze al. Tahmin et: | Wie in der Mathematik gibt es in C eine [[precedence\|Rangfolge]]: `*`, `/` und `%` kommen vor `+` und `-`. Was zuerst gerechnet werden soll, setzt du in Klammern. Rate: |
| *Predict:* `14`<br>Options: 20 · 14 · 24<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 2 + 3 * 4);<br>    return 0;<br>}</pre> | *Predict:* `14`<br>Options: 20 · 14 · 24<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 2 + 3 * 4);<br>    return 0;<br>}</pre> |
| Şimdi C'nin bir ifadeyi hangi sırayla hesapladığını adım adım izle. Kendi ifadeni de yazabilirsin. | Verfolge jetzt Schritt für Schritt, in welcher Reihenfolge C einen Ausdruck ausrechnet. Du kannst auch einen eigenen Ausdruck eingeben. |
| *Operator precedence:* `2 + 3 * 4` · `(2 + 3) * 4` · `10 - 4 - 3` · `7 / 2 * 2` · `10 % 3 + 1` · `1 + 2 < 4` | *Operator precedence:* `2 + 3 * 4` · `(2 + 3) * 4` · `10 - 4 - 3` · `7 / 2 * 2` · `10 % 3 + 1` · `1 + 2 < 4` |

### 4. Karşılaştırma → Vergleich

| Türkçe | Deutsch |
|---|---|
| `==` eşit mi, `!=` eşit değil mi, `<`, `>`, `<=`, `>=`. Sonuç doğruysa `1`, yanlışsa `0` olur. Tahmin et: | `==` gleich, `!=` ungleich, `<`, `>`, `<=`, `>=`. Ist das Ergebnis wahr, ergibt es `1`, sonst `0`. Rate: |
| *Predict:* `1`<br>Options: 1 · 0 · true<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 5 > 3);<br>    return 0;<br>}</pre> | *Predict:* `1`<br>Options: 1 · 0 · true<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("%d\n", 5 > 3);<br>    return 0;<br>}</pre> |

### 5. = ile == → = und ==

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `x = 5` ile `x == 5` arasındaki fark nedir?<br>✅ `=` atama yapar, `==` karşılaştırır. — `x = 5` x'e 5 yazar; `x == 5` x 5 mi diye sorar ve 1 ya da 0 verir.<br>◻️ İkisi aynıdır. — Çok sık yapılan bir hata: `if (x = 5)` karşılaştırma değil, atamadır.<br>◻️ `==` atama yapar, `=` karşılaştırır. — Tam tersi: atama tek `=`, karşılaştırma çift `==`. | *Quiz:* Was ist der Unterschied zwischen `x = 5` und `x == 5`?<br>✅ `=` weist zu, `==` vergleicht. — `x = 5` schreibt 5 in x; `x == 5` fragt, ob x gleich 5 ist, und liefert 1 oder 0.<br>◻️ Beide sind gleich. — Ein sehr häufiger Fehler: `if (x = 5)` ist eine Zuweisung, kein Vergleich.<br>◻️ `==` weist zu, `=` vergleicht. — Genau umgekehrt: Zuweisung ist ein `=`, Vergleich sind zwei `==`. |
| *In your own words:* `=` ile `==` arasındaki farkı kendi cümlenle anlat. | *In your own words:* Erkläre den Unterschied zwischen `=` und `==` in deinen eigenen Worten. |

### 6. Mantıksal operatörler → Logische Operatoren

| Türkçe | Deutsch |
|---|---|
| - `&&` ve: iki koşul da doğruysa doğru.<br>- `\|\|` veya: koşullardan biri doğruysa doğru.<br>- `!` değil: doğruyu yanlış, yanlışı doğru yapar. | - `&&` und: wahr, wenn beide Bedingungen wahr sind.<br>- `\|\|` oder: wahr, wenn eine der Bedingungen wahr ist.<br>- `!` nicht: macht aus wahr falsch und aus falsch wahr. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 20;<br>    int bilet = 1;<br>    printf("Girebilir mi? %d\n", yas >= 18 && bilet == 1);<br>    printf("Indirim var mi? %d\n", yas &lt; 12 \|\| yas > 65);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int alter = 20;<br>    int ticket = 1;<br>    printf("Darf rein? %d\n", alter >= 18 && ticket == 1);<br>    printf("Rabatt? %d\n", alter &lt; 12 \|\| alter > 65);<br>    return 0;<br>}</pre> |

### 7. Kısaltmalar → Abkürzungen

| Türkçe | Deutsch |
|---|---|
| `x += 3` demek `x = x + 3` demektir. `x++` x'i bir artırır. Tahminini yaz: | `x += 3` bedeutet `x = x + 3`. `x++` erhöht x um eins. Tippe deine Vermutung: |
| *Predict:* `9`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    x += 3;<br>    x++;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Predict:* `9`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    x += 3;<br>    x++;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |
| Şimdi adım adım izle: her satırda değişkenler nasıl değişiyor? | Verfolge es jetzt Schritt für Schritt: Wie ändern sich die Variablen in jeder Zeile? |
| *Step through:* 1) `x` 5 ile başladı.<br>2) `x += 3`, `x = x + 3` demektir: 5 + 3 = 8.<br>3) `x++` x'i bir artırdı.<br>4) `printf` 9 yazdı.<br>5) Program bitti.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    x += 3;<br>    x++;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Step through:* 1) `x` begann mit 5.<br>2) `x += 3` bedeutet `x = x + 3`: 5 + 3 = 8.<br>3) `x++` hat x um eins erhöht.<br>4) `printf` hat 9 ausgegeben.<br>5) Das Programm ist zu Ende.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    x += 3;<br>    x++;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |

### 8. Çift mi? → Gerade?

| Türkçe | Deutsch |
|---|---|
| *Fill the gap:* `%`<br>Hints: Bölmeden kalanı veren operatörü düşün.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayi = 14;<br>    if (sayi ___ 2 == 0) {<br>        printf("Cift\n");<br>    }<br>    return 0;<br>}</pre> | *Fill the gap:* `%`<br>Hints: Denk an den Operator, der den Rest einer Division liefert.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int zahl = 14;<br>    if (zahl ___ 2 == 0) {<br>        printf("Gerade\n");<br>    }<br>    return 0;<br>}</pre> |

### 9. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Aritmetik: `+ - * / %`.<br>- `*`, `/`, `%` önce yapılır; parantez sırayı değiştirir.<br>- Karşılaştırma `1` ya da `0` verir; `==` karşılaştırma, `=` atamadır.<br>- Mantıksal: `&&`, `\|\|`, `!`.<br>- `x += 3`, `x++` kısaltmalardır. | - Arithmetik: `+ - * / %`.<br>- `*`, `/`, `%` kommen zuerst; Klammern ändern die Reihenfolge.<br>- Ein Vergleich liefert `1` oder `0`; `==` vergleicht, `=` weist zu.<br>- Logisch: `&&`, `\|\|`, `!`.<br>- `x += 3` und `x++` sind Abkürzungen. |

---

## ch1-t7 · C Programlamaya Giriş Örnekleri

### 1. Öğrendiklerini birleştir → Alles zusammen

| Türkçe | Deutsch |
|---|---|
| Bu bölümde değişkenleri, tipleri, `printf`/`scanf`'i ve operatörleri gördün. Şimdi bunları küçük programlarda birlikte kullanacaksın. | In diesem Kapitel hast du Variablen, Typen, `printf`/`scanf` und Operatoren kennengelernt. Jetzt setzt du sie gemeinsam in kleinen Programmen ein. |

### 2. Dikdörtgenin alanı → Fläche eines Rechtecks

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int en = 8;<br>    int boy = 5;<br>    int alan = en * boy;<br>    printf("Alan: %d\n", alan);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int breite = 8;<br>    int groesse = 5;<br>    int flaeche = breite * groesse;<br>    printf("Flaeche: %d\n", flaeche);<br>    return 0;<br>}</pre> |
| Değerleri değiştir ve tekrar çalıştır. Alanı ayrı bir değişkende tutmak, sonucu adlandırmanı sağlar. | Ändere die Werte und führe es noch einmal aus. Wenn du die Fläche in einer eigenen Variable speicherst, bekommt das Ergebnis einen Namen. |

### 3. Saniyeleri çevir → Sekunden umrechnen

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `dakika` ve `kalan` değişkenlerini `/` ve `%` ile hesapla; program `2 dakika 30 saniye` yazsın.<br>Expected: `2 dakika 30 saniye`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int saniye = 150;<br>    int dakika = 0;<br>    int kalan = 0;<br>    printf("%d dakika %d saniye\n", dakika, kalan);<br>    return 0;<br>}</pre> | *Challenge:* Berechne `minuten` und `rest` mit `/` und `%`, damit das Programm `2 Minuten 30 Sekunden` ausgibt.<br>Expected: `2 Minuten 30 Sekunden`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sekunden = 150;<br>    int minuten = 0;<br>    int rest = 0;<br>    printf("%d Minuten %d Sekunden\n", minuten, rest);<br>    return 0;<br>}</pre> |

### 4. Ortalama (tam sayı) → Durchschnitt (ganze Zahlen)

| Türkçe | Deutsch |
|---|---|
| İki notun ortalamasını hesaplayan bu program ne yazar? | Was gibt dieses Programm aus, das den Durchschnitt zweier Noten berechnet? |
| *Predict:* `7`<br>Options: 7 · 7.5 · 8<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7;<br>    int b = 8;<br>    printf("%d\n", (a + b) / 2);<br>    return 0;<br>}</pre> | *Predict:* `7`<br>Options: 7 · 7.5 · 8<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7;<br>    int b = 8;<br>    printf("%d\n", (a + b) / 2);<br>    return 0;<br>}</pre> |
| Şimdi adım adım izle: her satırda değişkenler nasıl değişiyor? | Verfolge es jetzt Schritt für Schritt: Wie ändern sich die Variablen in jeder Zeile? |
| *Step through:* 1) line 4<br>2) line 5<br>3) Önce parantez: 7 + 8 = 15. Sonra 15 / 2: iki tam sayının bölmesi küsuratı atar, sonuç 7.<br>4) Program bitti.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7;<br>    int b = 8;<br>    printf("%d\n", (a + b) / 2);<br>    return 0;<br>}</pre> | *Step through:* 1) line 4<br>2) line 5<br>3) Zuerst die Klammer: 7 + 8 = 15. Dann 15 / 2: Beim Teilen zweier ganzer Zahlen fallen die Kommastellen weg, das Ergebnis ist 7.<br>4) Das Programm ist zu Ende.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7;<br>    int b = 8;<br>    printf("%d\n", (a + b) / 2);<br>    return 0;<br>}</pre> |

### 5. Neden 7.0? → Warum 7.0?

| Türkçe | Deutsch |
|---|---|
| Bu program `7.5` yazmalı, ama `7.0` yazıyor. Sorun hangi satırda? | Dieses Programm soll `7.5` ausgeben, gibt aber `7.0` aus. In welcher Zeile liegt das Problem? |
| *Spot the bug:* line 6 — `toplam / adet` iki tam sayının bölmesi: önce `7` olur, sonra `float`'a çevrilir. `(float)toplam / adet` yazarsan bölme ondalıklı yapılır.<br>line 4: `toplam` tam sayı olabilir; sorun burada değil.<br>line 7: `%.1f` doğru; yazdırılan değer zaten yanlış.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int toplam = 15;<br>    int adet = 2;<br>    float ortalama = toplam / adet;<br>    printf("%.1f\n", ortalama);<br>    return 0;<br>}</pre> | *Spot the bug:* line 6 — `summe / anzahl` teilt zwei ganze Zahlen: Es wird zuerst `7` und erst danach in einen `float` umgewandelt. Schreibst du `(float)summe / anzahl`, wird mit Kommastellen geteilt.<br>line 4: `summe` darf eine ganze Zahl sein; daran liegt es nicht.<br>line 7: `%.1f` ist richtig; der ausgegebene Wert ist schon falsch.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int summe = 15;<br>    int anzahl = 2;<br>    float schnitt = summe / anzahl;<br>    printf("%.1f\n", schnitt);<br>    return 0;<br>}</pre> |

### 6. Hafta ve gün → Wochen und Tage

| Türkçe | Deutsch |
|---|---|
| Bir gün sayısı oku, kaç hafta kaç gün ettiğini yazdır. **Çalıştır**'a bas ve bir sayı gir (örneğin 23). | Lies eine Anzahl von Tagen ein und gib aus, wie viele Wochen und Tage das sind. Drücke **Ausführen** und gib eine Zahl ein (zum Beispiel 23). |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int gun = 0;<br>    printf("Kac gun? ");<br>    scanf("%d", &gun);<br>    printf("%d hafta %d gun\n", gun / 7, gun % 7);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int tage = 0;<br>    printf("Wie viele Tage? ");<br>    scanf("%d", &tage);<br>    printf("%d Wochen %d Tage\n", tage / 7, tage % 7);<br>    return 0;<br>}</pre> |

### 7. Hatırla → Erinnerst du dich?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `int` tipindeki `toplam = 15` ve `adet = 2` için `7.5` sonucunu hangi ifade verir?<br>✅ `(float)toplam / adet` — Bölmeden önce `toplam` ondalıklıya çevrilir, böylece küsurat kaybolmaz.<br>◻️ `(float)(toplam / adet)` — Parantez içindeki tam sayı bölmesi önce yapılır: sonuç `7.0` olur.<br>◻️ `toplam / adet` — İki tam sayının bölmesi `7` verir. | *Quiz:* Welcher Ausdruck ergibt `7.5`, wenn `summe = 15` und `anzahl = 2` vom Typ `int` sind?<br>✅ `(float)summe / anzahl` — `summe` wird vor dem Teilen in eine Kommazahl umgewandelt, daher gehen die Kommastellen nicht verloren.<br>◻️ `(float)(summe / anzahl)` — Die Ganzzahldivision in der Klammer kommt zuerst: Das Ergebnis ist `7.0`.<br>◻️ `summe / anzahl` — Die Division zweier ganzer Zahlen ergibt `7`. |

### 8. Satır satır kur → Zeile für Zeile aufbauen

| Türkçe | Deutsch |
|---|---|
| Bir program, satırlarının sırası doğru olduğunda çalışır: bir değişkeni kullanmadan önce tanımlaman gerekir. Aşağıdaki satırlar karışmış. Onları sıraya koy; bir satır bu programa ait değil. | Ein Programm funktioniert, wenn seine Zeilen in der richtigen Reihenfolge stehen: Eine Variable musst du deklarieren, bevor du sie benutzt. Die Zeilen unten sind durcheinander. Bring sie in die richtige Reihenfolge; eine Zeile gehört nicht in dieses Programm. |
| *Put the lines in order:* distractors `int alan = en + boy;`<pre>#include &lt;stdio.h><br>int main() {<br>    int en = 4;<br>    int boy = en + 2;<br>    int alan = en * boy;<br>    printf("Alan: %d\n", alan);<br>    return 0;<br>}</pre> | *Put the lines in order:* distractors `int flaeche = breite + groesse;`<pre>#include &lt;stdio.h><br>int main() {<br>    int breite = 4;<br>    int groesse = breite + 2;<br>    int flaeche = breite * groesse;<br>    printf("Flaeche: %d\n", flaeche);<br>    return 0;<br>}</pre> |
| *Simpler:* Önce kutuyu aç (tanımla), sonra içine bak (kullan). Ters sırada olursa derleyici "bu ne?" der. | *Simpler:* Erst den Kasten anlegen (deklarieren), dann hineinschauen (benutzen). In falscher Reihenfolge fragt der Compiler: „Was ist das?“ |

### 9. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Küçük programlar: değerleri değişkenlerde tut, hesapla, yazdır.<br>- `/` ve `%` birlikte birim çevirmede çok işe yarar.<br>- [[integer-division\|Tam sayı bölmesine]] dikkat: gerekiyorsa `(float)` ile çevir.<br><br>Şimdi Bölüm 1'in problemlerini çözerek öğrendiklerini dene. | - Kleine Programme: Werte in Variablen speichern, rechnen, ausgeben.<br>- `/` und `%` zusammen sind sehr praktisch zum Umrechnen von Einheiten.<br>- Achte auf die [[integer-division\|Ganzzahldivision]]: Wandle bei Bedarf mit `(float)` um.<br><br>Probier jetzt dein Wissen an den Aufgaben von Kapitel 1 aus. |

---

## ch2-t1 · C if else

### 1. Karar vermek → Entscheidungen treffen

| Türkçe | Deutsch |
|---|---|
| Programlar her zaman aynı yoldan gitmez; duruma göre karar verir. `if`, bir [[condition\|koşul]] doğruysa bir [[block\|bloğu]] çalıştırır:<br><br>```c<br>if (sicaklik > 25) {<br>    printf("Hava sicak\n");<br>}<br>```<br><br>Koşul yanlışsa blok atlanır ve program bir sonraki satırdan devam eder. | Programme gehen nicht immer denselben Weg; sie entscheiden je nach Lage. `if` führt einen [[block\|Block]] aus, wenn eine [[condition\|Bedingung]] wahr ist:<br><br>```c<br>if (temperatur > 25) {<br>    printf("Es ist heiss\n");<br>}<br>```<br><br>Ist die Bedingung falsch, wird der Block übersprungen und das Programm macht mit der nächsten Zeile weiter. |
| *Simpler:* `if` bir kapı gibidir: koşul doğruysa kapı açılır ve içeri girersin; yanlışsa kapının önünden geçip yoluna devam edersin. | *Simpler:* `if` ist wie eine Tür: Ist die Bedingung wahr, geht die Tür auf und du gehst hinein; sonst gehst du an der Tür vorbei weiter. |

### 2. İlk if → Dein erstes if

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int sicaklik = 30;<br>    if (sicaklik > 25) {<br>        printf("Hava sicak\n");<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int temperatur = 30;<br>    if (temperatur > 25) {<br>        printf("Es ist heiss\n");<br>    }<br>    printf("Fertig\n");<br>    return 0;<br>}</pre> |
| Şimdi `sicaklik` değerini 20 yap ve tekrar çalıştır. Hangi satır kayboldu? `Bitti` neden hâlâ yazılıyor? | Setze jetzt `temperatur` auf 20 und führe es noch einmal aus. Welche Zeile ist verschwunden? Warum wird `Fertig` trotzdem ausgegeben? |

### 3. else ile iki yol → Zwei Wege mit else

| Türkçe | Deutsch |
|---|---|
| `else`, koşul yanlış olduğunda çalışacak bloğu verir. İki yoldan **tam olarak biri** çalışır. | `else` gibt den Block an, der läuft, wenn die Bedingung falsch ist. **Genau einer** der beiden Wege wird ausgeführt. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 16;<br>    if (yas >= 18) {<br>        printf("Oy verebilir\n");<br>    } else {<br>        printf("Henuz degil\n");<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int alter = 16;<br>    if (alter >= 18) {<br>        printf("Wahlberechtigt\n");<br>    } else {<br>        printf("Noch nicht\n");<br>    }<br>    return 0;<br>}</pre> |
| Şimdi adım adım izle: hangi satırlar çalışıyor, hangileri atlanıyor? | Verfolge es jetzt Schritt für Schritt: Welche Zeilen laufen, welche werden übersprungen? |
| *Step through:* 1) `yas` 16 değeriyle oluşturuldu.<br>2) Koşul: 16 >= 18 yanlış. `if` bloğu atlanır, `else` bloğuna gidilir.<br>3) `else` bloğundaki `printf` çalıştı.<br>4) `return 0;` ile program bitti. 6. satır hiç çalışmadı.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int yas = 16;<br>    if (yas >= 18) {<br>        printf("Oy verebilir\n");<br>    } else {<br>        printf("Henuz degil\n");<br>    }<br>    return 0;<br>}</pre> | *Step through:* 1) `alter` wurde mit dem Wert 16 angelegt.<br>2) Die Bedingung 16 >= 18 ist falsch. Der `if`-Block wird übersprungen, es geht im `else`-Block weiter.<br>3) Das `printf` im `else`-Block wurde ausgeführt.<br>4) Mit `return 0;` endete das Programm. Zeile 6 lief kein einziges Mal.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int alter = 16;<br>    if (alter >= 18) {<br>        printf("Wahlberechtigt\n");<br>    } else {<br>        printf("Noch nicht\n");<br>    }<br>    return 0;<br>}</pre> |

### 4. else if zinciri → Eine else-if-Kette

| Türkçe | Deutsch |
|---|---|
| Daha fazla seçenek için `else if` kullanırsın. Koşullar yukarıdan aşağıya denenir; **ilk doğru olan** çalışır, gerisine bakılmaz.<br><br>Notu değiştir ve programın hangi yoldan gittiğine bak. | Für mehr Möglichkeiten verwendest du `else if`. Die Bedingungen werden von oben nach unten geprüft; **die erste wahre** wird ausgeführt, der Rest wird nicht mehr angesehen.<br><br>Ändere die Note und sieh, welchen Weg das Programm nimmt. |
| *if/else flow:* `not >= 85` → AA · `not >= 70` → BB · `not >= 50` → CC · else → FF (not from 0 to 100) | *if/else flow:* `note >= 85` → sehr gut · `note >= 70` → gut · `note >= 50` → bestanden · else → durchgefallen (note from 0 to 100) |
| *Simpler:* Merdiven gibi düşün: en üst basamaktan başlarsın ve ilk uyan basamakta durursun. | *Simpler:* Stell dir eine Treppe vor: Du beginnst oben und bleibst auf der ersten Stufe stehen, die passt. |

### 5. Tek mi çift mi? → Gerade oder ungerade?

| Türkçe | Deutsch |
|---|---|
| Bir sayının 2'ye bölümünden kalan 0 ise sayı çifttir. Bu program ne yazar? | Bleibt beim Teilen durch 2 der Rest 0, ist eine Zahl gerade. Was gibt dieses Programm aus? |
| *Predict:* `tek`<br>Options: cift · tek · cift<br>tek<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 7;<br>    if (x % 2 == 0) {<br>        printf("cift\n");<br>    } else {<br>        printf("tek\n");<br>    }<br>    return 0;<br>}</pre> | *Predict:* `ungerade`<br>Options: gerade · ungerade · gerade<br>ungerade<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 7;<br>    if (x % 2 == 0) {<br>        printf("gerade\n");<br>    } else {<br>        printf("ungerade\n");<br>    }<br>    return 0;<br>}</pre> |

### 6. Bir eşittir eksik → Ein Gleichheitszeichen fehlt

| Türkçe | Deutsch |
|---|---|
| Bu program `puan` 100 değilken bile "Tam puan!" yazıyor. Hatalı satırı bul. | Dieses Programm gibt „Volle Punktzahl!“ aus, auch wenn `punkte` nicht 100 ist. Finde die falsche Zeile. |
| *Spot the bug:* line 5 — `=` atama yapar: `puan`'a 100 yazar ve koşul her zaman doğru olur. Karşılaştırmak için `==` gerekir.<br>line 4: `puan` 40 ile başlıyor; burada sorun yok.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int puan = 40;<br>    if (puan = 100) {<br>        printf("Tam puan!\n");<br>    }<br>    return 0;<br>}</pre> | *Spot the bug:* line 5 — `=` weist zu: Es schreibt 100 in `punkte`, also ist die Bedingung immer wahr. Zum Vergleichen brauchst du `==`.<br>line 4: `punkte` beginnt mit 40; hier ist alles in Ordnung.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int punkte = 40;<br>    if (punkte = 100) {<br>        printf("Volle Punktzahl!\n");<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* Sayı negatifse "negatif", sıfırsa "sifir", pozitifse "pozitif" yazsın. `sayi = -3` için çıktı "negatif" olmalı.<br>Expected: `negatif`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayi = -3;<br>    if (sayi > 0) {<br>        printf("pozitif\n");<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Gib „negativ“ aus, wenn die Zahl negativ ist, „null“, wenn sie null ist, und „positiv“, wenn sie positiv ist. Für `zahl = -3` soll „negativ“ herauskommen.<br>Expected: `negativ`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int zahl = -3;<br>    if (zahl > 0) {<br>        printf("positiv\n");<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `if (koşul) { ... }`: koşul doğruysa blok çalışır.<br>- `else`: koşul yanlışsa çalışan blok.<br>- `else if`: sırayla denenen ek koşullar; ilk doğru olan kazanır.<br>- Karşılaştırmada `==` kullan, `=` atamadır. | - `if (bedingung) { ... }`: Der Block läuft, wenn die Bedingung wahr ist.<br>- `else`: der Block, der läuft, wenn die Bedingung falsch ist.<br>- `else if`: weitere Bedingungen, der Reihe nach geprüft; die erste wahre gewinnt.<br>- Zum Vergleichen `==`; `=` ist eine Zuweisung. |
| *In your own words:* `if` ile `else if` zinciri nasıl çalışır? Kendi cümlenle, bir örnekle anlat. | *In your own words:* Wie funktioniert eine Kette aus `if` und `else if`? Erkläre es in deinen eigenen Worten mit einem Beispiel. |

---

## ch2-t2 · C For Döngüsü

### 1. Tekrar etmek → Wiederholen

| Türkçe | Deutsch |
|---|---|
| Bir işi birçok kez yapmak için [[loop\|döngü]] kullanırsın. `for` döngüsünün üç parçası vardır:<br><br>```c<br>for (int i = 1; i <= 5; i++) {<br>    printf("%d\n", i);<br>}<br>```<br><br>- `int i = 1`: başlangıç, bir kez çalışır.<br>- `i <= 5`: koşul, her turdan önce bakılır.<br>- `i++`: güncelleme, her turun sonunda çalışır. | Um etwas viele Male zu tun, verwendest du eine [[loop\|Schleife]]. Eine `for`-Schleife hat drei Teile:<br><br>```c<br>for (int i = 1; i <= 5; i++) {<br>    printf("%d\n", i);<br>}<br>```<br><br>- `int i = 1`: der Start; läuft einmal.<br>- `i <= 5`: die Bedingung; wird vor jeder Runde geprüft.<br>- `i++`: die Aktualisierung; läuft am Ende jeder Runde. |
| *Simpler:* Merdiven çıkmak gibi: birinci basamaktan başlarsın (başlangıç), en üste gelmediysen devam edersin (koşul) ve her seferinde bir basamak çıkarsın (güncelleme). | *Simpler:* Wie Treppensteigen: Du beginnst auf der ersten Stufe (Start), gehst weiter, solange du nicht oben bist (Bedingung), und steigst jedes Mal eine Stufe höher (Aktualisierung). |

### 2. İlk for → Dein erstes for

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> |
| `5`'i `10` yap ve tekrar çalıştır. Sonra `i++` yerine `i += 2` dene. | Ändere `5` in `10` und führe es noch einmal aus. Probier dann `i += 2` statt `i++`. |

### 3. Tur tur izle → Runde für Runde

| Türkçe | Deutsch |
|---|---|
| Döngünün her turunda `i` nasıl değişiyor, koşula ne zaman bakılıyor? Adım adım izle. | Wie ändert sich `i` in jeder Runde der Schleife, und wann wird die Bedingung geprüft? Verfolge es Schritt für Schritt. |
| *Step through:* 1) `i` 0 ile başlar. Koşul: 0 < 3 doğru.<br>2) Döngünün içi çalıştı.<br>3) `i++`: `i` 1 oldu. Koşul: 1 < 3 doğru.<br>4) line 5<br>5) `i` 2 oldu. Koşul: 2 < 3 doğru.<br>6) line 5<br>7) `i` 3 oldu. Koşul: 3 < 3 yanlış. Döngü biter.<br>8) `i` yalnızca döngünün içinde vardı; artık yok.<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 0; i &lt; 3; i++) {<br>        printf("%d\n", i);<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | *Step through:* 1) `i` beginnt bei 0. Bedingung: 0 < 3 ist wahr.<br>2) Der Inhalt der Schleife wurde ausgeführt.<br>3) `i++`: `i` wurde 1. Bedingung: 1 < 3 ist wahr.<br>4) line 5<br>5) `i` wurde 2. Bedingung: 2 < 3 ist wahr.<br>6) line 5<br>7) `i` wurde 3. Bedingung: 3 < 3 ist falsch. Die Schleife endet.<br>8) `i` gab es nur in der Schleife; jetzt ist es weg.<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 0; i &lt; 3; i++) {<br>        printf("%d\n", i);<br>    }<br>    printf("Fertig\n");<br>    return 0;<br>}</pre> |

### 4. Kaydırıcılarla dene → Mit Schiebereglern ausprobieren

| Türkçe | Deutsch |
|---|---|
| Başlangıcı, bitişi, adımı ve koşulu değiştir. Döngü kaç tur dönüyor? Döngüden sonra `i` kaç oluyor? Hiç dönmeyen ya da hiç bitmeyen bir döngü bulabilir misin? | Ändere Start, Ende, Schrittweite und Bedingung. Wie viele Runden läuft die Schleife? Welchen Wert hat `i` nach der Schleife? Findest du eine Schleife, die nie läuft, oder eine, die nie endet? |
| *Loop sliders:* `for (int i = 0; i < 5; i += 1)` | *Loop sliders:* `for (int i = 0; i < 5; i += 1)` |

### 5. Geriye doğru → Rückwärts

| Türkçe | Deutsch |
|---|---|
| Döngü geriye de sayabilir. Bu program ne yazar? | Eine Schleife kann auch rückwärts zählen. Was gibt dieses Programm aus? |
| *Predict:* `10 7 4 1`<br>Options: 10 7 4 1 · 10 7 4 · 10 7 4 1 0<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 10; i > 0; i -= 3) {<br>        printf("%d ", i);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> | *Predict:* `10 7 4 1`<br>Options: 10 7 4 1 · 10 7 4 · 10 7 4 1 0<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 10; i > 0; i -= 3) {<br>        printf("%d ", i);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 6. Toplamı bul → Die Summe finden

| Türkçe | Deutsch |
|---|---|
| 1'den 10'a kadar sayıların toplamını bulan programın boşluklarını doldur. Doğru çalışınca 55 yazar. | Fülle die Lücken in diesem Programm, das die Zahlen von 1 bis 10 addiert. Wenn es richtig läuft, gibt es 55 aus. |
| *Fill the gap:* `<=`, `+=`<br>Hints: 10 de toplama girmeli: koşul `i` 10 olduğunda da doğru olmalı. · `toplam`'a `i`'yi eklemek için kısaltılmış bir operatör kullan.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int toplam = 0;<br>    for (int i = 1; i ___ 10; i++) {<br>        toplam ___ i;<br>    }<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Fill the gap:* `<=`, `+=`<br>Hints: Auch 10 muss mitgezählt werden: Die Bedingung muss auch dann wahr sein, wenn `i` 10 ist. · Verwende einen Kurzoperator, um `i` zu `summe` zu addieren.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int summe = 0;<br>    for (int i = 1; i ___ 10; i++) {<br>        summe ___ i;<br>    }<br>    printf("%d\n", summe);<br>    return 0;<br>}</pre> |

### 7. Girintiyle kur → Mit Einrückung aufbauen

| Türkçe | Deutsch |
|---|---|
| Satırları sıraya koy ve döngünün içindeki satırları içeri al. Girinti, hangi satırın hangi bloğa ait olduğunu gösterir. | Bring die Zeilen in die richtige Reihenfolge und rücke die Zeilen ein, die in die Schleife gehören. Die Einrückung zeigt, welche Zeile zu welchem Block gehört. |
| *Put the lines in order:*<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 1; i &lt;= 3; i++) {<br>        printf("%d. tur\n", i);<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | *Put the lines in order:*<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 1; i &lt;= 3; i++) {<br>        printf("Runde %d\n", i);<br>    }<br>    printf("Fertig\n");<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* 5'ten 1'e geriye doğru say: her sayı ayrı satırda.<br>Expected: `5<br>4<br>3<br>2<br>1`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Zähle von 5 rückwärts bis 1, jede Zahl in einer eigenen Zeile.<br>Expected: `5<br>4<br>3<br>2<br>1`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> |

### 9. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `for (başlangıç; koşul; güncelleme) { ... }`<br>- Koşul her turdan **önce** denetlenir; yanlış olunca döngü biter.<br>- Döngünün içinde tanımlanan `i`, döngüden sonra yoktur.<br>- Geriye saymak için `i--` ya da `i -= 2` kullan. | - `for (start; bedingung; aktualisierung) { ... }`<br>- Die Bedingung wird **vor** jeder Runde geprüft; ist sie falsch, endet die Schleife.<br>- Ein `i`, das in der Schleife deklariert wird, gibt es nach der Schleife nicht mehr.<br>- Zum Rückwärtszählen nimm `i--` oder `i -= 2`. |

---

## ch2-t3 · C While ve do…While

### 1. Koşul doğru oldukça → Solange die Bedingung wahr ist

| Türkçe | Deutsch |
|---|---|
| `while`, koşulu doğru olduğu sürece bloğu tekrar eder. Kaç tur döneceğini önceden bilmediğinde işine yarar.<br><br>```c<br>while (n > 0) {<br>    ...<br>}<br>```<br><br>Koşul en baştan yanlışsa blok hiç çalışmaz. | `while` wiederholt einen Block, solange seine Bedingung wahr ist. Das ist praktisch, wenn du vorher nicht weißt, wie viele Runden du brauchst.<br><br>```c<br>while (n > 0) {<br>    ...<br>}<br>```<br><br>Ist die Bedingung schon am Anfang falsch, läuft der Block kein einziges Mal. |

### 2. Geri sayım → Countdown

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 3;<br>    while (n > 0) {<br>        printf("%d\n", n);<br>        n--;<br>    }<br>    printf("Kalkis!\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 3;<br>    while (n > 0) {<br>        printf("%d\n", n);<br>        n--;<br>    }<br>    printf("Start!\n");<br>    return 0;<br>}</pre> |
| `n--` satırını silersen ne olur? Önce tahmin et. (Çalıştırırsan Durdur düğmesini kullan.) | Was passiert, wenn du die Zeile `n--` löschst? Rate zuerst. (Wenn du es ausführst, benutze den Stopp-Knopf.) |

### 3. Tur tur izle → Runde für Runde

| Türkçe | Deutsch |
|---|---|
| Koşula her turdan önce bakılıyor. `n` 0 olduğu anda ne oluyor? | Die Bedingung wird vor jeder Runde geprüft. Was passiert in dem Moment, in dem `n` 0 wird? |
| *Step through:* 1) `n` 3 ile başlar.<br>2) Koşul: 3 > 0 doğru.<br>3) line 6<br>4) `n--`: `n` 2 oldu.<br>5) Koşul: 2 > 0 doğru.<br>6) line 6<br>7) `n--`: `n` 1 oldu.<br>8) Koşul: 1 > 0 doğru.<br>9) line 6<br>10) `n--`: `n` 0 oldu.<br>11) Koşul: 0 > 0 yanlış. Döngü biter.<br>12) line 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 3;<br>    while (n > 0) {<br>        printf("%d\n", n);<br>        n--;<br>    }<br>    printf("Kalkis!\n");<br>    return 0;<br>}</pre> | *Step through:* 1) `n` beginnt bei 3.<br>2) Bedingung: 3 > 0 ist wahr.<br>3) line 6<br>4) `n--`: `n` wurde 2.<br>5) Bedingung: 2 > 0 ist wahr.<br>6) line 6<br>7) `n--`: `n` wurde 1.<br>8) Bedingung: 1 > 0 ist wahr.<br>9) line 6<br>10) `n--`: `n` wurde 0.<br>11) Bedingung: 0 > 0 ist falsch. Die Schleife endet.<br>12) line 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 3;<br>    while (n > 0) {<br>        printf("%d\n", n);<br>        n--;<br>    }<br>    printf("Start!\n");<br>    return 0;<br>}</pre> |

### 4. do…while: en az bir kez → do…while: mindestens einmal

| Türkçe | Deutsch |
|---|---|
| `do…while`, önce bloğu çalıştırır, **sonra** koşula bakar. Bu yüzden blok en az bir kez çalışır: | `do…while` führt zuerst den Block aus und prüft **danach** die Bedingung. Deshalb läuft der Block mindestens einmal: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 10;<br>    do {<br>        printf("%d\n", n);<br>        n++;<br>    } while (n &lt; 5);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int n = 10;<br>    do {<br>        printf("%d\n", n);<br>        n++;<br>    } while (n &lt; 5);<br>    return 0;<br>}</pre> |
| Koşul (10 < 5) en baştan yanlış ama 10 yine de yazıldı. | Die Bedingung (10 < 5) ist von Anfang an falsch, aber 10 wurde trotzdem ausgegeben. |
| *In your own words:* `while` ile `do…while` arasındaki farkı kendi cümlenle anlat. Hangisini ne zaman seçerdin? | *In your own words:* Erkläre den Unterschied zwischen `while` und `do…while` in deinen eigenen Worten. Wann würdest du welche wählen? |

### 5. Hangisi çalışır? → Welche läuft?

| Türkçe | Deutsch |
|---|---|
| İki döngünün koşulu da en baştan yanlış. Bu program ne yazar? | Die Bedingungen beider Schleifen sind von Anfang an falsch. Was gibt dieses Programm aus? |
| *Predict:* `do`<br>Options: while<br>do · do · while<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 5;<br>    while (a &lt; 3) {<br>        printf("while\n");<br>        a++;<br>    }<br>    do {<br>        printf("do\n");<br>    } while (a &lt; 3);<br>    return 0;<br>}</pre> | *Predict:* `do`<br>Options: while<br>do · do · while<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 5;<br>    while (a &lt; 3) {<br>        printf("while\n");<br>        a++;<br>    }<br>    do {<br>        printf("do\n");<br>    } while (a &lt; 3);<br>    return 0;<br>}</pre> |

### 6. Bitmeyen döngü → Eine Schleife ohne Ende

| Türkçe | Deutsch |
|---|---|
| Bu program 0'dan 4'e kadar saymalıydı ama hiç durmuyor. Hatalı satırı bul. | Dieses Programm soll von 0 bis 4 zählen, hört aber nie auf. Finde die falsche Zeile. |
| *Spot the bug:* line 7 — `i` her turda azalıyor: 0, -1, -2… 5'e hiç ulaşmaz, koşul hep doğru kalır. `i++` olmalı.<br>line 5: Koşul doğru görünüyor: `i` 5'ten küçük oldukça döner.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 0;<br>    while (i &lt; 5) {<br>        printf("%d\n", i);<br>        i--;<br>    }<br>    return 0;<br>}</pre> | *Spot the bug:* line 7 — `i` wird in jeder Runde kleiner: 0, -1, -2 … Es erreicht nie 5, die Bedingung bleibt immer wahr. Es muss `i++` heißen.<br>line 5: Die Bedingung sieht richtig aus: Die Schleife läuft, solange `i` kleiner als 5 ist.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 0;<br>    while (i &lt; 5) {<br>        printf("%d\n", i);<br>        i--;<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `while` ile 100'den küçük 2'nin kuvvetlerini yazdır: 1, 2, 4, 8, 16, 32, 64, her biri ayrı satırda.<br>Expected: `1<br>2<br>4<br>8<br>16<br>32<br>64`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 1;<br>    while (x &lt; 100) {<br>        printf("%d\n", x);<br>        x = x + 1;<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Gib mit `while` die Zweierpotenzen unter 100 aus: 1, 2, 4, 8, 16, 32, 64, jede in einer eigenen Zeile.<br>Expected: `1<br>2<br>4<br>8<br>16<br>32<br>64`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 1;<br>    while (x &lt; 100) {<br>        printf("%d\n", x);<br>        x = x + 1;<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `while (koşul) { ... }`: önce koşul, sonra blok.<br>- `do { ... } while (koşul);`: önce blok, sonra koşul; en az bir kez çalışır.<br>- Döngünün içinde koşulu bir gün yanlış yapacak bir değişiklik olmalı; yoksa döngü bitmez. | - `while (bedingung) { ... }`: erst die Bedingung, dann der Block.<br>- `do { ... } while (bedingung);`: erst der Block, dann die Bedingung; läuft mindestens einmal.<br>- In der Schleife muss sich etwas ändern, das die Bedingung irgendwann falsch macht; sonst endet die Schleife nie. |

---

## ch2-t4 · C break ve continue

### 1. break: döngüden çık → break: die Schleife verlassen

| Türkçe | Deutsch |
|---|---|
| `break`, döngüyü o anda bitirir. Program, döngüden sonraki satırdan devam eder. | `break` beendet die Schleife sofort. Das Programm macht mit der Zeile nach der Schleife weiter. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 10; i++) {<br>        if (i == 4) {<br>            break;<br>        }<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 10; i++) {<br>        if (i == 4) {<br>            break;<br>        }<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> |

### 2. continue: bu turu atla → continue: diese Runde überspringen

| Türkçe | Deutsch |
|---|---|
| `continue`, turun geri kalanını atlar ve bir sonraki tura geçer. Döngü bitmez. | `continue` überspringt den Rest der Runde und geht zur nächsten. Die Schleife endet nicht. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 6; i++) {<br>        if (i % 2 == 0) {<br>            continue;<br>        }<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 6; i++) {<br>        if (i % 2 == 0) {<br>            continue;<br>        }<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> |
| *Simpler:* `break` oyunu bırakıp eve gitmek gibidir; `continue` ise bu eli pas geçip bir sonraki elde oynamaya devam etmek gibi. | *Simpler:* `break` ist, als würdest du das Spiel verlassen und nach Hause gehen; `continue`, als würdest du diese Runde aussetzen und in der nächsten weiterspielen. |

### 3. break anında → Der Moment von break

| Türkçe | Deutsch |
|---|---|
| `break` çalıştığı anda ne oluyor? Adım adım izle. | Was passiert in dem Moment, in dem `break` ausgeführt wird? Verfolge es Schritt für Schritt. |
| *Step through:* 1) `i` 1 ile başlar. 1 <= 5 doğru.<br>2) 1 == 3 yanlış.<br>3) line 8<br>4) `i` 2 oldu.<br>5) 2 == 3 yanlış.<br>6) line 8<br>7) `i` 3 oldu.<br>8) 3 == 3 doğru.<br>9) `break`: döngüden hemen çıkılır. 3 yazılmaz.<br>10) line 10<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i == 3) {<br>            break;<br>        }<br>        printf("%d\n", i);<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | *Step through:* 1) `i` beginnt bei 1. 1 <= 5 ist wahr.<br>2) 1 == 3 ist falsch.<br>3) line 8<br>4) `i` wurde 2.<br>5) 2 == 3 ist falsch.<br>6) line 8<br>7) `i` wurde 3.<br>8) 3 == 3 ist wahr.<br>9) `break`: Die Schleife wird sofort verlassen. 3 wird nicht ausgegeben.<br>10) line 10<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i == 3) {<br>            break;<br>        }<br>        printf("%d\n", i);<br>    }<br>    printf("Fertig\n");<br>    return 0;<br>}</pre> |

### 4. Ne yazılır? → Was wird ausgegeben?

| Türkçe | Deutsch |
|---|---|
| *Predict:* `135`<br>Options: 135 · 12345 · 1<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i == 2 \|\| i == 4) {<br>            continue;<br>        }<br>        printf("%d", i);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> | *Predict:* `135`<br>Options: 135 · 12345 · 1<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i == 2 \|\| i == 4) {<br>            continue;<br>        }<br>        printf("%d", i);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 5. Hangisi? → Welches?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* Kullanıcıdan sayılar okuyorsun ve 0 gelince okumayı tamamen bırakmak istiyorsun. Hangisini kullanırsın?<br>✅ `break` — Evet: `break` döngüyü bitirir, okuma durur.<br>◻️ `continue` — `continue` yalnızca bu turu atlar; döngü okumaya devam eder.<br>◻️ Hiçbiri; döngü kendisi durur — Koşul değişmedikçe döngü durmaz; bir şeyin onu bitirmesi gerekir. | *Quiz:* Du liest Zahlen vom Benutzer ein und willst ganz aufhören, sobald eine 0 kommt. Was verwendest du?<br>✅ `break` — Ja: `break` beendet die Schleife, das Einlesen hört auf.<br>◻️ `continue` — `continue` überspringt nur diese Runde; die Schleife liest weiter.<br>◻️ Keins; die Schleife hört von selbst auf — Eine Schleife hört nicht auf, solange sich ihre Bedingung nicht ändert; etwas muss sie beenden. |

### 6. İlk 7'nin katı → Das erste Vielfache von 7

| Türkçe | Deutsch |
|---|---|
| 50 ile 100 arasındaki ilk 7'nin katını yazıp duran programı tamamla. Doğru çalışınca yalnızca 56 yazar. | Vervollständige das Programm, das das erste Vielfache von 7 zwischen 50 und 100 ausgibt und dann aufhört. Wenn es richtig läuft, gibt es nur 56 aus. |
| *Fill the gap:* `break`<br>Hints: İlk katı bulunca döngünün durması gerekiyor.<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 50; i &lt;= 100; i++) {<br>        if (i % 7 == 0) {<br>            printf("%d\n", i);<br>            ___;<br>        }<br>    }<br>    return 0;<br>}</pre> | *Fill the gap:* `break`<br>Hints: Sobald das erste Vielfache gefunden ist, muss die Schleife aufhören.<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 50; i &lt;= 100; i++) {<br>        if (i % 7 == 0) {<br>            printf("%d\n", i);<br>            ___;<br>        }<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* 1'den 10'a kadar sayıları yazdır ama 3'e bölünenleri `continue` ile atla.<br>Expected: `1<br>2<br>4<br>5<br>7<br>8<br>10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 10; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Gib die Zahlen von 1 bis 10 aus, überspringe aber die durch 3 teilbaren mit `continue`.<br>Expected: `1<br>2<br>4<br>5<br>7<br>8<br>10`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 10; i++) {<br>        printf("%d\n", i);<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `break`: döngüden tamamen çıkar.<br>- `continue`: bu turun geri kalanını atlar, döngü sürer.<br>- İkisi de genellikle bir `if` içinde kullanılır. | - `break`: verlässt die Schleife ganz.<br>- `continue`: überspringt den Rest dieser Runde; die Schleife läuft weiter.<br>- Beide stehen meist in einem `if`. |

---

## ch2-t5 · C switch … case

### 1. Birçok seçenek → Viele Möglichkeiten

| Türkçe | Deutsch |
|---|---|
| Bir değişkenin değerine göre birçok yoldan birini seçmek için `switch` kullanabilirsin:<br><br>```c<br>switch (gun) {<br>    case 1:<br>        printf("Pazartesi\n");<br>        break;<br>    default:<br>        printf("Bilinmeyen gun\n");<br>}<br>```<br><br>`case` değerleri sabit olmalıdır: bir sayı ya da `'A'` gibi bir karakter. | Um je nach Wert einer Variable einen von vielen Wegen zu wählen, kannst du `switch` verwenden:<br><br>```c<br>switch (tag) {<br>    case 1:<br>        printf("Montag\n");<br>        break;<br>    default:<br>        printf("Unbekannter Tag\n");<br>}<br>```<br><br>`case`-Werte müssen Konstanten sein: eine Zahl oder ein Zeichen wie `'A'`. |

### 2. İlk switch → Dein erstes switch

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int gun = 3;<br>    switch (gun) {<br>        case 1:<br>            printf("Pazartesi\n");<br>            break;<br>        case 2:<br>            printf("Sali\n");<br>            break;<br>        case 3:<br>            printf("Carsamba\n");<br>            break;<br>        default:<br>            printf("Bilinmeyen gun\n");<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int tag = 3;<br>    switch (tag) {<br>        case 1:<br>            printf("Montag\n");<br>            break;<br>        case 2:<br>            printf("Dienstag\n");<br>            break;<br>        case 3:<br>            printf("Mittwoch\n");<br>            break;<br>        default:<br>            printf("Unbekannter Tag\n");<br>    }<br>    return 0;<br>}</pre> |
| `gun`'ü 7 yap: hiçbir `case` uymayınca `default` çalışır. | Setze `tag` auf 7: Wenn kein `case` passt, läuft `default`. |

### 3. Adım adım → Der Ablauf im Detail

| Türkçe | Deutsch |
|---|---|
| `switch` doğrudan uyan `case`'e atlar. `break` ise switch'ten çıkarır. | `switch` springt direkt zum passenden `case`. `break` verlässt das switch. |
| *Step through:* 1) `not` 'B' değeriyle oluşturuldu.<br>2) `switch`: değer 'B', doğrudan `case 'B'` etiketine atlanır.<br>3) line 10<br>4) `break`: switch'ten çıkılır, `default` çalışmaz.<br>5) line 15<pre>#include &lt;stdio.h><br><br>int main() {<br>    char not = 'B';<br>    switch (not) {<br>        case 'A':<br>            printf("Harika\n");<br>            break;<br>        case 'B':<br>            printf("Iyi\n");<br>            break;<br>        default:<br>            printf("Calis\n");<br>    }<br>    return 0;<br>}</pre> | *Step through:* 1) `note` wurde mit dem Wert 'B' angelegt.<br>2) `switch`: Der Wert ist 'B', also geht es direkt zur Marke `case 'B'`.<br>3) line 10<br>4) `break`: Das switch wird verlassen; `default` läuft nicht.<br>5) line 15<pre>#include &lt;stdio.h><br><br>int main() {<br>    char note = 'B';<br>    switch (note) {<br>        case 'A':<br>            printf("Super\n");<br>            break;<br>        case 'B':<br>            printf("Gut\n");<br>            break;<br>        default:<br>            printf("Dranbleiben\n");<br>    }<br>    return 0;<br>}</pre> |

### 4. break unutulursa → Wenn break fehlt

| Türkçe | Deutsch |
|---|---|
| `break` yazmazsan program bir sonraki `case`'e **düşer** ve onu da çalıştırır. Bu program ne yazar? | Ohne `break` **fällt** das Programm in den nächsten `case` und führt ihn auch aus. Was gibt dieses Programm aus? |
| *Predict:* `iki<br>uc<br>diger`<br>Options: iki · iki<br>uc<br>diger · bir<br>iki<br>uc<br>diger<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 2;<br>    switch (x) {<br>        case 1:<br>            printf("bir\n");<br>        case 2:<br>            printf("iki\n");<br>        case 3:<br>            printf("uc\n");<br>        default:<br>            printf("diger\n");<br>    }<br>    return 0;<br>}</pre> | *Predict:* `zwei<br>drei<br>andere`<br>Options: zwei · zwei<br>drei<br>andere · eins<br>zwei<br>drei<br>andere<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 2;<br>    switch (x) {<br>        case 1:<br>            printf("eins\n");<br>        case 2:<br>            printf("zwei\n");<br>        case 3:<br>            printf("drei\n");<br>        default:<br>            printf("andere\n");<br>    }<br>    return 0;<br>}</pre> |

### 5. Fazladan çay → Ein Tee zu viel

| Türkçe | Deutsch |
|---|---|
| 1 seçilince yalnızca "Kahve" yazılmalı ama "Cay" da yazılıyor. Hatanın olduğu satırı bul. | Bei der Wahl 1 soll nur „Kaffee“ ausgegeben werden, aber „Tee“ erscheint auch. Finde die Zeile mit dem Fehler. |
| *Spot the bug:* line 7 — "Kahve" yazıldıktan sonra `break;` yok. Program `case 2`'ye düşer ve "Cay" da yazılır. Bu satırdan sonra `break;` gerekir.<br>line 10: Bu `break` doğru yerde: "Cay"dan sonra switch'ten çıkar.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int secim = 1;<br>    switch (secim) {<br>        case 1:<br>            printf("Kahve\n");<br>        case 2:<br>            printf("Cay\n");<br>            break;<br>        default:<br>            printf("Su\n");<br>    }<br>    return 0;<br>}</pre> | *Spot the bug:* line 7 — Nach der Ausgabe von „Kaffee“ fehlt `break;`. Das Programm fällt in `case 2` und gibt auch „Tee“ aus. Nach dieser Zeile fehlt ein `break;`.<br>line 10: Dieses `break` steht richtig: Es verlässt das switch nach „Tee“.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int wahl = 1;<br>    switch (wahl) {<br>        case 1:<br>            printf("Kaffee\n");<br>        case 2:<br>            printf("Tee\n");<br>            break;<br>        default:<br>            printf("Wasser\n");<br>    }<br>    return 0;<br>}</pre> |

### 6. switch mi if mi? → switch oder if?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* Hangi durumda `switch` yerine `if` kullanmak gerekir?<br>✅ Bir sayının 18'den büyük olup olmadığını denetlerken — Doğru: `case` yalnızca tek tek sabit değerlerle eşleşir; `> 18` gibi aralıklar için `if` gerekir.<br>◻️ Menüde 1, 2, 3 seçeneklerinden birini seçerken — Bu tam `switch`'e göre bir iş: birkaç sabit değer var.<br>◻️ Bir karakterin 'E' ya da 'H' olduğunu denetlerken — `case 'E':` ve `case 'H':` ile `switch` burada da çalışır. | *Quiz:* Wann brauchst du `if` statt `switch`?<br>✅ Wenn du prüfst, ob eine Zahl größer als 18 ist — Richtig: `case` passt nur auf einzelne konstante Werte; für Bereiche wie `> 18` brauchst du `if`.<br>◻️ Wenn in einem Menü eine der Optionen 1, 2, 3 gewählt wird — Genau dafür ist `switch` da: Es gibt ein paar feste Werte.<br>◻️ Wenn du prüfst, ob ein Zeichen 'J' oder 'N' ist — Auch hier funktioniert `switch`, mit `case 'J':` und `case 'N':`. |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `islem` karakterine göre (`+`, `-`, `*`, `/`) `a` ile `b`'nin sonucunu yazdır. `islem = '*'` için çıktı 12 olmalı.<br>Expected: `12`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 3, b = 4;<br>    char islem = '*';<br>    switch (islem) {<br>        case '+':<br>            printf("%d\n", a + b);<br>            break;<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Gib je nach dem Zeichen `rechenart` (`+`, `-`, `*`, `/`) das Ergebnis von `a` und `b` aus. Für `rechenart = '*'` soll 12 herauskommen.<br>Expected: `12`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 3, b = 4;<br>    char rechenart = '*';<br>    switch (rechenart) {<br>        case '+':<br>            printf("%d\n", a + b);<br>            break;<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `switch (değer)` uyan `case`'e atlar; hiçbiri uymazsa `default` çalışır.<br>- Her `case`'in sonuna `break;` yaz; yoksa bir sonrakine düşer.<br>- Aralıklar ve karmaşık koşullar için `if` kullan. | - `switch (wert)` springt zum passenden `case`; passt keiner, läuft `default`.<br>- Beende jeden `case` mit `break;`, sonst fällt er in den nächsten.<br>- Für Bereiche und kompliziertere Bedingungen nimm `if`. |

---

## ch2-t6 · C goto

### 1. goto nedir? → Was ist goto?

| Türkçe | Deutsch |
|---|---|
| `goto`, programı aynı fonksiyondaki bir **etikete** atlatır. Etiket, bir isim ve iki noktadan oluşur: `basa:`<br><br>C'de vardır ama çok az kullanılır: atlamalar çoğalınca programı okumak zorlaşır. Döngüler ve `break` neredeyse her işi daha okunur yapar. | `goto` lässt das Programm zu einer **Marke** (Label) in derselben Funktion springen. Eine Marke ist ein Name mit Doppelpunkt: `anfang:`<br><br>C hat es, aber es wird selten benutzt: Mit vielen Sprüngen wird ein Programm schwer lesbar. Schleifen und `break` erledigen fast alles besser lesbar. |

### 2. Bir örnek → Ein Beispiel

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 1;<br>basa:<br>    printf("%d\n", i);<br>    i++;<br>    if (i &lt;= 3) {<br>        goto basa;<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 1;<br>anfang:<br>    printf("%d\n", i);<br>    i++;<br>    if (i &lt;= 3) {<br>        goto anfang;<br>    }<br>    printf("Fertig\n");<br>    return 0;<br>}</pre> |
| Bu program 1'den 3'e sayıyor. Aynısını bir döngüyle yazmak daha kolay okunur: | Dieses Programm zählt von 1 bis 3. Dasselbe mit einer Schleife ist leichter zu lesen: |
| <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 3; i++) {<br>        printf("%d\n", i);<br>    }<br>    printf("Bitti\n");<br>    return 0;<br>}</pre> | <pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 3; i++) {<br>        printf("%d\n", i);<br>    }<br>    printf("Fertig\n");<br>    return 0;<br>}</pre> |

### 3. Atlanan satır → Die übersprungene Zeile

| Türkçe | Deutsch |
|---|---|
| `goto` bazı satırların üzerinden atlayabilir. Bu program ne yazar? | `goto` kann Zeilen überspringen. Was gibt dieses Programm aus? |
| *Predict:* `A<br>C`<br>Options: A<br>B<br>C · A<br>C · C<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("A\n");<br>    goto son;<br>    printf("B\n");<br>son:<br>    printf("C\n");<br>    return 0;<br>}</pre> | *Predict:* `A<br>C`<br>Options: A<br>B<br>C · A<br>C · C<pre>#include &lt;stdio.h><br><br>int main() {<br>    printf("A\n");<br>    goto ende;<br>    printf("B\n");<br>ende:<br>    printf("C\n");<br>    return 0;<br>}</pre> |

### 4. Ne zaman? → Wann?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `goto` için en makul kullanım hangisi?<br>✅ İç içe birkaç döngüden tek hamlede çıkmak — Evet: `break` yalnızca bir döngüden çıkar. Bu nadir durumda `goto` bazen okunur bir çözümdür.<br>◻️ Her döngünün yerine — Döngüler aynı işi daha okunur yapar; `goto` ile yazılmış döngüyü izlemek zordur.<br>◻️ Başka bir fonksiyonun içine atlamak — `goto` yalnızca aynı fonksiyonun içindeki bir etikete atlayabilir. | *Quiz:* Welcher Einsatz von `goto` ist am sinnvollsten?<br>✅ Mehrere verschachtelte Schleifen auf einmal verlassen — Ja: `break` verlässt nur eine Schleife. In diesem seltenen Fall ist `goto` manchmal eine lesbare Lösung.<br>◻️ Anstelle jeder Schleife — Schleifen erledigen dasselbe lesbarer; eine mit `goto` gebaute Schleife ist schwer nachzuvollziehen.<br>◻️ In eine andere Funktion springen — `goto` kann nur zu einer Marke in derselben Funktion springen. |
| *Simpler:* `goto` bir ışınlanma gibidir: işe yarar ama çok kullanırsan kimse nerede olduğunu bilemez. | *Simpler:* `goto` ist wie Teleportieren: Es funktioniert, aber wenn du es oft machst, weiß niemand mehr, wo du bist. |

### 5. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `goto` olmadan, bir `while` ile 1'den 3'e kadar say: her sayı ayrı satırda.<br>Expected: `1<br>2<br>3`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 1;<br>    while (i &lt; 3) {<br>        printf("%d\n", i);<br>        i++;<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Zähle ohne `goto` mit einem `while` von 1 bis 3, jede Zahl in einer eigenen Zeile.<br>Expected: `1<br>2<br>3`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int i = 1;<br>    while (i &lt; 3) {<br>        printf("%d\n", i);<br>        i++;<br>    }<br>    return 0;<br>}</pre> |

### 6. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `goto etiket;` aynı fonksiyondaki `etiket:` satırına atlar.<br>- Çoğu zaman bir döngü ya da `break` daha okunurdur.<br>- Okuduğun kodda görürsen tanı; kendi kodunda nadiren kullan. | - `goto marke;` springt zur Zeile `marke:` in derselben Funktion.<br>- Meist ist eine Schleife oder `break` lesbarer.<br>- Erkenne es, wenn du es in fremdem Code siehst; im eigenen Code nur selten. |

---

## ch2-t7 · Karar Verme Yapıları ve Örnekler

### 1. Hepsini birleştir → Alles zusammen

| Türkçe | Deutsch |
|---|---|
| Gerçek programlarda döngüler ve kararlar iç içe kullanılır: bir döngünün her turunda bir `if` karar verir. Bu derste bunları birlikte kullanacaksın. | In echten Programmen sind Schleifen und Entscheidungen verschachtelt: In jeder Runde einer Schleife entscheidet ein `if`. In dieser Lektion setzt du beides zusammen ein. |

### 2. Çiftleri say → Gerade Zahlen zählen

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayac = 0;<br>    for (int i = 1; i &lt;= 10; i++) {<br>        if (i % 2 == 0) {<br>            sayac++;<br>        }<br>    }<br>    printf("%d cift sayi var\n", sayac);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int anzahl = 0;<br>    for (int i = 1; i &lt;= 10; i++) {<br>        if (i % 2 == 0) {<br>            anzahl++;<br>        }<br>    }<br>    printf("%d gerade Zahlen\n", anzahl);<br>    return 0;<br>}</pre> |
| Programı 3'e bölünenleri sayacak şekilde değiştir. | Ändere das Programm so, dass es die durch 3 teilbaren Zahlen zählt. |

### 3. En büyüğü bul → Die größte finden

| Türkçe | Deutsch |
|---|---|
| Üç sayının en büyüğünü bulmanın bir yolu: ilkini en büyük say, sonra diğerlerini onunla karşılaştır. | Ein Weg, die größte von drei Zahlen zu finden: Halte die erste für die größte und vergleiche die anderen mit ihr. |
| *Step through:* 1) Üç sayı oluşturuldu.<br>2) Şimdilik en büyük `a`.<br>3) 12 > 7 doğru.<br>4) line 7<br>5) 9 > 12 yanlış; blok atlanır.<br>6) line 12<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7, b = 12, c = 9;<br>    int enBuyuk = a;<br>    if (b > enBuyuk) {<br>        enBuyuk = b;<br>    }<br>    if (c > enBuyuk) {<br>        enBuyuk = c;<br>    }<br>    printf("%d\n", enBuyuk);<br>    return 0;<br>}</pre> | *Step through:* 1) Drei Zahlen wurden angelegt.<br>2) Vorerst ist `a` die größte.<br>3) 12 > 7 ist wahr.<br>4) line 7<br>5) 9 > 12 ist falsch; der Block wird übersprungen.<br>6) line 12<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 7, b = 12, c = 9;<br>    int groesste = a;<br>    if (b > groesste) {<br>        groesste = b;<br>    }<br>    if (c > groesste) {<br>        groesste = c;<br>    }<br>    printf("%d\n", groesste);<br>    return 0;<br>}</pre> |

### 4. Fizz'e ısınma → Aufwärmen für Fizz

| Türkçe | Deutsch |
|---|---|
| Bu program ne yazar? | Was gibt dieses Programm aus? |
| *Predict:* `1<br>2<br>Fizz<br>4<br>5<br>Fizz`<br>Options: 1<br>2<br>Fizz<br>4<br>5<br>Fizz · 1<br>2<br>3<br>4<br>5<br>6 · Fizz<br>Fizz<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 6; i++) {<br>        if (i % 3 == 0) {<br>            printf("Fizz\n");<br>        } else {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> | *Predict:* `1<br>2<br>Fizz<br>4<br>5<br>Fizz`<br>Options: 1<br>2<br>Fizz<br>4<br>5<br>Fizz · 1<br>2<br>3<br>4<br>5<br>6 · Fizz<br>Fizz<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 6; i++) {<br>        if (i % 3 == 0) {<br>            printf("Fizz\n");<br>        } else {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> |

### 5. Hangi yol? → Welcher Weg?

| Türkçe | Deutsch |
|---|---|
| Koşulların sırası önemlidir: 15 hem 3'e hem 5'e bölünür. Önce `% 15` denetlendiği için 15'te ne yazılıyor? Sayıyı değiştirip dene. | Die Reihenfolge der Bedingungen zählt: 15 ist durch 3 und durch 5 teilbar. Was wird bei 15 ausgegeben, da `% 15` zuerst geprüft wird? Ändere die Zahl und probier es aus. |
| *if/else flow:* `sayi % 15 == 0` → FizzBuzz · `sayi % 3 == 0` → Fizz · `sayi % 5 == 0` → Buzz · else → (sayinin kendisi) (sayi from 1 to 30) | *if/else flow:* `zahl % 15 == 0` → FizzBuzz · `zahl % 3 == 0` → Fizz · `zahl % 5 == 0` → Buzz · else → (die Zahl selbst) (zahl from 1 to 30) |

### 6. İç içe kur → Verschachtelt aufbauen

| Türkçe | Deutsch |
|---|---|
| 1'den 5'e kadar sayılardan yalnızca 2'den büyükleri yazan programı kur. Girintiye dikkat: `if`, döngünün içinde. Bir satır bu programa ait değil. | Baue das Programm, das von den Zahlen 1 bis 5 nur die größer als 2 ausgibt. Achte auf die Einrückung: Das `if` steht in der Schleife. Eine Zeile gehört nicht in dieses Programm. |
| *Put the lines in order:* distractors `if (i < 2) {`<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i > 2) {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:* distractors `if (i < 2) {`<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 1; i &lt;= 5; i++) {<br>        if (i > 2) {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* 1'den 20'ye kadar hem 2'ye hem 3'e bölünen sayıları yazdır: her biri ayrı satırda.<br>Expected: `6<br>12<br>18`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 20; i++) {<br>        if (i % 2 == 0) {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Gib die Zahlen von 1 bis 20 aus, die durch 2 und durch 3 teilbar sind, jede in einer eigenen Zeile.<br>Expected: `6<br>12<br>18`<pre>#include &lt;stdio.h><br><br>int main() {<br>    for (int i = 1; i &lt;= 20; i++) {<br>        if (i % 2 == 0) {<br>            printf("%d\n", i);<br>        }<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Döngü tekrar eder, `if` karar verir; ikisi birlikte çoğu problemi çözer.<br>- Koşulların sırası önemlidir: daha özel olanı önce denetle.<br>- "Şimdiye kadarki en büyük" gibi bir değişken, döngüde ya da adım adım güncellenir. | - Eine Schleife wiederholt, ein `if` entscheidet; zusammen lösen sie die meisten Aufgaben.<br>- Die Reihenfolge der Bedingungen zählt: Prüfe die speziellere zuerst.<br>- Eine Variable wie „die bisher größte“ wird in einer Schleife oder Schritt für Schritt aktualisiert. |
| *In your own words:* FizzBuzz'da neden önce 15'e bölünmeyi denetliyoruz? Kendi cümlenle anlat. | *In your own words:* Warum prüfen wir bei FizzBuzz zuerst die Teilbarkeit durch 15? Erkläre es in deinen eigenen Worten. |

---

## ch3-t1 · C ile Fonksiyonlara Giriş

### 1. Neden fonksiyon? → Warum Funktionen?

| Türkçe | Deutsch |
|---|---|
| Bir [[function\|fonksiyon]], adı olan bir kod parçasıdır. Bir kez yazarsın, istediğin kadar çağırırsın. `main` de bir fonksiyondur: program oradan başlar.<br><br>Fonksiyonlar uzun programları küçük, anlaşılır parçalara böler. | Eine [[function\|Funktion]] ist ein Stück Code mit einem Namen. Du schreibst sie einmal und rufst sie so oft auf, wie du willst. Auch `main` ist eine Funktion: Dort beginnt das Programm.<br><br>Funktionen teilen lange Programme in kleine, verständliche Teile. |
| *Simpler:* Fonksiyon bir tarif gibidir: "kek yap" dediğinde adımları tek tek söylemene gerek kalmaz; tarif zaten yazılıdır. | *Simpler:* Eine Funktion ist wie ein Rezept: Wenn du sagst „Kuchen backen“, musst du nicht jeden Schritt aufzählen; das Rezept steht schon da. |

### 2. İlk fonksiyonun → Deine erste Funktion

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>void selamla() {<br>    printf("Merhaba!\n");<br>}<br><br>int main() {<br>    selamla();<br>    selamla();<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>void gruesse() {<br>    printf("Hallo!\n");<br>}<br><br>int main() {<br>    gruesse();<br>    gruesse();<br>    return 0;<br>}</pre> |
| `void`, bu fonksiyonun bir değer döndürmediğini söyler. `selamla();` satırını bir kez daha ekleyip çalıştır. | `void` sagt, dass diese Funktion keinen Wert zurückgibt. Füge noch eine Zeile `gruesse();` hinzu und führe es aus. |

### 3. Değer döndürmek → Einen Wert zurückgeben

| Türkçe | Deutsch |
|---|---|
| Bir fonksiyon `return` ile bir değer geri verebilir. Parantez içindeki `int n` bir **parametredir**: çağırırken verdiğin değer ona yazılır. | Eine Funktion kann mit `return` einen Wert zurückgeben. Das `int n` in den Klammern ist ein **Parameter**: Der Wert, den du beim Aufruf übergibst, wird dort hineingeschrieben. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int kare(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    int s = kare(4);<br>    printf("%d\n", s);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int quadrat(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    int s = quadrat(4);<br>    printf("%d\n", s);<br>    return 0;<br>}</pre> |

### 4. Çağrıyı izle → Den Aufruf verfolgen

| Türkçe | Deutsch |
|---|---|
| `kare(4)` çağrılınca ne oluyor? Her fonksiyon çağrısı kendi değişkenleriyle gelir; `main` o sırada bekler. | Was passiert, wenn `quadrat(4)` aufgerufen wird? Jeder Funktionsaufruf bringt eigene Variablen mit; `main` wartet solange. |
| *Step through:* 1) `main` çalışıyor; `kare(4)` çağrılacak. `s` henüz bir değer almadı.<br>2) `kare` çağrıldı: `n` 4 oldu. `main` bekliyor.<br>3) `kare` 16 döndürdü; değer `s`'ye yazıldı. `kare`'nin `n`'i artık yok.<br>4) line 9<br>5) line 10<pre>#include &lt;stdio.h><br><br>int kare(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    int s = kare(4);<br>    printf("%d\n", s);<br>    return 0;<br>}</pre> | *Step through:* 1) `main` läuft; gleich wird `quadrat(4)` aufgerufen. `s` hat noch keinen Wert.<br>2) `quadrat` wurde aufgerufen: `n` ist 4. `main` wartet.<br>3) `quadrat` hat 16 zurückgegeben; der Wert wurde in `s` geschrieben. Das `n` von `quadrat` gibt es nicht mehr.<br>4) line 9<br>5) line 10<pre>#include &lt;stdio.h><br><br>int quadrat(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    int s = quadrat(4);<br>    printf("%d\n", s);<br>    return 0;<br>}</pre> |

### 5. İç içe çağrı → Verschachtelte Aufrufe

| Türkçe | Deutsch |
|---|---|
| Bir fonksiyonun sonucu başka bir çağrıya verilebilir. İçteki önce çalışır. Bu program ne yazar? | Das Ergebnis einer Funktion kann an einen anderen Aufruf übergeben werden. Der innere läuft zuerst. Was gibt dieses Programm aus? |
| *Predict:* `12`<br>Options: 6 · 12 · 9<pre>#include &lt;stdio.h><br><br>int ikiKati(int x) {<br>    return x * 2;<br>}<br><br>int main() {<br>    printf("%d\n", ikiKati(ikiKati(3)));<br>    return 0;<br>}</pre> | *Predict:* `12`<br>Options: 6 · 12 · 9<pre>#include &lt;stdio.h><br><br>int doppelt(int x) {<br>    return x * 2;<br>}<br><br>int main() {<br>    printf("%d\n", doppelt(doppelt(3)));<br>    return 0;<br>}</pre> |

### 6. void ne demek? → Was bedeutet void?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `void cizgiCiz()` diye tanımlanmış bir fonksiyon için hangisi doğru?<br>✅ Bir değer döndürmez; yalnızca bir iş yapar. — Evet: `void` "boş" demektir; `return` ile bir değer vermez.<br>◻️ 0 döndürür. — Hiçbir şey döndürmez; `int x = cizgiCiz();` yazmak hatadır.<br>◻️ Hiç çağrılamaz. — Çağrılabilir: `cizgiCiz();` yazman yeterli. | *Quiz:* Was stimmt für eine Funktion, die als `void zeichneLinie()` deklariert ist?<br>✅ Sie gibt keinen Wert zurück; sie erledigt nur eine Aufgabe. — Ja: `void` bedeutet „leer“; sie gibt mit `return` keinen Wert zurück.<br>◻️ Sie gibt 0 zurück. — Sie gibt nichts zurück; `int x = zeichneLinie();` ist ein Fehler.<br>◻️ Sie kann nie aufgerufen werden. — Sie kann aufgerufen werden: Schreib einfach `zeichneLinie();`. |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `kup` fonksiyonu bir sayının küpünü döndürsün. `kup(3)` için çıktı 27 olmalı.<br>Expected: `27`<pre>#include &lt;stdio.h><br><br>int kup(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    printf("%d\n", kup(3));<br>    return 0;<br>}</pre> | *Challenge:* Die Funktion `kubik` soll die dritte Potenz einer Zahl zurückgeben. Für `kubik(3)` soll 27 herauskommen.<br>Expected: `27`<pre>#include &lt;stdio.h><br><br>int kubik(int n) {<br>    return n * n;<br>}<br><br>int main() {<br>    printf("%d\n", kubik(3));<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Fonksiyon: `dönüş_tipi ad(parametreler) { ... }`<br>- `return değer;` sonucu geri verir; `void` fonksiyon bir şey döndürmez.<br>- Her çağrının kendi değişkenleri vardır; çağrı bitince silinir.<br>- İç içe çağrıda içteki önce çalışır. | - Funktion: `rueckgabetyp name(parameter) { ... }`<br>- `return wert;` gibt das Ergebnis zurück; eine `void`-Funktion gibt nichts zurück.<br>- Jeder Aufruf hat eigene Variablen; sie werden gelöscht, wenn der Aufruf endet.<br>- Bei verschachtelten Aufrufen läuft der innere zuerst. |

---

## ch3-t2 · C ile Kullanıcı tanımlı fonksiyonlar

### 1. Bir fonksiyonun parçaları → Die Teile einer Funktion

| Türkçe | Deutsch |
|---|---|
| ```c<br>int topla(int a, int b) {<br>    return a + b;<br>}<br>```<br><br>- `int`: dönüş tipi<br>- `topla`: ad<br>- `int a, int b`: parametreler<br>- `{ ... }`: gövde<br><br>Fonksiyonu `main`'den sonra yazmak istersen, önce bir **prototip** (bildirim) yazarsın: `int topla(int a, int b);` | ```c<br>int summe(int a, int b) {<br>    return a + b;<br>}<br>```<br><br>- `int`: der Rückgabetyp<br>- `summe`: der Name<br>- `int a, int b`: die Parameter<br>- `{ ... }`: der Rumpf<br><br>Willst du die Funktion nach `main` schreiben, schreibst du vorher einen **Prototyp** (eine Deklaration): `int summe(int a, int b);` |

### 2. Prototip → Prototyp

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int topla(int a, int b);<br><br>int main() {<br>    printf("%d\n", topla(2, 3));<br>    return 0;<br>}<br><br>int topla(int a, int b) {<br>    return a + b;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int summe(int a, int b);<br><br>int main() {<br>    printf("%d\n", summe(2, 3));<br>    return 0;<br>}<br><br>int summe(int a, int b) {<br>    return a + b;<br>}</pre> |
| Prototip satırını silip derlemeyi dene: derleyici `topla`'yı tanımadığını söyler. | Lösche die Prototyp-Zeile und versuche zu kompilieren: Der Compiler meldet, dass er `summe` nicht kennt. |

### 3. Küçük olanı döndür → Die kleinere zurückgeben

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int kucuk(int a, int b) {<br>    if (a &lt; b) {<br>        return a;<br>    }<br>    return b;<br>}<br><br>int main() {<br>    printf("%d\n", kucuk(8, 3));<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int kleiner(int a, int b) {<br>    if (a &lt; b) {<br>        return a;<br>    }<br>    return b;<br>}<br><br>int main() {<br>    printf("%d\n", kleiner(8, 3));<br>    return 0;<br>}</pre> |
| `return` çalıştığı anda fonksiyon biter; bu yüzden `else` gerekmiyor. | Die Funktion endet in dem Moment, in dem `return` ausgeführt wird; deshalb braucht es kein `else`. |

### 4. Bir kopya gider → Eine Kopie wird übergeben

| Türkçe | Deutsch |
|---|---|
| Fonksiyona bir değişken verdiğinde, değerinin **kopyası** gider. Bu program ne yazar? | Wenn du einer Funktion eine Variable übergibst, wird eine **Kopie** ihres Werts übergeben. Was gibt dieses Programm aus? |
| *Predict:* `5`<br>Options: 5 · 6 · 0<pre>#include &lt;stdio.h><br><br>void artir(int x) {<br>    x = x + 1;<br>}<br><br>int main() {<br>    int a = 5;<br>    artir(a);<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> | *Predict:* `5`<br>Options: 5 · 6 · 0<pre>#include &lt;stdio.h><br><br>void erhoehe(int x) {<br>    x = x + 1;<br>}<br><br>int main() {<br>    int a = 5;<br>    erhoehe(a);<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> |

### 5. Kopyayı izle → Die Kopie verfolgen

| Türkçe | Deutsch |
|---|---|
| *Step through:* 1) `a` 5 ile oluşturuldu.<br>2) `artir(a)`: `x`, `a`'nın kopyası olarak 5 aldı.<br>3) `x` 6 oldu. `a` değişmedi: ikisi ayrı kutular.<br>4) `artir` bitti, `x` silindi. `a` hâlâ 5.<br>5) line 11<pre>#include &lt;stdio.h><br><br>void artir(int x) {<br>    x = x + 1;<br>}<br><br>int main() {<br>    int a = 5;<br>    artir(a);<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> | *Step through:* 1) `a` wurde mit 5 angelegt.<br>2) `erhoehe(a)`: `x` hat als Kopie von `a` den Wert 5 bekommen.<br>3) `x` wurde 6. `a` hat sich nicht geändert: Es sind zwei getrennte Kästen.<br>4) `erhoehe` ist fertig, `x` wurde gelöscht. `a` ist immer noch 5.<br>5) line 11<pre>#include &lt;stdio.h><br><br>void erhoehe(int x) {<br>    x = x + 1;<br>}<br><br>int main() {<br>    int a = 5;<br>    erhoehe(a);<br>    printf("%d\n", a);<br>    return 0;<br>}</pre> |
| *Simpler:* Arkadaşına ödevinin fotokopisini verirsin; o fotokopiye ne yazarsa yazsın, senin defterin değişmez. | *Simpler:* Du gibst einer Freundin eine Fotokopie deiner Hausaufgabe; was sie auch auf die Kopie schreibt, dein Heft ändert sich nicht. |

### 6. İki katı değil → Nicht das Doppelte

| Türkçe | Deutsch |
|---|---|
| `kare(5)` 25 yerine 10 veriyor. Hatalı satırı bul. | `quadrat(5)` liefert 10 statt 25. Finde die falsche Zeile. |
| *Spot the bug:* line 4 — `n * 2` sayının iki katıdır. Kare için sayıyı kendisiyle çarp: `n * n`.<br>line 8: Çağrı doğru: `kare`'ye 5 gönderiliyor.<pre>#include &lt;stdio.h><br><br>int kare(int n) {<br>    return n * 2;<br>}<br><br>int main() {<br>    printf("%d\n", kare(5));<br>    return 0;<br>}</pre> | *Spot the bug:* line 4 — `n * 2` ist das Doppelte der Zahl. Für das Quadrat multipliziere die Zahl mit sich selbst: `n * n`.<br>line 8: Der Aufruf ist richtig: `quadrat` bekommt 5.<pre>#include &lt;stdio.h><br><br>int quadrat(int n) {<br>    return n * 2;<br>}<br><br>int main() {<br>    printf("%d\n", quadrat(5));<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `mutlak` fonksiyonu bir sayının mutlak değerini döndürsün. `mutlak(-7)` için çıktı 7 olmalı.<br>Expected: `7`<pre>#include &lt;stdio.h><br><br>int mutlak(int n) {<br>    return n;<br>}<br><br>int main() {<br>    printf("%d\n", mutlak(-7));<br>    return 0;<br>}</pre> | *Challenge:* Die Funktion `betrag` soll den Betrag einer Zahl zurückgeben. Für `betrag(-7)` soll 7 herauskommen.<br>Expected: `7`<pre>#include &lt;stdio.h><br><br>int betrag(int n) {<br>    return n;<br>}<br><br>int main() {<br>    printf("%d\n", betrag(-7));<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Dönüş tipi, ad, parametreler, gövde.<br>- `main`'den sonra tanımlanan fonksiyon için önce prototip yaz.<br>- Parametreler kopyadır: fonksiyon içindeki değişiklik çağıranın değişkenini değiştirmez.<br>- `return` fonksiyonu hemen bitirir. | - Rückgabetyp, Name, Parameter, Rumpf.<br>- Für eine Funktion, die nach `main` definiert wird, schreib vorher einen Prototyp.<br>- Parameter sind Kopien: Änderungen in der Funktion ändern die Variable des Aufrufers nicht.<br>- `return` beendet die Funktion sofort. |

---

## ch3-t3 · C Fonksiyon Türleri

### 1. Dört tür → Vier Arten

| Türkçe | Deutsch |
|---|---|
| Fonksiyonlar, bir şey alıp almadıklarına ve bir şey döndürüp döndürmediklerine göre dört türlüdür:<br><br>- Almaz, döndürmez: `void cizgi()`<br>- Alır, döndürmez: `void yaz(int n)`<br>- Almaz, döndürür: `int sansliSayi()`<br>- Alır, döndürür: `int us(int taban, int kuvvet)` | Je nachdem, ob sie etwas bekommen und ob sie etwas zurückgeben, gibt es vier Arten von Funktionen:<br><br>- Bekommt nichts, gibt nichts zurück: `void linie()`<br>- Bekommt etwas, gibt nichts zurück: `void zeige(int n)`<br>- Bekommt nichts, gibt etwas zurück: `int glueckszahl()`<br>- Bekommt und gibt zurück: `int potenz(int basis, int exponent)` |

### 2. Hepsi bir arada → Alle zusammen

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>void cizgi() {<br>    printf("----------\n");<br>}<br><br>void yaz(int n) {<br>    printf("Sayi: %d\n", n);<br>}<br><br>int sansliSayi() {<br>    return 7;<br>}<br><br>int main() {<br>    cizgi();<br>    yaz(sansliSayi());<br>    cizgi();<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>void linie() {<br>    printf("----------\n");<br>}<br><br>void zeige(int n) {<br>    printf("Zahl: %d\n", n);<br>}<br><br>int glueckszahl() {<br>    return 7;<br>}<br><br>int main() {<br>    linie();<br>    zeige(glueckszahl());<br>    linie();<br>    return 0;<br>}</pre> |

### 3. Üs alma → Potenzieren

| Türkçe | Deutsch |
|---|---|
| Bir döngüyle üs alan bir fonksiyon. `us(3, 2)` çağrısını adım adım izle. | Eine Funktion, die mit einer Schleife potenziert. Verfolge den Aufruf `potenz(3, 2)` Schritt für Schritt. |
| *Step through:* 1) `us(3, 2)` çağrılıyor.<br>2) `taban` 3, `kuvvet` 2. `sonuc` 1 ile başlar.<br>3) 1. tur: sonuc = 1 * 3.<br>4) 2. tur: sonuc = 3 * 3.<br>5) `i` 2 oldu; 2 < 2 yanlış. `sonuc` döndürülüyor.<br>6) `us` 9 döndürdü; `printf` yazdı.<pre>#include &lt;stdio.h><br><br>int us(int taban, int kuvvet) {<br>    int sonuc = 1;<br>    for (int i = 0; i &lt; kuvvet; i++) {<br>        sonuc *= taban;<br>    }<br>    return sonuc;<br>}<br><br>int main() {<br>    printf("%d\n", us(3, 2));<br>    return 0;<br>}</pre> | *Step through:* 1) `potenz(3, 2)` wird aufgerufen.<br>2) `basis` ist 3, `exponent` ist 2. `ergebnis` beginnt bei 1.<br>3) Runde 1: ergebnis = 1 * 3.<br>4) Runde 2: ergebnis = 3 * 3.<br>5) `i` wurde 2; 2 < 2 ist falsch. `ergebnis` wird zurückgegeben.<br>6) `potenz` hat 9 zurückgegeben; `printf` hat es ausgegeben.<pre>#include &lt;stdio.h><br><br>int potenz(int basis, int exponent) {<br>    int ergebnis = 1;<br>    for (int i = 0; i &lt; exponent; i++) {<br>        ergebnis *= basis;<br>    }<br>    return ergebnis;<br>}<br><br>int main() {<br>    printf("%d\n", potenz(3, 2));<br>    return 0;<br>}</pre> |

### 4. Hangi tür? → Welche Art?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* Bir sayı alıp ekrana o kadar yıldız çizen fonksiyon hangi türdür?<br>✅ Alır, döndürmez: `void yildiz(int n)` — Evet: bir sayı alıyor, işi ekrana çizmek; geri bir değer vermesi gerekmiyor.<br>◻️ Almaz, döndürür: `int yildiz()` — Kaç yıldız çizeceğini bilmesi için bir sayı alması gerekir.<br>◻️ Alır, döndürür: `int yildiz(int n)` — Olabilir ama gereksiz: çizim için bir sonuç döndürmesi gerekmiyor. | *Quiz:* Eine Funktion bekommt eine Zahl und zeichnet so viele Sterne auf den Bildschirm. Welche Art ist das?<br>✅ Bekommt etwas, gibt nichts zurück: `void sterne(int n)` — Ja: Sie bekommt eine Zahl, ihre Aufgabe ist das Zeichnen; sie muss keinen Wert zurückgeben.<br>◻️ Bekommt nichts, gibt etwas zurück: `int sterne()` — Sie braucht eine Zahl, um zu wissen, wie viele Sterne sie zeichnen soll.<br>◻️ Bekommt und gibt zurück: `int sterne(int n)` — Möglich, aber unnötig: Zum Zeichnen muss sie kein Ergebnis zurückgeben. |

### 5. Bölüm küsuratı → Die verlorenen Kommastellen

| Türkçe | Deutsch |
|---|---|
| *Predict:* `3`<br>Options: 3 · 3.5 · 4<pre>#include &lt;stdio.h><br><br>int yariyaBol(int n) {<br>    return n / 2;<br>}<br><br>void yaz(int n) {<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    yaz(yariyaBol(7));<br>    return 0;<br>}</pre> | *Predict:* `3`<br>Options: 3 · 3.5 · 4<pre>#include &lt;stdio.h><br><br>int haelfte(int n) {<br>    return n / 2;<br>}<br><br>void zeige(int n) {<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    zeige(haelfte(7));<br>    return 0;<br>}</pre> |

### 6. Tipleri yaz → Die Typen eintragen

| Türkçe | Deutsch |
|---|---|
| İki fonksiyonun dönüş tiplerini yaz. Doğru olunca program 7 yazar. | Trage die Rückgabetypen der beiden Funktionen ein. Wenn sie stimmen, gibt das Programm 7 aus. |
| *Fill the gap:* `int`, `void`<br>Hints: `topla` bir tam sayı döndürüyor. · `yazdir` yalnızca yazıyor, bir şey döndürmüyor.<pre>#include &lt;stdio.h><br><br>___ topla(int a, int b) {<br>    return a + b;<br>}<br><br>___ yazdir(int n) {<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    yazdir(topla(2, 5));<br>    return 0;<br>}</pre> | *Fill the gap:* `int`, `void`<br>Hints: `summe` gibt eine ganze Zahl zurück. · `gibAus` gibt nur etwas aus; es gibt nichts zurück.<pre>#include &lt;stdio.h><br><br>___ summe(int a, int b) {<br>    return a + b;<br>}<br><br>___ gibAus(int n) {<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    gibAus(summe(2, 5));<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `ortalama(4, 7)` ondalıklı sonucu döndürsün: çıktı 5.50 olmalı. (İpucu: tam sayı bölmesi.)<br>Expected: `5.50`<pre>#include &lt;stdio.h><br><br>double ortalama(int a, int b) {<br>    return (a + b) / 2;<br>}<br><br>int main() {<br>    printf("%.2f\n", ortalama(4, 7));<br>    return 0;<br>}</pre> | *Challenge:* `schnitt(4, 7)` soll das Ergebnis mit Kommastellen zurückgeben: Die Ausgabe soll 5.50 sein. (Tipp: Ganzzahldivision.)<br>Expected: `5.50`<pre>#include &lt;stdio.h><br><br>double schnitt(int a, int b) {<br>    return (a + b) / 2;<br>}<br><br>int main() {<br>    printf("%.2f\n", schnitt(4, 7));<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Fonksiyon bir şey alabilir (parametre) ve bir şey döndürebilir (`return`).<br>- Döndürmeyenin tipi `void`'dur.<br>- Ondalıklı sonuç döndürmek için `double` kullan ve tam sayı bölmesine dikkat et. | - Eine Funktion kann etwas bekommen (Parameter) und etwas zurückgeben (`return`).<br>- Eine Funktion, die nichts zurückgibt, hat den Typ `void`.<br>- Für ein Ergebnis mit Kommastellen nimm `double` und achte auf die Ganzzahldivision. |

---

## ch3-t4 · C Özyineleme

### 1. Kendini çağıran fonksiyon → Eine Funktion, die sich selbst aufruft

| Türkçe | Deutsch |
|---|---|
| Bir fonksiyon kendini çağırabilir: buna **özyineleme** denir. Her çağrı problemi biraz küçültür. Sonunda bir **durma koşulu** gelir ve çağrılar geri döner.<br><br>```c<br>int topla(int n) {<br>    if (n == 0) {<br>        return 0;      // durma koşulu<br>    }<br>    return n + topla(n - 1);<br>}<br>``` | Eine Funktion kann sich selbst aufrufen: Das nennt man **Rekursion**. Jeder Aufruf macht das Problem ein bisschen kleiner. Schließlich ist eine **Abbruchbedingung** erreicht, und die Aufrufe kehren zurück.<br><br>```c<br>int summe(int n) {<br>    if (n == 0) {<br>        return 0;      // Abbruchbedingung<br>    }<br>    return n + summe(n - 1);<br>}<br>``` |
| *Simpler:* Matruşka bebekleri gibi: her bebeğin içinde daha küçük bir bebek var; en küçüğe gelince açmayı bırakırsın. | *Simpler:* Wie Matroschka-Puppen: In jeder Puppe steckt eine kleinere; bei der kleinsten hörst du auf zu öffnen. |

### 2. Geri sayım → Countdown

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>void geriSay(int n) {<br>    if (n == 0) {<br>        printf("Kalkis!\n");<br>        return;<br>    }<br>    printf("%d\n", n);<br>    geriSay(n - 1);<br>}<br><br>int main() {<br>    geriSay(3);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>void countdown(int n) {<br>    if (n == 0) {<br>        printf("Start!\n");<br>        return;<br>    }<br>    printf("%d\n", n);<br>    countdown(n - 1);<br>}<br><br>int main() {<br>    countdown(3);<br>    return 0;<br>}</pre> |

### 3. Çağrı yığını → Der Aufrufstapel

| Türkçe | Deutsch |
|---|---|
| Her çağrı yığına yeni bir kopya ekler ve bir sonrakini bekler. Durma koşuluna gelince kopyalar sırayla geri döner. | Jeder Aufruf legt eine neue Kopie auf den Stapel und wartet auf die nächste. Ist die Abbruchbedingung erreicht, kehren die Kopien der Reihe nach zurück. |
| *Step through:* 1) `topla(3)` çağrılıyor.<br>2) n = 3: 3 == 0 yanlış.<br>3) 3 + topla(2) hesaplanacak: önce `topla(2)` çağrılır; bu kopya bekler.<br>4) Yeni bir kopya: n = 2.<br>5) 2 + topla(1): bir kopya daha.<br>6) n = 1.<br>7) 1 + topla(0).<br>8) n = 0: durma koşulu doğru.<br>9) 0 döndürülür; artık çağrılar geri dönmeye başlar.<br>10) 1 + 0 = 1 döndürülür.<br>11) 2 + 1 = 3 döndürülür.<br>12) 3 + 3 = 6 döndürülür.<br>13) `topla(3)` 6 döndürdü.<pre>#include &lt;stdio.h><br><br>int topla(int n) {<br>    if (n == 0) {<br>        return 0;<br>    }<br>    return n + topla(n - 1);<br>}<br><br>int main() {<br>    printf("%d\n", topla(3));<br>    return 0;<br>}</pre> | *Step through:* 1) `summe(3)` wird aufgerufen.<br>2) n = 3: 3 == 0 ist falsch.<br>3) 3 + summe(2) muss berechnet werden: Zuerst wird `summe(2)` aufgerufen; diese Kopie wartet.<br>4) Eine neue Kopie: n = 2.<br>5) 2 + summe(1): noch eine Kopie.<br>6) n = 1.<br>7) 1 + summe(0).<br>8) n = 0: Die Abbruchbedingung ist wahr.<br>9) 0 wird zurückgegeben; jetzt beginnen die Aufrufe zurückzukehren.<br>10) 1 + 0 = 1 wird zurückgegeben.<br>11) 2 + 1 = 3 wird zurückgegeben.<br>12) 3 + 3 = 6 wird zurückgegeben.<br>13) `summe(3)` hat 6 zurückgegeben.<pre>#include &lt;stdio.h><br><br>int summe(int n) {<br>    if (n == 0) {<br>        return 0;<br>    }<br>    return n + summe(n - 1);<br>}<br><br>int main() {<br>    printf("%d\n", summe(3));<br>    return 0;<br>}</pre> |

### 4. Ne yazılır? → Was wird ausgegeben?

| Türkçe | Deutsch |
|---|---|
| *Predict:* `1<br>2<br>3`<br>Options: 3<br>2<br>1 · 1<br>2<br>3 · 3<pre>#include &lt;stdio.h><br><br>void yaz(int n) {<br>    if (n == 0) {<br>        return;<br>    }<br>    yaz(n - 1);<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    yaz(3);<br>    return 0;<br>}</pre> | *Predict:* `1<br>2<br>3`<br>Options: 3<br>2<br>1 · 1<br>2<br>3 · 3<pre>#include &lt;stdio.h><br><br>void zeige(int n) {<br>    if (n == 0) {<br>        return;<br>    }<br>    zeige(n - 1);<br>    printf("%d\n", n);<br>}<br><br>int main() {<br>    zeige(3);<br>    return 0;<br>}</pre> |
| *Simpler:* `printf` çağrıdan **sonra** geliyor: önce en derindeki çağrı (n = 1) yazar, sonra geri dönerken diğerleri. | *Simpler:* Das `printf` kommt **nach** dem Aufruf: Zuerst gibt der tiefste Aufruf (n = 1) aus, dann die anderen beim Zurückkehren. |

### 5. Durmayan çağrı → Ein Aufruf ohne Ende

| Türkçe | Deutsch |
|---|---|
| Bu program hiç bitmiyor (ya da çöküyor). Hatalı satırı bul. | Dieses Programm endet nie (oder es stürzt ab). Finde die falsche Zeile. |
| *Spot the bug:* line 4 — Durma koşulu yok: `topla` kendini sonsuza kadar çağırır. Bu satırdan önce `if (n == 0) { return 0; }` gerekir.<br>line 8: Çağrı doğru; sorun fonksiyonun içinde.<pre>#include &lt;stdio.h><br><br>int topla(int n) {<br>    return n + topla(n - 1);<br>}<br><br>int main() {<br>    printf("%d\n", topla(3));<br>    return 0;<br>}</pre> | *Spot the bug:* line 4 — Es gibt keine Abbruchbedingung: `summe` ruft sich endlos selbst auf. Vor dieser Zeile fehlt `if (n == 0) { return 0; }`.<br>line 8: Der Aufruf ist richtig; das Problem steckt in der Funktion.<pre>#include &lt;stdio.h><br><br>int summe(int n) {<br>    return n + summe(n - 1);<br>}<br><br>int main() {<br>    printf("%d\n", summe(3));<br>    return 0;<br>}</pre> |

### 6. Olmazsa olmaz → Unverzichtbar

| Türkçe | Deutsch |
|---|---|
| *Quiz:* Her özyinelemeli fonksiyonda mutlaka ne olmalı?<br>✅ Kendini çağırmadan döndüğü bir durma koşulu — Evet: yoksa çağrılar hiç bitmez ve program çöker.<br>◻️ Bir döngü — Özyineleme döngünün yerini tutar; ayrıca döngü gerekmez.<br>◻️ Global bir değişken — Gerekmez: her çağrının kendi parametreleri vardır. | *Quiz:* Was muss jede rekursive Funktion unbedingt haben?<br>✅ Eine Abbruchbedingung, bei der sie zurückkehrt, ohne sich selbst aufzurufen — Ja: Sonst enden die Aufrufe nie, und das Programm stürzt ab.<br>◻️ Eine Schleife — Rekursion ersetzt die Schleife; eine zusätzliche Schleife ist nicht nötig.<br>◻️ Eine globale Variable — Nicht nötig: Jeder Aufruf hat seine eigenen Parameter. |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `us(taban, kuvvet)` özyinelemeyle üs alsın: `us(2, 10)` için çıktı 1024 olmalı.<br>Expected: `1024`<pre>#include &lt;stdio.h><br><br>int us(int taban, int kuvvet) {<br>    if (kuvvet == 0) {<br>        return 1;<br>    }<br>    return taban + us(taban, kuvvet - 1);<br>}<br><br>int main() {<br>    printf("%d\n", us(2, 10));<br>    return 0;<br>}</pre> | *Challenge:* `potenz(basis, exponent)` soll die Potenz rekursiv berechnen: Für `potenz(2, 10)` soll 1024 herauskommen.<br>Expected: `1024`<pre>#include &lt;stdio.h><br><br>int potenz(int basis, int exponent) {<br>    if (exponent == 0) {<br>        return 1;<br>    }<br>    return basis + potenz(basis, exponent - 1);<br>}<br><br>int main() {<br>    printf("%d\n", potenz(2, 10));<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Özyineleme: fonksiyon kendini daha küçük bir problemle çağırır.<br>- Durma koşulu şart.<br>- Her çağrı yığına kendi kopyasıyla eklenir; dönüşler ters sırada olur. | - Rekursion: Eine Funktion ruft sich selbst mit einem kleineren Problem auf.<br>- Eine Abbruchbedingung ist Pflicht.<br>- Jeder Aufruf kommt mit einer eigenen Kopie auf den Stapel; zurückgekehrt wird in umgekehrter Reihenfolge. |
| *In your own words:* Özyinelemede durma koşulu neden gerekli? Bir örnekle anlat. | *In your own words:* Warum braucht Rekursion eine Abbruchbedingung? Erkläre es an einem Beispiel. |

---

## ch3-t5 · C Depolama Sınıfı

### 1. Değişken nerede yaşar? → Wo lebt eine Variable?

| Türkçe | Deutsch |
|---|---|
| Bir değişken tanımlandığı [[block\|bloğun]] içinde yaşar:<br><br>- **Yerel** değişken: bir fonksiyonun ya da bloğun içinde. Blok bitince silinir.<br>- **Global** değişken: tüm fonksiyonların dışında. Program boyunca yaşar ve her yerden görülür.<br><br>C'de dört depolama sınıfı vardır: `auto` (yerellerin varsayılanı), `static`, `extern` ve `register`. | Eine Variable lebt in dem [[block\|Block]], in dem sie deklariert wurde:<br><br>- **Lokale** Variable: in einer Funktion oder einem Block. Sie wird gelöscht, wenn der Block endet.<br>- **Globale** Variable: außerhalb aller Funktionen. Sie lebt, solange das Programm läuft, und ist überall sichtbar.<br><br>C hat vier Speicherklassen: `auto` (Standard für lokale Variablen), `static`, `extern` und `register`. |

### 2. Yerel ve global → Lokal und global

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int sayac = 0;<br><br>void artir() {<br>    sayac++;<br>}<br><br>int main() {<br>    artir();<br>    artir();<br>    printf("%d\n", sayac);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int zaehler = 0;<br><br>void erhoehe() {<br>    zaehler++;<br>}<br><br>int main() {<br>    erhoehe();<br>    erhoehe();<br>    printf("%d\n", zaehler);<br>    return 0;<br>}</pre> |
| `sayac` global olduğu için `artir` onu değiştirebiliyor. Global değişkenleri az kullan: kimin değiştirdiğini izlemek zorlaşır. | Weil `zaehler` global ist, kann `erhoehe` sie ändern. Verwende globale Variablen sparsam: Es wird schwer nachzuverfolgen, wer sie ändert. |

### 3. static: hatırlayan yerel → static: eine lokale Variable mit Gedächtnis

| Türkçe | Deutsch |
|---|---|
| `static` yerel bir değişken yalnızca bir kez oluşturulur ve çağrılar arasında değerini korur. | Eine lokale `static`-Variable wird nur einmal angelegt und behält ihren Wert zwischen den Aufrufen. |
| *Step through:* 1) `say()` ilk kez çağrılıyor.<br>2) `static int kez = 0;` yalnızca bir kez çalışır; şimdi `kez` 1.<br>3) line 6<br>4) `say()` bitti ama `kez` silinmedi; ikinci kez çağrılıyor.<br>5) `kez` yeniden 0 olmadı: 1'den 2'ye çıktı.<br>6) line 6<br>7) line 12<pre>#include &lt;stdio.h><br><br>void say() {<br>    static int kez = 0;<br>    kez++;<br>    printf("%d. kez\n", kez);<br>}<br><br>int main() {<br>    say();<br>    say();<br>    return 0;<br>}</pre> | *Step through:* 1) `zaehle()` wird zum ersten Mal aufgerufen.<br>2) `static int mal = 0;` läuft nur einmal; jetzt ist `mal` 1.<br>3) line 6<br>4) `zaehle()` ist fertig, aber `mal` wurde nicht gelöscht; es wird ein zweites Mal aufgerufen.<br>5) `mal` wurde nicht wieder 0: Es ging von 1 auf 2.<br>6) line 6<br>7) line 12<pre>#include &lt;stdio.h><br><br>void zaehle() {<br>    static int mal = 0;<br>    mal++;<br>    printf("Aufruf %d\n", mal);<br>}<br><br>int main() {<br>    zaehle();<br>    zaehle();<br>    return 0;<br>}</pre> |

### 4. static mi değil mi? → static oder nicht?

| Türkçe | Deutsch |
|---|---|
| *Predict:* `1 1 1 1 2 3`<br>Options: 1 1 1 1 2 3 · 1 2 3 1 2 3 · 1 1 1 1 1 1<pre>#include &lt;stdio.h><br><br>void a() {<br>    int x = 0;<br>    x++;<br>    printf("%d ", x);<br>}<br><br>void b() {<br>    static int y = 0;<br>    y++;<br>    printf("%d ", y);<br>}<br><br>int main() {<br>    a();<br>    a();<br>    a();<br>    b();<br>    b();<br>    b();<br>    printf("\n");<br>    return 0;<br>}</pre> | *Predict:* `1 1 1 1 2 3`<br>Options: 1 1 1 1 2 3 · 1 2 3 1 2 3 · 1 1 1 1 1 1<pre>#include &lt;stdio.h><br><br>void a() {<br>    int x = 0;<br>    x++;<br>    printf("%d ", x);<br>}<br><br>void b() {<br>    static int y = 0;<br>    y++;<br>    printf("%d ", y);<br>}<br><br>int main() {<br>    a();<br>    a();<br>    a();<br>    b();<br>    b();<br>    b();<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 5. Bloğun dışında → Außerhalb des Blocks

| Türkçe | Deutsch |
|---|---|
| Bu program derlenmiyor. Hatalı satırı bul. | Dieses Programm lässt sich nicht kompilieren. Finde die falsche Zeile. |
| *Spot the bug:* line 8 — `sonuc` `if` bloğunun içinde tanımlandı ve blok bitince silindi. Dışarıda kullanmak için bloktan önce tanımla.<br>line 6: Burada `sonuc` tanımlanıyor; sorun onu nerede kullandığın.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int puan = 80;<br>    if (puan > 50) {<br>        int sonuc = 1;<br>    }<br>    printf("%d\n", sonuc);<br>    return 0;<br>}</pre> | *Spot the bug:* line 8 — `ergebnis` wurde im `if`-Block deklariert und am Ende des Blocks gelöscht. Um es außerhalb zu benutzen, deklariere es vor dem Block.<br>line 6: Hier wird `ergebnis` deklariert; das Problem ist, wo du es benutzt.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int punkte = 80;<br>    if (punkte > 50) {<br>        int ergebnis = 1;<br>    }<br>    printf("%d\n", ergebnis);<br>    return 0;<br>}</pre> |

### 6. Aynı ad → Derselbe Name

| Türkçe | Deutsch |
|---|---|
| *Quiz:* Global bir `x` varken bir fonksiyonun içinde `int x = 3;` tanımlarsan, o fonksiyonda `x` hangisidir?<br>✅ Yerel olan (3); global `x`'i gölgeler — Evet: en yakın tanım kazanır. Global `x` değişmeden kalır.<br>◻️ Global olan — İçeride aynı adla yeni bir değişken tanımlayınca o kullanılır.<br>◻️ Derleyici hata verir — Hata vermez ama kafa karıştırır; farklı adlar seçmek iyi bir alışkanlık. | *Quiz:* Es gibt ein globales `x`, und du deklarierst in einer Funktion `int x = 3;`. Welches `x` gilt in dieser Funktion?<br>✅ Das lokale (3); es verdeckt das globale `x` — Ja: Die nächstgelegene Deklaration gewinnt. Das globale `x` bleibt unverändert.<br>◻️ Das globale — Sobald du innen eine neue Variable mit demselben Namen deklarierst, wird diese benutzt.<br>◻️ Der Compiler meldet einen Fehler — Er meldet keinen Fehler, aber es verwirrt; unterschiedliche Namen sind eine gute Gewohnheit. |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* Her çağrıda bir sonraki bilet numarasını döndüren `bilet()` yaz: üç çağrı 1, 2, 3 yazsın.<br>Expected: `1<br>2<br>3`<pre>#include &lt;stdio.h><br><br>int bilet() {<br>    int no = 0;<br>    no++;<br>    return no;<br>}<br><br>int main() {<br>    printf("%d\n", bilet());<br>    printf("%d\n", bilet());<br>    printf("%d\n", bilet());<br>    return 0;<br>}</pre> | *Challenge:* Schreibe `ticket()` so, dass es bei jedem Aufruf die nächste Ticketnummer zurückgibt: Drei Aufrufe sollen 1, 2, 3 ausgeben.<br>Expected: `1<br>2<br>3`<pre>#include &lt;stdio.h><br><br>int ticket() {<br>    int nr = 0;<br>    nr++;<br>    return nr;<br>}<br><br>int main() {<br>    printf("%d\n", ticket());<br>    printf("%d\n", ticket());<br>    printf("%d\n", ticket());<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Yerel değişken bloğunda yaşar; blok bitince silinir.<br>- Global değişken her yerden görülür; az kullan.<br>- `static` yerel, çağrılar arasında değerini korur.<br>- `extern` başka dosyadaki bir globali bildirir; `register` bugün pek kullanılmaz. | - Eine lokale Variable lebt in ihrem Block; sie wird gelöscht, wenn der Block endet.<br>- Eine globale Variable ist überall sichtbar; verwende sie sparsam.<br>- Eine lokale `static`-Variable behält ihren Wert zwischen den Aufrufen.<br>- `extern` deklariert eine globale Variable aus einer anderen Datei; `register` wird heute kaum benutzt. |

---

## ch3-t6 · C Fonksiyon Örnekleri

### 1. Küçük parçalar → Kleine Teile

| Türkçe | Deutsch |
|---|---|
| İyi bir fonksiyon tek bir iş yapar ve adı o işi söyler: `asalMi`, `ortalama`, `buyukHarf`. Böylece `main` bir hikâye gibi okunur. | Eine gute Funktion erledigt eine Aufgabe, und ihr Name sagt, welche: `istPrim`, `schnitt`, `inGross`. So liest sich `main` wie eine Geschichte. |

### 2. Asal sayılar → Primzahlen

| Türkçe | Deutsch |
|---|---|
| `asalMi` 1 (doğru) ya da 0 (yanlış) döndürür. `main` onu bir döngüde kullanıyor: | `istPrim` gibt 1 (wahr) oder 0 (falsch) zurück. `main` benutzt sie in einer Schleife: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int asalMi(int n) {<br>    if (n &lt; 2) {<br>        return 0;<br>    }<br>    for (int i = 2; i * i &lt;= n; i++) {<br>        if (n % i == 0) {<br>            return 0;<br>        }<br>    }<br>    return 1;<br>}<br><br>int main() {<br>    for (int n = 2; n &lt;= 20; n++) {<br>        if (asalMi(n)) {<br>            printf("%d ", n);<br>        }<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int istPrim(int n) {<br>    if (n &lt; 2) {<br>        return 0;<br>    }<br>    for (int i = 2; i * i &lt;= n; i++) {<br>        if (n % i == 0) {<br>            return 0;<br>        }<br>    }<br>    return 1;<br>}<br><br>int main() {<br>    for (int n = 2; n &lt;= 20; n++) {<br>        if (istPrim(n)) {<br>            printf("%d ", n);<br>        }<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 3. asalMi(9) adım adım → istPrim(9) Schritt für Schritt

| Türkçe | Deutsch |
|---|---|
| `i * i <= n` yeterli: 9'un bir böleni varsa 3'ten büyük olmayan bir böleni de vardır. | `i * i <= n` reicht: Hat 9 einen Teiler, dann auch einen, der nicht größer als 3 ist. |
| *Step through:* 1) `asalMi(9)` çağrılıyor.<br>2) 9 < 2 yanlış.<br>3) i = 2: 2 * 2 = 4 <= 9 doğru.<br>4) 9 % 2 = 1: bölünmüyor.<br>5) i = 3: 3 * 3 = 9 <= 9 doğru.<br>6) 9 % 3 = 0: bölünüyor!<br>7) Asal değil: 0 döndürülür, döngü de biter.<br>8) line 16<pre>#include &lt;stdio.h><br><br>int asalMi(int n) {<br>    if (n &lt; 2) {<br>        return 0;<br>    }<br>    for (int i = 2; i * i &lt;= n; i++) {<br>        if (n % i == 0) {<br>            return 0;<br>        }<br>    }<br>    return 1;<br>}<br><br>int main() {<br>    printf("%d\n", asalMi(9));<br>    return 0;<br>}</pre> | *Step through:* 1) `istPrim(9)` wird aufgerufen.<br>2) 9 < 2 ist falsch.<br>3) i = 2: 2 * 2 = 4 <= 9 ist wahr.<br>4) 9 % 2 = 1: nicht teilbar.<br>5) i = 3: 3 * 3 = 9 <= 9 ist wahr.<br>6) 9 % 3 = 0: teilbar!<br>7) Keine Primzahl: 0 wird zurückgegeben, und auch die Schleife endet.<br>8) line 16<pre>#include &lt;stdio.h><br><br>int istPrim(int n) {<br>    if (n &lt; 2) {<br>        return 0;<br>    }<br>    for (int i = 2; i * i &lt;= n; i++) {<br>        if (n % i == 0) {<br>            return 0;<br>        }<br>    }<br>    return 1;<br>}<br><br>int main() {<br>    printf("%d\n", istPrim(9));<br>    return 0;<br>}</pre> |

### 4. Fonksiyonu kur → Die Funktion aufbauen

| Türkçe | Deutsch |
|---|---|
| İki sayının büyüğünü döndüren fonksiyonu ve onu kullanan `main`'i kur. Girinti de önemli. | Baue die Funktion, die die größere von zwei Zahlen zurückgibt, und das `main`, das sie benutzt. Auch die Einrückung zählt. |
| *Put the lines in order:*<pre>#include &lt;stdio.h><br>int buyuk(int a, int b) {<br>    if (a > b) {<br>        return a;<br>    }<br>    return b;<br>}<br>int main() {<br>    printf("%d\n", buyuk(3, 8));<br>    return 0;<br>}</pre> | *Put the lines in order:*<pre>#include &lt;stdio.h><br>int groesser(int a, int b) {<br>    if (a > b) {<br>        return a;<br>    }<br>    return b;<br>}<br>int main() {<br>    printf("%d\n", groesser(3, 8));<br>    return 0;<br>}</pre> |

### 5. Su ihtiyacı → Wie viel Wasser?

| Türkçe | Deutsch |
|---|---|
| `double` alan ve `double` döndüren bir fonksiyon. Bu program ne yazar? | Eine Funktion, die ein `double` bekommt und ein `double` zurückgibt. Was gibt dieses Programm aus? |
| *Predict:* `2.10`<br>Options: 2.10 · 2 · 21.00<pre>#include &lt;stdio.h><br><br>double suIhtiyaci(double kilo) {<br>    return kilo * 0.035;<br>}<br><br>int main() {<br>    printf("%.2f\n", suIhtiyaci(60));<br>    return 0;<br>}</pre> | *Predict:* `2.10`<br>Options: 2.10 · 2 · 21.00<pre>#include &lt;stdio.h><br><br>double wasserbedarf(double kg) {<br>    return kg * 0.035;<br>}<br><br>int main() {<br>    printf("%.2f\n", wasserbedarf(60));<br>    return 0;<br>}</pre> |

### 6. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `basamakSayisi(4721)` 4 döndürsün: sayıyı 10'a bölerek basamakları say.<br>Expected: `4`<pre>#include &lt;stdio.h><br><br>int basamakSayisi(int n) {<br>    int sayac = 0;<br>    while (n > 0) {<br>        n = n / 10;<br>    }<br>    return sayac;<br>}<br><br>int main() {<br>    printf("%d\n", basamakSayisi(4721));<br>    return 0;<br>}</pre> | *Challenge:* `stellen(4721)` soll 4 zurückgeben: Zähle die Stellen, indem du die Zahl durch 10 teilst.<br>Expected: `4`<pre>#include &lt;stdio.h><br><br>int stellen(int n) {<br>    int zaehler = 0;<br>    while (n > 0) {<br>        n = n / 10;<br>    }<br>    return zaehler;<br>}<br><br>int main() {<br>    printf("%d\n", stellen(4721));<br>    return 0;<br>}</pre> |

### 7. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Her fonksiyon tek bir iş yapsın; adı o işi söylesin.<br>- 1/0 döndüren fonksiyonlar `if` içinde doğrudan kullanılabilir.<br>- Önce küçük fonksiyonları yaz ve dene, sonra `main`'de birleştir. | - Jede Funktion soll eine Aufgabe erledigen, und ihr Name soll sie nennen.<br>- Funktionen, die 1/0 zurückgeben, kannst du direkt in einem `if` verwenden.<br>- Schreibe und teste zuerst die kleinen Funktionen, dann setze sie in `main` zusammen. |
| *In your own words:* Bir programı fonksiyonlara bölmek neden işe yarar? Kendi cümlenle anlat. | *In your own words:* Warum ist es nützlich, ein Programm in Funktionen aufzuteilen? Erkläre es in deinen eigenen Worten. |

---

## ch4-t1 · Diziler

### 1. Aynı tipten birçok değer → Viele Werte desselben Typs

| Türkçe | Deutsch |
|---|---|
| Bir [[array\|dizi]], aynı tipten değerleri yan yana tutar. Her elemana bir [[index\|indisle]] ulaşırsın ve indis **0'dan** başlar:<br><br>```c<br>int notlar[5] = {70, 85, 90, 60, 75};<br>printf("%d\n", notlar[0]);   // 70<br>printf("%d\n", notlar[4]);   // 75<br>```<br><br>5 elemanlı bir dizinin son indisi 4'tür. | Ein [[array\|Array]] speichert Werte desselben Typs nebeneinander. Jedes Element erreichst du über einen [[index\|Index]], und der Index beginnt bei **0**:<br><br>```c<br>int noten[5] = {70, 85, 90, 60, 75};<br>printf("%d\n", noten[0]);   // 70<br>printf("%d\n", noten[4]);   // 75<br>```<br><br>Bei einem Array mit 5 Elementen ist der letzte Index 4. |
| *Simpler:* Dizi, numaralı dolaplar sırası gibidir. İlk dolabın numarası 0'dır. | *Simpler:* Ein Array ist wie eine Reihe nummerierter Schließfächer. Das erste Fach hat die Nummer 0. |

### 2. Hepsini yazdır → Alle ausgeben

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int notlar[5] = {70, 85, 90, 60, 75};<br>    for (int i = 0; i &lt; 5; i++) {<br>        printf("%d. not: %d\n", i, notlar[i]);<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int noten[5] = {70, 85, 90, 60, 75};<br>    for (int i = 0; i &lt; 5; i++) {<br>        printf("Note %d: %d\n", i, noten[i]);<br>    }<br>    return 0;<br>}</pre> |
| Döngünün `i`'si dizinin indisi olarak kullanılıyor. Bir not daha ekle (dizinin boyunu ve döngüyü de değiştirmeyi unutma). | Das `i` der Schleife dient als Index des Arrays. Füge noch eine Note hinzu (vergiss nicht, auch die Größe des Arrays und die Schleife anzupassen). |

### 3. Bellekte yan yana → Nebeneinander im Speicher

| Türkçe | Deutsch |
|---|---|
| Dizinin elemanları bellekte arka arkaya durur. `int` 4 bayt olduğu için her kutunun [[address\|adresi]] bir öncekinden 4 fazladır. | Die Elemente eines Arrays liegen im Speicher direkt hintereinander. Weil ein `int` 4 Bytes groß ist, ist die [[address\|Adresse]] jedes Kastens um 4 größer als die des vorigen. |
| *Step through:* 1) Üç kutu yan yana: `a[0]` 0x20'de, `a[1]` 0x24'te, `a[2]` 0x28'de.<br>2) Yalnızca `a[1]` değişti.<br>3) 10 + 25 = 35.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {10, 20, 30};<br>    a[1] = 25;<br>    printf("%d\n", a[0] + a[1]);<br>    return 0;<br>}</pre> | *Step through:* 1) Drei Kästen nebeneinander: `a[0]` bei 0x20, `a[1]` bei 0x24, `a[2]` bei 0x28.<br>2) Nur `a[1]` hat sich geändert.<br>3) 10 + 25 = 35.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {10, 20, 30};<br>    a[1] = 25;<br>    printf("%d\n", a[0] + a[1]);<br>    return 0;<br>}</pre> |

### 4. Hangi eleman? → Welches Element?

| Türkçe | Deutsch |
|---|---|
| *Predict:* `2`<br>Options: 8 · 2 · 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {5, 8, 2, 9};<br>    printf("%d\n", a[2]);<br>    return 0;<br>}</pre> | *Predict:* `2`<br>Options: 8 · 2 · 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {5, 8, 2, 9};<br>    printf("%d\n", a[2]);<br>    return 0;<br>}</pre> |

### 5. Kaç kez geçiyor? → Wie oft kommt sie vor?

| Türkçe | Deutsch |
|---|---|
| Bir dizide bir değeri aramak için her elemana bakarsın. Bu program 3'ün kaç kez geçtiğini sayıyor: | Um einen Wert in einem Array zu suchen, siehst du dir jedes Element an. Dieses Programm zählt, wie oft die 3 vorkommt: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayilar[6] = {3, 1, 3, 7, 3, 2};<br>    int kez = 0;<br>    for (int i = 0; i &lt; 6; i++) {<br>        if (sayilar[i] == 3) {<br>            kez++;<br>        }<br>    }<br>    printf("%d kez\n", kez);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int zahlen[6] = {3, 1, 3, 7, 3, 2};<br>    int mal = 0;<br>    for (int i = 0; i &lt; 6; i++) {<br>        if (zahlen[i] == 3) {<br>            mal++;<br>        }<br>    }<br>    printf("%d mal\n", mal);<br>    return 0;<br>}</pre> |

### 6. Bir fazla → Eins zu viel

| Türkçe | Deutsch |
|---|---|
| Bu program 5 elemanlı diziyi yazdırırken sonda tuhaf bir sayı da yazıyor. Hatalı satırı bul. | Beim Ausgeben eines Arrays mit 5 Elementen gibt dieses Programm am Ende noch eine seltsame Zahl aus. Finde die falsche Zeile. |
| *Spot the bug:* line 5 — İndisler 0'dan 4'e kadar. `i <= 5`, dizinin dışındaki `a[5]`'i de okur. `i < 5` olmalı.<br>line 4: Dizi doğru tanımlanmış: 5 eleman.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[5] = {1, 2, 3, 4, 5};<br>    for (int i = 0; i &lt;= 5; i++) {<br>        printf("%d\n", a[i]);<br>    }<br>    return 0;<br>}</pre> | *Spot the bug:* line 5 — Die Indizes gehen von 0 bis 4. `i <= 5` liest auch `a[5]`, das außerhalb des Arrays liegt. Es muss `i < 5` heißen.<br>line 4: Das Array ist richtig deklariert: 5 Elemente.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[5] = {1, 2, 3, 4, 5};<br>    for (int i = 0; i &lt;= 5; i++) {<br>        printf("%d\n", a[i]);<br>    }<br>    return 0;<br>}</pre> |

### 7. Toplamı bul → Die Summe finden

| Türkçe | Deutsch |
|---|---|
| Dizinin toplamını bulan programı tamamla. Doğru olunca 15 yazar. | Vervollständige das Programm, das die Elemente des Arrays addiert. Wenn es stimmt, gibt es 15 aus. |
| *Fill the gap:* `5`, `i`<br>Hints: Dizide kaç eleman var? · Her turda hangi indisteki elemanı eklemelisin?<pre>#include &lt;stdio.h><br><br>int main() {<br>    int sayilar[5] = {1, 2, 3, 4, 5};<br>    int toplam = 0;<br>    for (int i = 0; i &lt; ___; i++) {<br>        toplam += sayilar[___];<br>    }<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Fill the gap:* `5`, `i`<br>Hints: Wie viele Elemente hat das Array? · Welchen Index musst du in jeder Runde addieren?<pre>#include &lt;stdio.h><br><br>int main() {<br>    int zahlen[5] = {1, 2, 3, 4, 5};<br>    int summe = 0;<br>    for (int i = 0; i &lt; ___; i++) {<br>        summe += zahlen[___];<br>    }<br>    printf("%d\n", summe);<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* Diziyi sondan başa doğru yazdır: her sayı ayrı satırda.<br>Expected: `9<br>2<br>8<br>5`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {5, 8, 2, 9};<br>    for (int i = 0; i &lt; 4; i++) {<br>        printf("%d\n", a[i]);<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Gib das Array von hinten nach vorne aus, jede Zahl in einer eigenen Zeile.<br>Expected: `9<br>2<br>8<br>5`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {5, 8, 2, 9};<br>    for (int i = 0; i &lt; 4; i++) {<br>        printf("%d\n", a[i]);<br>    }<br>    return 0;<br>}</pre> |

### 9. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `tip ad[boyut] = {...};`<br>- İndis 0'dan başlar; son indis `boyut - 1`.<br>- Elemanlar bellekte yan yana durur.<br>- Dizinin dışına çıkmak (örneğin `a[5]`) hatadır ve derleyici seni durdurmaz. | - `typ name[groesse] = {...};`<br>- Der Index beginnt bei 0; der letzte Index ist `groesse - 1`.<br>- Die Elemente liegen im Speicher nebeneinander.<br>- Außerhalb des Arrays zu lesen (zum Beispiel `a[5]`) ist ein Fehler, und der Compiler hält dich nicht auf. |

---

## ch4-t2 · Çok Boyutlu Diziler

### 1. Satırlar ve sütunlar → Zeilen und Spalten

| Türkçe | Deutsch |
|---|---|
| İki boyutlu dizi bir tablo gibidir: `int t[2][3]` 2 satır ve 3 sütundur. `t[satır][sütun]` ile bir hücreye ulaşırsın.<br><br>```c<br>int t[2][3] = {<br>    {1, 2, 3},<br>    {4, 5, 6}<br>};<br>printf("%d\n", t[1][2]);   // 6<br>``` | Ein zweidimensionales Array ist wie eine Tabelle: `int t[2][3]` hat 2 Zeilen und 3 Spalten. Eine Zelle erreichst du mit `t[zeile][spalte]`.<br><br>```c<br>int t[2][3] = {<br>    {1, 2, 3},<br>    {4, 5, 6}<br>};<br>printf("%d\n", t[1][2]);   // 6<br>``` |

### 2. Tabloyu yazdır → Die Tabelle ausgeben

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int t[2][3] = {{1, 2, 3}, {4, 5, 6}};<br>    for (int i = 0; i &lt; 2; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            printf("%d ", t[i][j]);<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int t[2][3] = {{1, 2, 3}, {4, 5, 6}};<br>    for (int i = 0; i &lt; 2; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            printf("%d ", t[i][j]);<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> |
| Dıştaki döngü satırları, içteki döngü sütunları geziyor. | Die äußere Schleife geht durch die Zeilen, die innere durch die Spalten. |

### 3. Bellekte bir sıra → Eine Reihe im Speicher

| Türkçe | Deutsch |
|---|---|
| Bellekte tablo yoktur: satırlar arka arkaya dizilir. `t[1][0]`, 0'dan sayınca 3. kutudur. | Im Speicher gibt es keine Tabellen: Die Zeilen liegen hintereinander. Von 0 an gezählt ist `t[1][0]` der Kasten Nummer 3. |
| *Step through:* 1) Önce 0. satır (1, 2, 3), hemen ardından 1. satır (4, 5, 6).<br>2) `t[1][0]`: 1. satırın başı, yani 3. kutu.<br>3) `t[1][0]` + `t[0][2]` = 9 + 3.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int t[2][3] = {{1, 2, 3}, {4, 5, 6}};<br>    t[1][0] = 9;<br>    printf("%d\n", t[1][0] + t[0][2]);<br>    return 0;<br>}</pre> | *Step through:* 1) Zuerst Zeile 0 (1, 2, 3), direkt danach Zeile 1 (4, 5, 6).<br>2) `t[1][0]`: der Anfang von Zeile 1, also Kasten 3.<br>3) `t[1][0]` + `t[0][2]` = 9 + 3.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int t[2][3] = {{1, 2, 3}, {4, 5, 6}};<br>    t[1][0] = 9;<br>    printf("%d\n", t[1][0] + t[0][2]);<br>    return 0;<br>}</pre> |

### 4. Köşegen → Die Diagonale

| Türkçe | Deutsch |
|---|---|
| `m[i][i]`, satır ve sütun numarası aynı olan hücrelerdir: köşegen. Bu program ne yazar? | `m[i][i]` sind die Zellen, bei denen Zeilen- und Spaltennummer gleich sind: die Diagonale. Was gibt dieses Programm aus? |
| *Predict:* `15`<br>Options: 15 · 45 · 12<pre>#include &lt;stdio.h><br><br>int main() {<br>    int m[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};<br>    int toplam = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        toplam += m[i][i];<br>    }<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Predict:* `15`<br>Options: 15 · 45 · 12<pre>#include &lt;stdio.h><br><br>int main() {<br>    int m[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};<br>    int summe = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        summe += m[i][i];<br>    }<br>    printf("%d\n", summe);<br>    return 0;<br>}</pre> |

### 5. Kaç hücre? → Wie viele Zellen?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `int x[3][4];` kaç tam sayı tutar?<br>✅ 12 — Evet: 3 satır × 4 sütun.<br>◻️ 7 — Boyutlar toplanmaz, çarpılır: 3 × 4.<br>◻️ 20 — İndisler 0'dan başlasa da hücre sayısı 3 × 4'tür. | *Quiz:* Wie viele ganze Zahlen fasst `int x[3][4];`?<br>✅ 12 — Ja: 3 Zeilen × 4 Spalten.<br>◻️ 7 — Die Größen werden nicht addiert, sondern multipliziert: 3 × 4.<br>◻️ 20 — Auch wenn die Indizes bei 0 beginnen, ist die Anzahl der Zellen 3 × 4. |

### 6. Yıldız karesi → Ein Quadrat aus Sternen

| Türkçe | Deutsch |
|---|---|
| 3×3 yıldız çizen programı kur. İçteki döngü bir satır çizer; satır bitince alt satıra geçilir. | Baue das Programm, das ein 3×3-Quadrat aus Sternen zeichnet. Die innere Schleife zeichnet eine Zeile; ist sie fertig, geht es in die nächste Zeile. |
| *Put the lines in order:*<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 0; i &lt; 3; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            printf("*");<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:*<pre>#include &lt;stdio.h><br>int main() {<br>    for (int i = 0; i &lt; 3; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            printf("*");<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> |

### 7. Küçük bir tahta → Ein kleines Spielbrett

| Türkçe | Deutsch |
|---|---|
| Bir oyun tahtası da iki boyutlu bir karakter dizisidir. Taşı başka bir hücreye koyup tekrar çalıştır. | Auch ein Spielbrett ist ein zweidimensionales Array aus Zeichen. Setze die Figur auf eine andere Zelle und führe es noch einmal aus. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char tahta[4][4];<br>    for (int i = 0; i &lt; 4; i++) {<br>        for (int j = 0; j &lt; 4; j++) {<br>            tahta[i][j] = '.';<br>        }<br>    }<br>    tahta[1][2] = 'P';<br>    for (int i = 0; i &lt; 4; i++) {<br>        for (int j = 0; j &lt; 4; j++) {<br>            printf("%c", tahta[i][j]);<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char brett[4][4];<br>    for (int i = 0; i &lt; 4; i++) {<br>        for (int j = 0; j &lt; 4; j++) {<br>            brett[i][j] = '.';<br>        }<br>    }<br>    brett[1][2] = 'P';<br>    for (int i = 0; i &lt; 4; i++) {<br>        for (int j = 0; j &lt; 4; j++) {<br>            printf("%c", brett[i][j]);<br>        }<br>        printf("\n");<br>    }<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* Her satırın toplamını ayrı bir satıra yaz: 6, 15 ve 24.<br>Expected: `6<br>15<br>24`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int m[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};<br>    int toplam = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            toplam += m[i][j];<br>        }<br>    }<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Challenge:* Gib die Summe jeder Zeile in einer eigenen Zeile aus: 6, 15 und 24.<br>Expected: `6<br>15<br>24`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int m[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};<br>    int summe = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        for (int j = 0; j &lt; 3; j++) {<br>            summe += m[i][j];<br>        }<br>    }<br>    printf("%d\n", summe);<br>    return 0;<br>}</pre> |

### 9. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `tip ad[satır][sütun]`; hücre `ad[i][j]`.<br>- İç içe döngülerle gezilir: dıştaki satır, içteki sütun.<br>- Bellekte satırlar arka arkaya durur. | - `typ name[zeilen][spalten]`; eine Zelle ist `name[i][j]`.<br>- Durchlaufen wird es mit verschachtelten Schleifen: außen die Zeilen, innen die Spalten.<br>- Im Speicher liegen die Zeilen hintereinander. |

---

## ch4-t3 · Diziler ve Fonksiyonlar

### 1. Diziyi fonksiyona vermek → Ein Array an eine Funktion übergeben

| Türkçe | Deutsch |
|---|---|
| Bir diziyi fonksiyona verirken boyutunu da ayrıca verirsin:<br><br>```c<br>int toplam(int dizi[], int n) { ... }<br>```<br><br>Önemli fark: `int` gibi tek bir değer kopyalanır, ama dizinin **kopyası gitmez**. Fonksiyon dizinin [[address\|adresini]] alır; elemanları değiştirirse asıl dizi değişir. | Wenn du ein Array an eine Funktion übergibst, übergibst du seine Größe extra:<br><br>```c<br>int summe(int feld[], int n) { ... }<br>```<br><br>Ein wichtiger Unterschied: Ein einzelner Wert wie ein `int` wird kopiert, aber vom Array wird **keine Kopie** gemacht. Die Funktion bekommt die [[address\|Adresse]] des Arrays; ändert sie die Elemente, ändert sich das Original. |

### 2. Toplam → Summe

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int toplam(int dizi[], int n) {<br>    int t = 0;<br>    for (int i = 0; i &lt; n; i++) {<br>        t += dizi[i];<br>    }<br>    return t;<br>}<br><br>int main() {<br>    int notlar[4] = {70, 80, 90, 60};<br>    printf("%d\n", toplam(notlar, 4));<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int summe(int feld[], int n) {<br>    int t = 0;<br>    for (int i = 0; i &lt; n; i++) {<br>        t += feld[i];<br>    }<br>    return t;<br>}<br><br>int main() {<br>    int noten[4] = {70, 80, 90, 60};<br>    printf("%d\n", summe(noten, 4));<br>    return 0;<br>}</pre> |

### 3. Asıl dizi değişir → Das Original ändert sich

| Türkçe | Deutsch |
|---|---|
| `dizi` bir kopya değil, `main`'deki `a`'yı gösteren bir adres. Ok, nereyi gösterdiğini çiziyor. | `feld` ist keine Kopie, sondern eine Adresse, die auf das `a` in `main` zeigt. Der Pfeil zeigt, wohin. |
| *Step through:* 1) `main`'de `a` oluşturuldu.<br>2) `dizi`, `a`'nın adresini (0x10) tutuyor. `dizi[0]` değişince `a[0]` değişti.<br>3) line 5<br>4) line 5<br>5) Fonksiyon bitti; `a`'daki değişiklikler kaldı.<pre>#include &lt;stdio.h><br><br>void ikiyeKatla(int dizi[], int n) {<br>    for (int i = 0; i &lt; n; i++) {<br>        dizi[i] = dizi[i] * 2;<br>    }<br>}<br><br>int main() {<br>    int a[3] = {1, 2, 3};<br>    ikiyeKatla(a, 3);<br>    printf("%d %d %d\n", a[0], a[1], a[2]);<br>    return 0;<br>}</pre> | *Step through:* 1) In `main` wurde `a` angelegt.<br>2) `feld` enthält die Adresse von `a` (0x10). Als sich `feld[0]` geändert hat, hat sich `a[0]` geändert.<br>3) line 5<br>4) line 5<br>5) Die Funktion ist fertig; die Änderungen in `a` bleiben.<pre>#include &lt;stdio.h><br><br>void verdopple(int feld[], int n) {<br>    for (int i = 0; i &lt; n; i++) {<br>        feld[i] = feld[i] * 2;<br>    }<br>}<br><br>int main() {<br>    int a[3] = {1, 2, 3};<br>    verdopple(a, 3);<br>    printf("%d %d %d\n", a[0], a[1], a[2]);<br>    return 0;<br>}</pre> |

### 4. Ne yazılır? → Was wird ausgegeben?

| Türkçe | Deutsch |
|---|---|
| *Predict:* `0 8`<br>Options: 7 8 · 0 8 · 0 0<pre>#include &lt;stdio.h><br><br>void sifirla(int d[]) {<br>    d[0] = 0;<br>}<br><br>int main() {<br>    int x[2] = {7, 8};<br>    sifirla(x);<br>    printf("%d %d\n", x[0], x[1]);<br>    return 0;<br>}</pre> | *Predict:* `0 8`<br>Options: 7 8 · 0 8 · 0 0<pre>#include &lt;stdio.h><br><br>void nullsetzen(int d[]) {<br>    d[0] = 0;<br>}<br><br>int main() {<br>    int x[2] = {7, 8};<br>    nullsetzen(x);<br>    printf("%d %d\n", x[0], x[1]);<br>    return 0;<br>}</pre> |

### 5. Boyut neden ayrı? → Warum extra die Größe?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `int toplam(int dizi[], int n)` fonksiyonunda `n` neden gerekli?<br>✅ Fonksiyon yalnızca dizinin adresini alır; kaç eleman olduğunu bilemez. — Evet: `dizi` bir adrestir. Nerede bittiğini söyleyen bir bilgi yok, bu yüzden boyutu sen verirsin.<br>◻️ C'de her fonksiyon iki parametre almak zorunda. — Böyle bir kural yok.<br>◻️ `n` olmazsa dizi kopyalanır. — Dizi hiçbir zaman kopyalanmaz; `n` yalnızca uzunluğu söyler. | *Quiz:* Warum braucht die Funktion `int summe(int feld[], int n)` das `n`?<br>✅ Die Funktion bekommt nur die Adresse des Arrays; sie kann nicht wissen, wie viele Elemente es hat. — Ja: `feld` ist eine Adresse. Nichts sagt, wo das Array endet, also gibst du die Größe mit.<br>◻️ In C muss jede Funktion zwei Parameter haben. — Eine solche Regel gibt es nicht.<br>◻️ Ohne `n` wird das Array kopiert. — Das Array wird nie kopiert; `n` nennt nur die Länge. |

### 6. Yer değiştirmek → Vertauschen

| Türkçe | Deutsch |
|---|---|
| Sıralamanın temel hareketi: iki elemanın yerini değiştirmek. Bunun için geçici bir kutu gerekir; yoksa bir değer kaybolur. | Der Grundschritt beim Sortieren: zwei Elemente vertauschen. Dafür brauchst du einen Hilfskasten; sonst geht ein Wert verloren. |
| *Step through:* 1) line 4<br>2) 7 > 3 doğru: yer değiştirilecek.<br>3) 7, `gecici`'ye kopyalandı.<br>4) `a[0]`'a 3 yazıldı. 7 kaybolmadı: `gecici`'de duruyor.<br>5) `a[1]`'e 7 yazıldı.<br>6) Blok bitti, `gecici` silindi.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {7, 3, 5};<br>    if (a[0] > a[1]) {<br>        int gecici = a[0];<br>        a[0] = a[1];<br>        a[1] = gecici;<br>    }<br>    printf("%d %d %d\n", a[0], a[1], a[2]);<br>    return 0;<br>}</pre> | *Step through:* 1) line 4<br>2) 7 > 3 ist wahr: Sie werden vertauscht.<br>3) 7 wurde nach `temp` kopiert.<br>4) In `a[0]` wurde 3 geschrieben. Die 7 ist nicht verloren: Sie liegt in `temp`.<br>5) In `a[1]` wurde 7 geschrieben.<br>6) Der Block ist zu Ende, `temp` wurde gelöscht.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {7, 3, 5};<br>    if (a[0] > a[1]) {<br>        int temp = a[0];<br>        a[0] = a[1];<br>        a[1] = temp;<br>    }<br>    printf("%d %d %d\n", a[0], a[1], a[2]);<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `enKucuk` fonksiyonu dizinin en küçük elemanını döndürsün. Çıktı 1 olmalı.<br>Expected: `1`<pre>#include &lt;stdio.h><br><br>int enKucuk(int dizi[], int n) {<br>    int k = dizi[0];<br>    return k;<br>}<br><br>int main() {<br>    int a[4] = {4, 9, 1, 7};<br>    printf("%d\n", enKucuk(a, 4));<br>    return 0;<br>}</pre> | *Challenge:* Die Funktion `kleinste` soll das kleinste Element des Arrays zurückgeben. Die Ausgabe soll 1 sein.<br>Expected: `1`<pre>#include &lt;stdio.h><br><br>int kleinste(int feld[], int n) {<br>    int k = feld[0];<br>    return k;<br>}<br><br>int main() {<br>    int a[4] = {4, 9, 1, 7};<br>    printf("%d\n", kleinste(a, 4));<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Dizi parametresi: `tip ad[]`, yanında boyut.<br>- Fonksiyon dizinin adresini alır; elemanları değiştirirse asıl dizi değişir.<br>- İki elemanın yerini değiştirmek için geçici bir değişken kullan. | - Array-Parameter: `typ name[]`, daneben die Größe.<br>- Die Funktion bekommt die Adresse des Arrays; ändert sie die Elemente, ändert sich das Original.<br>- Zum Vertauschen zweier Elemente nimm eine Hilfsvariable. |

---

## ch4-t4 · Dizi Örnekleri

### 1. Metin bir karakter dizisidir → Text ist ein Array aus Zeichen

| Türkçe | Deutsch |
|---|---|
| C'de bir [[string\|metin]], `char` dizisidir ve sonunda görünmeyen bir [[null-terminator\|`'\0'`]] karakteri vardır. `"Ali"` 3 harftir ama 4 kutu kaplar. | In C ist ein [[string\|String]] ein `char`-Array, an dessen Ende ein unsichtbares Zeichen [[null-terminator\|`'\0'`]] steht. `"Ali"` hat 3 Buchstaben, braucht aber 4 Kästen. |
| *Step through:* 1) 'A', 'l', 'i' ve sonda '\0': dört kutu.<br>2) İlk harf değişti; metin bir dizi olduğu için harfleri tek tek değiştirebilirsin.<br>3) `%s`, '\0' görene kadar yazar.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char ad[4] = "Ali";<br>    ad[0] = 'V';<br>    printf("%s\n", ad);<br>    return 0;<br>}</pre> | *Step through:* 1) 'A', 'l', 'i' und am Ende '\0': vier Kästen.<br>2) Der erste Buchstabe hat sich geändert; weil Text ein Array ist, kannst du die Buchstaben einzeln ändern.<br>3) `%s` gibt aus, bis es '\0' sieht.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char name[4] = "Ali";<br>    name[0] = 'V';<br>    printf("%s\n", name);<br>    return 0;<br>}</pre> |

### 2. Uzunluğu say → Die Länge zählen

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "Merhaba";<br>    int n = 0;<br>    while (s[n] != '\0') {<br>        n++;<br>    }<br>    printf("%d\n", n);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "Hallo";<br>    int n = 0;<br>    while (s[n] != '\0') {<br>        n++;<br>    }<br>    printf("%d\n", n);<br>    return 0;<br>}</pre> |
| `'\0'` gelene kadar sayıyoruz. `char s[] = ...` yazınca boyutu derleyici kendisi hesaplar. | Wir zählen, bis `'\0'` kommt. Wenn du `char s[] = ...` schreibst, berechnet der Compiler die Größe selbst. |

### 3. Harfleri seç → Buchstaben auswählen

| Türkçe | Deutsch |
|---|---|
| *Predict:* `dk`<br>Options: dk · ko · kd<pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "kod";<br>    printf("%c%c\n", s[2], s[0]);<br>    return 0;<br>}</pre> | *Predict:* `tH`<br>Options: tH · Hu · Ht<pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "Hut";<br>    printf("%c%c\n", s[2], s[0]);<br>    return 0;<br>}</pre> |

### 4. Büyük harfe çevir → In Großbuchstaben

| Türkçe | Deutsch |
|---|---|
| Küçük harfler ASCII'de büyüklerinden 32 fazladır. Metni harf harf gezip çeviriyoruz: | In ASCII ist ein Kleinbuchstabe um 32 größer als sein Großbuchstabe. Wir gehen den Text Buchstabe für Buchstabe durch und wandeln ihn um: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "merhaba";<br>    for (int i = 0; s[i] != '\0'; i++) {<br>        if (s[i] >= 'a' && s[i] &lt;= 'z') {<br>            s[i] = s[i] - 32;<br>        }<br>    }<br>    printf("%s\n", s);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "hallo";<br>    for (int i = 0; s[i] != '\0'; i++) {<br>        if (s[i] >= 'a' && s[i] &lt;= 'z') {<br>            s[i] = s[i] - 32;<br>        }<br>    }<br>    printf("%s\n", s);<br>    return 0;<br>}</pre> |

### 5. Harf harf yaz → Buchstabe für Buchstabe ausgeben

| Türkçe | Deutsch |
|---|---|
| Metnin her harfini ayrı satıra yazan programı kur. Bir satır bu programa ait değil. | Baue das Programm, das jeden Buchstaben des Texts in einer eigenen Zeile ausgibt. Eine Zeile gehört nicht in dieses Programm. |
| *Put the lines in order:* distractors `for (int i = 0; i <= 3; i++) {`<pre>#include &lt;stdio.h><br>int main() {<br>    char s[] = "abc";<br>    for (int i = 0; s[i] != '\0'; i++) {<br>        printf("%c\n", s[i]);<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:* distractors `for (int i = 0; i <= 3; i++) {`<pre>#include &lt;stdio.h><br>int main() {<br>    char s[] = "abc";<br>    for (int i = 0; s[i] != '\0'; i++) {<br>        printf("%c\n", s[i]);<br>    }<br>    return 0;<br>}</pre> |

### 6. Bir kutu eksik → Ein Kasten zu wenig

| Türkçe | Deutsch |
|---|---|
| Bu program bazen "Ali"nin arkasına tuhaf karakterler yazıyor. Hatalı satırı bul. | Dieses Programm gibt manchmal seltsame Zeichen nach „Ali“ aus. Finde die falsche Zeile. |
| *Spot the bug:* line 4 — "Ali" 3 harf ve bir `'\0'`, yani 4 kutu ister. `ad[3]`'te `'\0'`'a yer kalmaz; `%s` nerede duracağını bilemez. `char ad[4]` (ya da `char ad[]`) olmalı.<br>line 5: `%s` doğru; ama metnin sonunu bulması gerekiyor.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char ad[3] = "Ali";<br>    printf("%s\n", ad);<br>    return 0;<br>}</pre> | *Spot the bug:* line 4 — „Ali“ braucht 3 Buchstaben und ein `'\0'`, also 4 Kästen. In `name[3]` ist kein Platz für `'\0'`, und `%s` weiß nicht, wo es aufhören soll. Es muss `char name[4]` (oder `char name[]`) heißen.<br>line 5: `%s` ist richtig; aber es muss das Ende des Texts finden.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char name[3] = "Ali";<br>    printf("%s\n", name);<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* Dizideki çift sayıların kaç tane olduğunu yaz. Çıktı 3 olmalı.<br>Expected: `3`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[5] = {3, 8, 6, 1, 4};<br>    int sayac = 0;<br>    for (int i = 0; i &lt; 5; i++) {<br>        sayac++;<br>    }<br>    printf("%d\n", sayac);<br>    return 0;<br>}</pre> | *Challenge:* Gib aus, wie viele gerade Zahlen im Array stehen. Die Ausgabe soll 3 sein.<br>Expected: `3`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[5] = {3, 8, 6, 1, 4};<br>    int anzahl = 0;<br>    for (int i = 0; i &lt; 5; i++) {<br>        anzahl++;<br>    }<br>    printf("%d\n", anzahl);<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Metin, `'\0'` ile biten bir `char` dizisidir.<br>- `"Ali"` için 4 kutu gerekir.<br>- Metni gezerken `s[i] != '\0'` koşulunu kullan.<br>- Harfler sayıdır: `'a' - 32` büyük `'A'`'dır. | - Text ist ein `char`-Array, das mit `'\0'` endet.<br>- `"Ali"` braucht 4 Kästen.<br>- Beim Durchlaufen eines Texts nimm die Bedingung `s[i] != '\0'`.<br>- Buchstaben sind Zahlen: `'a' - 32` ist das große `'A'`. |
| *In your own words:* Bir metnin sonunda neden `'\0'` var? Olmasaydı ne olurdu? | *In your own words:* Warum steht am Ende eines Strings ein `'\0'`? Was würde ohne passieren? |

---

## ch5-t1 · C İşaretçiler (Pointers)

### 1. Adres tutan değişken → Eine Variable, die eine Adresse enthält

| Türkçe | Deutsch |
|---|---|
| Her değişkenin bellekte bir [[address\|adresi]] vardır. Bir [[pointer\|işaretçi]], başka bir değişkenin adresini tutan değişkendir.<br><br>- `&x`: `x`'in adresi<br>- `int *p = &x;`: `p` bir `int` işaretçisi ve `x`'i gösteriyor<br>- `*p`: `p`'nin gösterdiği yerdeki değer | Jede Variable hat eine [[address\|Adresse]] im Speicher. Ein [[pointer\|Zeiger]] ist eine Variable, die die Adresse einer anderen Variable enthält.<br><br>- `&x`: die Adresse von `x`<br>- `int *p = &x;`: `p` ist ein `int`-Zeiger und zeigt auf `x`<br>- `*p`: der Wert an der Stelle, auf die `p` zeigt |
| *Simpler:* İşaretçi, bir evin adresinin yazılı olduğu kâğıt gibidir. Kâğıdı (`p`) değil, adresteki evi (`*p`) boyarsan ev (`x`) değişir. | *Simpler:* Ein Zeiger ist wie ein Zettel, auf dem die Adresse eines Hauses steht. Streichst du das Haus an dieser Adresse (`*p`) und nicht den Zettel (`p`), ändert sich das Haus (`x`). |

### 2. Ok ile izle → Dem Pfeil folgen

| Türkçe | Deutsch |
|---|---|
| Ok, `p`'nin hangi kutuyu gösterdiğini çiziyor. `*p`'ye yazınca hangi kutu değişiyor? | Der Pfeil zeigt, auf welchen Kasten `p` zeigt. Welcher Kasten ändert sich, wenn du in `*p` schreibst? |
| *Step through:* 1) line 4<br>2) `&x`, `x`'in adresi (0x10). `p` bu adresi tutuyor.<br>3) `*p = 8`: `p`'nin gösterdiği kutuya 8 yazıldı. `x` değişti!<br>4) line 7<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    int *p = &x;<br>    *p = 8;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Step through:* 1) line 4<br>2) `&x` ist die Adresse von `x` (0x10). `p` enthält diese Adresse.<br>3) `*p = 8`: In den Kasten, auf den `p` zeigt, wurde 8 geschrieben. `x` hat sich geändert!<br>4) line 7<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    int *p = &x;<br>    *p = 8;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |

### 3. Gerçek adresler → Echte Adressen

| Türkçe | Deutsch |
|---|---|
| Gerçek adresler uzundur ve her çalıştırmada değişebilir. `%p` bir adresi yazdırır: | Echte Adressen sind lang und können sich bei jedem Programmlauf ändern. `%p` gibt eine Adresse aus: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    int *p = &x;<br>    printf("x'in adresi: %p\n", (void *)&x);<br>    printf("p'nin tuttugu: %p\n", (void *)p);<br>    printf("*p: %d\n", *p);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 5;<br>    int *p = &x;<br>    printf("Adresse von x: %p\n", (void *)&x);<br>    printf("p enthaelt: %p\n", (void *)p);<br>    printf("*p: %d\n", *p);<br>    return 0;<br>}</pre> |

### 4. Ne yazılır? → Was wird ausgegeben?

| Türkçe | Deutsch |
|---|---|
| *Predict:* `7 7`<br>Options: 3 7 · 7 7 · 3 3<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 3;<br>    int *p = &a;<br>    *p = *p + 4;<br>    printf("%d %d\n", a, *p);<br>    return 0;<br>}</pre> | *Predict:* `7 7`<br>Options: 3 7 · 7 7 · 3 3<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a = 3;<br>    int *p = &a;<br>    *p = *p + 4;<br>    printf("%d %d\n", a, *p);<br>    return 0;<br>}</pre> |

### 5. Boş işaretçi → Der Nullzeiger

| Türkçe | Deutsch |
|---|---|
| `NULL`, hiçbir yeri göstermeyen işaretçidir. Bir işaretçiyi henüz bir yere bağlamadıysan `NULL` yapmak iyi bir alışkanlıktır. Ama `NULL`'ın gösterdiği yere yazamazsın. Hatalı satırı bul. | `NULL` ist ein Zeiger, der nirgendwohin zeigt. Hast du einen Zeiger noch mit nichts verbunden, ist es eine gute Gewohnheit, ihn auf `NULL` zu setzen. Aber an die Stelle, auf die `NULL` zeigt, kannst du nicht schreiben. Finde die falsche Zeile. |
| *Spot the bug:* line 5 — `p` `NULL`: hiçbir kutuyu göstermiyor. `*p = 10` olmayan bir yere yazmaya çalışır ve program çöker. Önce `p = &x;` gibi geçerli bir adres ver.<br>line 4: `NULL` ile başlamak güvenli; sorun sonra.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int *p = NULL;<br>    *p = 10;<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> | *Spot the bug:* line 5 — `p` ist `NULL`: Er zeigt auf keinen Kasten. `*p = 10` versucht, an eine Stelle zu schreiben, die es nicht gibt, und das Programm stürzt ab. Gib ihm zuerst eine gültige Adresse, etwa `p = &x;`.<br>line 4: Mit `NULL` zu beginnen ist sicher; das Problem kommt danach.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int *p = NULL;<br>    *p = 10;<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> |

### 6. İlk değeri yok → Kein Anfangswert

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `int *p;` yazdın ve başka bir şey yapmadın. `p` için hangisi doğru?<br>✅ Rastgele bir yeri gösteriyor olabilir; `*p` kullanmak tehlikeli. — Evet: ilk değer verilmemiş bir işaretçi bilinmeyen bir adres tutar. `NULL` ya da geçerli bir adresle başlat.<br>◻️ Otomatik olarak `NULL`'dır. — Yerel değişkenler kendiliğinden sıfırlanmaz; içinde ne olduğu belli değildir.<br>◻️ 0 değerini tutan bir `int`'i gösterir. — Hiçbir şeyi bilinçli olarak göstermez. | *Quiz:* Du hast `int *p;` geschrieben und sonst nichts. Was stimmt für `p`?<br>✅ Er kann irgendwohin zeigen; `*p` zu benutzen ist gefährlich. — Ja: Ein Zeiger ohne Anfangswert enthält eine unbekannte Adresse. Beginne mit `NULL` oder einer gültigen Adresse.<br>◻️ Er ist automatisch `NULL`. — Lokale Variablen werden nicht von selbst auf null gesetzt; was darin steht, ist unbekannt.<br>◻️ Er zeigt auf ein `int` mit dem Wert 0. — Er zeigt nicht gezielt auf irgendetwas. |

### 7. & ve * → & und *

| Türkçe | Deutsch |
|---|---|
| Boşluklara `&` ya da `*` koy. Doğru olunca program 12 yazar. | Setze `&` oder `*` in die Lücken. Wenn es stimmt, gibt das Programm 12 aus. |
| *Fill the gap:* `&`, `*`<br>Hints: `p`'ye `x`'in adresi lazım. · `p`'nin gösterdiği değeri istiyorsun.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 12;<br>    int *p = ___x;<br>    printf("%d\n", ___p);<br>    return 0;<br>}</pre> | *Fill the gap:* `&`, `*`<br>Hints: `p` braucht die Adresse von `x`. · Du willst den Wert, auf den `p` zeigt.<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 12;<br>    int *p = ___x;<br>    printf("%d\n", ___p);<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `x`'e doğrudan dokunmadan, `p` üzerinden `x`'i iki katına çıkar. Çıktı 14 olmalı.<br>Expected: `14`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 7;<br>    int *p = &x;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Challenge:* Verdopple `x` über `p`, ohne `x` direkt anzufassen. Die Ausgabe soll 14 sein.<br>Expected: `14`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int x = 7;<br>    int *p = &x;<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |

### 9. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `&x`: adres; `*p`: adresteki değer.<br>- `int *p = &x;` `p`'yi `x`'e bağlar.<br>- `*p`'ye yazmak `x`'i değiştirir.<br>- `NULL` hiçbir yeri göstermez; onun üzerinden okuyup yazma. | - `&x`: die Adresse; `*p`: der Wert an der Adresse.<br>- `int *p = &x;` verbindet `p` mit `x`.<br>- In `*p` zu schreiben ändert `x`.<br>- `NULL` zeigt nirgendwohin; lies und schreibe nicht darüber. |

---

## ch5-t2 · C İşaretçiler ve Diziler

### 1. Dizinin adı bir adrestir → Der Name eines Arrays ist eine Adresse

| Türkçe | Deutsch |
|---|---|
| Bir dizinin adı, ilk elemanının adresidir: `int *p = a;` ile `p`, `a[0]`'ı gösterir.<br><br>`p + 1` bir sonraki **elemanın** adresidir: `int` için 4 bayt ileri. Bu yüzden `*(p + i)` ile `a[i]` aynı şeydir. | Der Name eines Arrays ist die Adresse seines ersten Elements: Mit `int *p = a;` zeigt `p` auf `a[0]`.<br><br>`p + 1` ist die Adresse des nächsten **Elements**: bei `int` 4 Bytes weiter. Deshalb sind `*(p + i)` und `a[i]` dasselbe. |

### 2. p++ ile ilerle → Mit p++ weitergehen

| Türkçe | Deutsch |
|---|---|
| `p++` işaretçiyi bir eleman ileri taşır. Ok her adımda bir sonraki kutuya kayıyor. | `p++` bewegt den Zeiger um ein Element weiter. Bei jedem Schritt rutscht der Pfeil zum nächsten Kasten. |
| *Step through:* 1) line 4<br>2) `p = a`: dizinin adı, ilk elemanın adresi (0x20).<br>3) `p++`: bir `int` ileri, yani 4 bayt: 0x24.<br>4) line 7<br>5) Bir eleman daha: 0x28.<br>6) line 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {4, 7, 9};<br>    int *p = a;<br>    p++;<br>    printf("%d\n", *p);<br>    p++;<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> | *Step through:* 1) line 4<br>2) `p = a`: Der Name des Arrays ist die Adresse des ersten Elements (0x20).<br>3) `p++`: ein `int` weiter, also 4 Bytes: 0x24.<br>4) line 7<br>5) Noch ein Element: 0x28.<br>6) line 9<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {4, 7, 9};<br>    int *p = a;<br>    p++;<br>    printf("%d\n", *p);<br>    p++;<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> |

### 3. Harf harf → Buchstabe für Buchstabe

| Türkçe | Deutsch |
|---|---|
| Bir `char` işaretçisi de metnin harflerini tek tek gezebilir: `'\0'` gelene kadar ilerle. | Auch ein `char`-Zeiger kann die Buchstaben eines Strings einzeln durchgehen: Geh weiter, bis `'\0'` kommt. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "kod";<br>    char *p = s;<br>    while (*p != '\0') {<br>        printf("%c-", *p);<br>        p++;<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "Hut";<br>    char *p = s;<br>    while (*p != '\0') {<br>        printf("%c-", *p);<br>        p++;<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 4. İki adım ötesi → Zwei Schritte weiter

| Türkçe | Deutsch |
|---|---|
| *Predict:* `20 40`<br>Options: 20 40 · 10 30 · 20 30<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {10, 20, 30, 40};<br>    int *p = a + 1;<br>    printf("%d %d\n", *p, *(p + 2));<br>    return 0;<br>}</pre> | *Predict:* `20 40`<br>Options: 20 40 · 10 30 · 20 30<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {10, 20, 30, 40};<br>    int *p = a + 1;<br>    printf("%d %d\n", *p, *(p + 2));<br>    return 0;<br>}</pre> |

### 5. Aynı mı? → Dasselbe?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `int a[5];` için `a[2]` ile `*(a + 2)` hakkında hangisi doğru?<br>✅ İkisi de aynı elemanı verir. — Evet: `a[i]`, aslında `*(a + i)`'nin kısa yazılışıdır.<br>◻️ `*(a + 2)`, `a[0] + 2` demektir. — Bu `*a + 2` olurdu: önce `*`, sonra `+`. Parantez burada sırayı değiştiriyor.<br>◻️ `a + 2` 2 bayt ileri gider. — 2 **eleman** ileri gider: `int` için 8 bayt. | *Quiz:* Was stimmt bei `int a[5];` über `a[2]` und `*(a + 2)`?<br>✅ Beide liefern dasselbe Element. — Ja: `a[i]` ist eigentlich nur eine Kurzschreibweise für `*(a + i)`.<br>◻️ `*(a + 2)` bedeutet `a[0] + 2`. — Das wäre `*a + 2`: erst `*`, dann `+`. Hier ändern die Klammern die Reihenfolge.<br>◻️ `a + 2` geht 2 Bytes weiter. — Es geht 2 **Elemente** weiter: bei `int` 8 Bytes. |

### 6. Tersten, işaretçiyle → Rückwärts, mit einem Zeiger

| Türkçe | Deutsch |
|---|---|
| Diziyi sondan başa `*(a + i)` ile yazan programı kur. Bir satır bu programa ait değil: önceliğe dikkat! | Baue das Programm, das das Array mit `*(a + i)` von hinten nach vorne ausgibt. Eine Zeile gehört nicht in dieses Programm: Achte auf die Rangfolge! |
| *Put the lines in order:* distractors `printf("%d\n", *a + i);`<pre>#include &lt;stdio.h><br>int main() {<br>    int a[3] = {1, 2, 3};<br>    for (int i = 2; i >= 0; i--) {<br>        printf("%d\n", *(a + i));<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:* distractors `printf("%d\n", *a + i);`<pre>#include &lt;stdio.h><br>int main() {<br>    int a[3] = {1, 2, 3};<br>    for (int i = 2; i >= 0; i--) {<br>        printf("%d\n", *(a + i));<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `p` ile dizide ilerleyerek elemanların **çarpımını** bul. Çıktı 24 olmalı.<br>Expected: `24`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {2, 3, 4};<br>    int *p = a;<br>    int sonuc = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        sonuc += *p;<br>        p++;<br>    }<br>    printf("%d\n", sonuc);<br>    return 0;<br>}</pre> | *Challenge:* Geh mit `p` durch das Array und berechne das **Produkt** der Elemente. Die Ausgabe soll 24 sein.<br>Expected: `24`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {2, 3, 4};<br>    int *p = a;<br>    int ergebnis = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        ergebnis += *p;<br>        p++;<br>    }<br>    printf("%d\n", ergebnis);<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Dizinin adı ilk elemanın adresidir.<br>- `p + i`, `i` eleman ilerisidir; `*(p + i)` ile `p[i]` aynıdır.<br>- `p++` işaretçiyi bir eleman ileri taşır.<br>- `*a + i` ile `*(a + i)` farklıdır: parantez önemli. | - Der Name eines Arrays ist die Adresse seines ersten Elements.<br>- `p + i` liegt `i` Elemente weiter; `*(p + i)` und `p[i]` sind dasselbe.<br>- `p++` bewegt den Zeiger um ein Element weiter.<br>- `*a + i` und `*(a + i)` sind verschieden: Die Klammern zählen. |

---

## ch5-t3 · C İşaretçiler ve Fonksiyonlar

### 1. Kopya yerine adres → Eine Adresse statt einer Kopie

| Türkçe | Deutsch |
|---|---|
| Bir fonksiyona değişkenin kendisini verirsen kopyası gider; fonksiyon asıl değişkeni değiştiremez. **Adresini** verirsen fonksiyon, işaretçi üzerinden asıl değişkene ulaşır:<br><br>```c<br>void sifirla(int *p) {<br>    *p = 0;<br>}<br>...<br>sifirla(&x);<br>``` | Übergibst du einer Funktion die Variable selbst, wird eine Kopie übergeben; die Funktion kann das Original nicht ändern. Übergibst du ihre **Adresse**, erreicht die Funktion das Original über einen Zeiger:<br><br>```c<br>void nullsetzen(int *p) {<br>    *p = 0;<br>}<br>...<br>nullsetzen(&x);<br>``` |

### 2. Yer değiştirme → Vertauschen

| Türkçe | Deutsch |
|---|---|
| `degistir`'in `a` ve `b`'si, `main`'deki `x` ve `y`'yi gösteriyor. Oklar fonksiyonun içinden `main`'in kutularına uzanıyor. | `a` und `b` von `tausche` zeigen auf `x` und `y` in `main`. Die Pfeile reichen aus der Funktion bis zu den Kästen von `main`. |
| *Step through:* 1) line 10<br>2) `a` `x`'in, `b` `y`'nin adresini tutuyor. `*a` (3) `gecici`'ye kopyalandı.<br>3) `*a = *b`: `a`'nın gösterdiği `x`'e, `y`'deki 8 yazıldı.<br>4) `*b = gecici`: `y`'ye 3 yazıldı.<br>5) Fonksiyon bitti; `x` ve `y`'deki değişiklikler kaldı.<pre>#include &lt;stdio.h><br><br>void degistir(int *a, int *b) {<br>    int gecici = *a;<br>    *a = *b;<br>    *b = gecici;<br>}<br><br>int main() {<br>    int x = 3, y = 8;<br>    degistir(&x, &y);<br>    printf("%d %d\n", x, y);<br>    return 0;<br>}</pre> | *Step through:* 1) line 10<br>2) `a` enthält die Adresse von `x`, `b` die von `y`. `*a` (3) wurde nach `temp` kopiert.<br>3) `*a = *b`: Die 8 aus `y` wurde in `x` geschrieben, auf das `a` zeigt.<br>4) `*b = temp`: In `y` wurde 3 geschrieben.<br>5) Die Funktion ist fertig; die Änderungen in `x` und `y` bleiben.<pre>#include &lt;stdio.h><br><br>void tausche(int *a, int *b) {<br>    int temp = *a;<br>    *a = *b;<br>    *b = temp;<br>}<br><br>int main() {<br>    int x = 3, y = 8;<br>    tausche(&x, &y);<br>    printf("%d %d\n", x, y);<br>    return 0;<br>}</pre> |

### 3. Kopya mı, adres mi? → Kopie oder Adresse?

| Türkçe | Deutsch |
|---|---|
| *Predict:* `5 0`<br>Options: 5 0 · 0 0 · 5 5<pre>#include &lt;stdio.h><br><br>void a(int x) {<br>    x = 0;<br>}<br><br>void b(int *x) {<br>    *x = 0;<br>}<br><br>int main() {<br>    int m = 5, n = 5;<br>    a(m);<br>    b(&n);<br>    printf("%d %d\n", m, n);<br>    return 0;<br>}</pre> | *Predict:* `5 0`<br>Options: 5 0 · 0 0 · 5 5<pre>#include &lt;stdio.h><br><br>void a(int x) {<br>    x = 0;<br>}<br><br>void b(int *x) {<br>    *x = 0;<br>}<br><br>int main() {<br>    int m = 5, n = 5;<br>    a(m);<br>    b(&n);<br>    printf("%d %d\n", m, n);<br>    return 0;<br>}</pre> |

### 4. İki sonuç birden → Zwei Ergebnisse auf einmal

| Türkçe | Deutsch |
|---|---|
| Bir fonksiyon yalnızca bir değer döndürebilir. Daha fazla sonuç için adresler kullanılır: | Eine Funktion kann nur einen Wert zurückgeben. Für mehr Ergebnisse benutzt man Adressen: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>void bol(int a, int b, int *bolum, int *kalan) {<br>    *bolum = a / b;<br>    *kalan = a % b;<br>}<br><br>int main() {<br>    int q, r;<br>    bol(17, 5, &q, &r);<br>    printf("Bolum: %d, Kalan: %d\n", q, r);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>void teile(int a, int b, int *quot, int *rest) {<br>    *quot = a / b;<br>    *rest = a % b;<br>}<br><br>int main() {<br>    int q, r;<br>    teile(17, 5, &q, &r);<br>    printf("Quotient: %d, Rest: %d\n", q, r);<br>    return 0;<br>}</pre> |

### 5. & unutulursa → Wenn das & fehlt

| Türkçe | Deutsch |
|---|---|
| Bu program derlenmiyor. Hatalı satırı bul. | Dieses Programm lässt sich nicht kompilieren. Finde die falsche Zeile. |
| *Spot the bug:* line 9 — `sifirla` bir adres bekliyor ama `x`'in değeri (9) gönderiliyor. `sifirla(&x);` olmalı.<br>line 4: Fonksiyon doğru: gösterdiği yere 0 yazıyor.<pre>#include &lt;stdio.h><br><br>void sifirla(int *p) {<br>    *p = 0;<br>}<br><br>int main() {<br>    int x = 9;<br>    sifirla(x);<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Spot the bug:* line 9 — `nullsetzen` erwartet eine Adresse, bekommt aber den Wert von `x` (9). Es muss `nullsetzen(&x);` heißen.<br>line 4: Die Funktion ist richtig: Sie schreibt 0 an die Stelle, auf die sie zeigt.<pre>#include &lt;stdio.h><br><br>void nullsetzen(int *p) {<br>    *p = 0;<br>}<br><br>int main() {<br>    int x = 9;<br>    nullsetzen(x);<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |

### 6. scanf'teki & → Das & in scanf

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `scanf("%d", &yas);` satırında neden `&` var?<br>✅ `scanf` okuduğu değeri `yas`'a yazabilsin diye adresini alıyor. — Evet: değeri değil, kutunun adresini verirsin; `scanf` o adrese yazar.<br>◻️ `&` metni sayıya çeviriyor. — Çeviriyi `%d` yapar; `&` yalnızca adresi verir.<br>◻️ Süs; olmasa da çalışır. — Olmazsa `scanf` bir değeri adres sanar ve program çökebilir. | *Quiz:* Warum steht in der Zeile `scanf("%d", &alter);` ein `&`?<br>✅ `scanf` bekommt die Adresse, damit es den gelesenen Wert in `alter` schreiben kann. — Ja: Du gibst die Adresse des Kastens, nicht seinen Wert; `scanf` schreibt an diese Adresse.<br>◻️ `&` wandelt den Text in eine Zahl um. — Die Umwandlung macht `%d`; `&` liefert nur die Adresse.<br>◻️ Es ist Deko; es geht auch ohne. — Ohne `&` hält `scanf` einen Wert für eine Adresse, und das Programm kann abstürzen. |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `sifirla` fonksiyonu, `p`'nin gösterdiği değeri 0 yapsın. Çıktı 0 olmalı.<br>Expected: `0`<pre>#include &lt;stdio.h><br><br>void sifirla(int *p) {<br>    p = 0;<br>}<br><br>int main() {<br>    int x = 42;<br>    sifirla(&x);<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> | *Challenge:* Die Funktion `nullsetzen` soll den Wert, auf den `p` zeigt, auf 0 setzen. Die Ausgabe soll 0 sein.<br>Expected: `0`<pre>#include &lt;stdio.h><br><br>void nullsetzen(int *p) {<br>    p = 0;<br>}<br><br>int main() {<br>    int x = 42;<br>    nullsetzen(&x);<br>    printf("%d\n", x);<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Fonksiyonun asıl değişkeni değiştirmesi için adresini (`&x`) ver.<br>- Fonksiyonda `*p = ...` gösterilen yere yazar; `p = ...` yalnızca işaretçinin kendi kopyasını değiştirir.<br>- Birden çok sonuç için birden çok işaretçi parametre kullanılabilir. | - Damit eine Funktion das Original ändern kann, übergib seine Adresse (`&x`).<br>- In der Funktion schreibt `*p = ...` an die Stelle, auf die gezeigt wird; `p = ...` ändert nur die eigene Kopie des Zeigers.<br>- Für mehrere Ergebnisse kannst du mehrere Zeiger-Parameter verwenden. |

---

## ch5-t4 · C Bellek Ayırma

### 1. Stack ve heap → Stack und Heap

| Türkçe | Deutsch |
|---|---|
| Şimdiye kadarki değişkenler **stack**'te yaşadı: fonksiyon bitince silinirler ve boyutları önceden bellidir.<br><br>`malloc` ise **heap**'ten, program çalışırken istediğin kadar [[memory\|bellek]] ayırır ve adresini döndürür. İşin bitince `free` ile geri verirsin. İkisi de `<stdlib.h>`'tadır. | Bisher lebten deine Variablen auf dem **Stack**: Sie werden gelöscht, wenn ihre Funktion endet, und ihre Größe steht vorher fest.<br><br>`malloc` dagegen reserviert auf dem **Heap**, während das Programm läuft, so viel [[memory\|Speicher]], wie du willst, und gibt dessen Adresse zurück. Wenn du fertig bist, gibst du ihn mit `free` zurück. Beide stehen in `<stdlib.h>`. |
| *Simpler:* Stack, masandaki çekmeceler gibidir: hazırdır ama sayısı bellidir. Heap ise depodan istediğin kadar kutu ödünç almak gibidir; işin bitince geri götürmen gerekir. | *Simpler:* Der Stack ist wie die Schubladen deines Schreibtischs: sofort da, aber ihre Zahl steht fest. Der Heap ist, als würdest du dir aus einem Lager so viele Kisten leihen, wie du willst; wenn du fertig bist, musst du sie zurückbringen. |

### 2. malloc ve free → malloc und free

| Türkçe | Deutsch |
|---|---|
| `malloc` heap'te bir blok ayırıyor; `p` onu gösteriyor. `free`'den sonra ne olduğuna dikkat et. | `malloc` reserviert einen Block auf dem Heap; `p` zeigt darauf. Achte darauf, was nach `free` passiert. |
| *Step through:* 1) `malloc` heap'te 3 `int`'lik (12 bayt) yer ayırdı ve adresini döndürdü. İçi henüz belirsiz.<br>2) `p[0]`: bloğun ilk kutusu.<br>3) line 7<br>4) line 8<br>5) line 9<br>6) `free`: blok geri verildi. Ama `p` hâlâ eski adresi tutuyor: onu kullanmak tehlikeli!<br>7) `p = NULL`: artık hiçbir yeri göstermiyor. Güvenli.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(3 * sizeof(int));<br>    p[0] = 10;<br>    p[1] = 20;<br>    p[2] = 30;<br>    printf("%d\n", p[0] + p[2]);<br>    free(p);<br>    p = NULL;<br>    return 0;<br>}</pre> | *Step through:* 1) `malloc` hat auf dem Heap Platz für 3 `int`s (12 Bytes) reserviert und die Adresse zurückgegeben. Was darin steht, ist noch unbestimmt.<br>2) `p[0]`: der erste Kasten des Blocks.<br>3) line 7<br>4) line 8<br>5) line 9<br>6) `free`: Der Block wurde zurückgegeben. Aber `p` enthält noch die alte Adresse: Sie zu benutzen ist gefährlich!<br>7) `p = NULL`: Jetzt zeigt er nirgendwohin. Sicher.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(3 * sizeof(int));<br>    p[0] = 10;<br>    p[1] = 20;<br>    p[2] = 30;<br>    printf("%d\n", p[0] + p[2]);<br>    free(p);<br>    p = NULL;<br>    return 0;<br>}</pre> |

### 3. Boyutu sen seç → Du wählst die Größe

| Türkçe | Deutsch |
|---|---|
| `malloc`'un asıl gücü: boyut çalışırken belli olabilir. `malloc` yer bulamazsa `NULL` döndürür; bunu denetlemek iyi bir alışkanlıktır. | Die eigentliche Stärke von `malloc`: Die Größe kann sich erst beim Ausführen ergeben. Findet `malloc` keinen Platz, gibt es `NULL` zurück; das zu prüfen ist eine gute Gewohnheit. |
| *Runnable:* <pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int n = 5;<br>    int *kareler = malloc(n * sizeof(int));<br>    if (kareler == NULL) {<br>        return 1;<br>    }<br>    for (int i = 0; i &lt; n; i++) {<br>        kareler[i] = i * i;<br>    }<br>    for (int i = 0; i &lt; n; i++) {<br>        printf("%d ", kareler[i]);<br>    }<br>    printf("\n");<br>    free(kareler);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int n = 5;<br>    int *quadrate = malloc(n * sizeof(int));<br>    if (quadrate == NULL) {<br>        return 1;<br>    }<br>    for (int i = 0; i &lt; n; i++) {<br>        quadrate[i] = i * i;<br>    }<br>    for (int i = 0; i &lt; n; i++) {<br>        printf("%d ", quadrate[i]);<br>    }<br>    printf("\n");<br>    free(quadrate);<br>    return 0;<br>}</pre> |
| `n`'i değiştirip tekrar çalıştır. | Ändere `n` und führe es noch einmal aus. |

### 4. İki işaretçi, bir blok → Zwei Zeiger, ein Block

| Türkçe | Deutsch |
|---|---|
| *Predict:* `9`<br>Options: 7 · 9 · 0<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(sizeof(int));<br>    *p = 7;<br>    int *q = p;<br>    *q = 9;<br>    printf("%d\n", *p);<br>    free(p);<br>    return 0;<br>}</pre> | *Predict:* `9`<br>Options: 7 · 9 · 0<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(sizeof(int));<br>    *p = 7;<br>    int *q = p;<br>    *q = 9;<br>    printf("%d\n", *p);<br>    free(p);<br>    return 0;<br>}</pre> |
| *Simpler:* `q = p` yeni bir blok ayırmaz: iki işaretçi aynı kutuyu gösterir. | *Simpler:* `q = p` reserviert keinen neuen Block: Beide Zeiger zeigen auf denselben Kasten. |

### 5. Geri verilen bellek → Zurückgegebener Speicher

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `malloc` ile ayrılan bellek ne zaman geri verilir?<br>✅ Sen `free` çağırdığında (ya da program bittiğinde) — Evet: stack'teki değişkenlerin aksine kendiliğinden silinmez.<br>◻️ Onu ayıran fonksiyon bitince — Heap'teki blok fonksiyon bitince de yaşar; bu yüzden fonksiyondan döndürülebilir.<br>◻️ Hemen bir sonraki satırda — Hayır; `free` çağırana kadar senindir. | *Quiz:* Wann wird Speicher, der mit `malloc` reserviert wurde, zurückgegeben?<br>✅ Wenn du `free` aufrufst (oder wenn das Programm endet) — Ja: Anders als Variablen auf dem Stack wird er nicht von selbst gelöscht.<br>◻️ Wenn die Funktion endet, die ihn reserviert hat — Ein Block auf dem Heap lebt nach dem Ende der Funktion weiter; deshalb kann man ihn aus einer Funktion zurückgeben.<br>◻️ Gleich in der nächsten Zeile — Nein; er gehört dir, bis du `free` aufrufst. |

### 6. Verdikten sonra kullanmak → Benutzen nach dem Zurückgeben

| Türkçe | Deutsch |
|---|---|
| Bu programın son satırında bir sorun var. Hatalı satırı bul. | In der letzten Zeile dieses Programms gibt es ein Problem. Finde die falsche Zeile. |
| *Spot the bug:* line 8 — `free(p)`'den sonra blok artık senin değil. `*p` okumak tanımsız davranıştır: bazen çalışır gibi görünür, bazen çöker. Değeri `free`'den önce kullan.<br>line 7: `free` doğru; sorun ondan sonra bloğa dokunmak.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(sizeof(int));<br>    *p = 5;<br>    free(p);<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> | *Spot the bug:* line 8 — Nach `free(p)` gehört dir der Block nicht mehr. `*p` zu lesen ist undefiniertes Verhalten: Manchmal scheint es zu funktionieren, manchmal stürzt es ab. Benutze den Wert vor `free`.<br>line 7: `free` ist richtig; das Problem ist, den Block danach anzufassen.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *p = malloc(sizeof(int));<br>    *p = 5;<br>    free(p);<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> |

### 7. malloc'u tamamla → malloc vervollständigen

| Türkçe | Deutsch |
|---|---|
| Boşlukları doldur. Doğru olunca program 9 yazar. | Fülle die Lücken. Wenn es stimmt, gibt das Programm 9 aus. |
| *Fill the gap:* `sizeof`, `free`<br>Hints: Bir `int`'in kaç bayt olduğunu söyleyen operatör. · İşin bitince bloğu geri ver.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *d = malloc(4 * ___(int));<br>    for (int i = 0; i &lt; 4; i++) {<br>        d[i] = i * i;<br>    }<br>    printf("%d\n", d[3]);<br>    ___(d);<br>    return 0;<br>}</pre> | *Fill the gap:* `sizeof`, `free`<br>Hints: Der Operator, der sagt, wie viele Bytes ein `int` hat. · Gib den Block zurück, wenn du fertig bist.<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *d = malloc(4 * ___(int));<br>    for (int i = 0; i &lt; 4; i++) {<br>        d[i] = i * i;<br>    }<br>    printf("%d\n", d[3]);<br>    ___(d);<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* Heap'te 4 elemanlık bir dizi ayır, içine 1, 2, 3, 4 yaz ve toplamlarını yazdır. Çıktı 10 olmalı.<br>Expected: `10`<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *d = malloc(4 * sizeof(int));<br>    int toplam = 0;<br>    for (int i = 0; i &lt; 4; i++) {<br>        d[i] = i + 1;<br>        toplam += 1;<br>    }<br>    printf("%d\n", toplam);<br>    free(d);<br>    return 0;<br>}</pre> | *Challenge:* Reserviere auf dem Heap ein Array mit 4 Elementen, schreibe 1, 2, 3, 4 hinein und gib ihre Summe aus. Die Ausgabe soll 10 sein.<br>Expected: `10`<pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>int main() {<br>    int *d = malloc(4 * sizeof(int));<br>    int summe = 0;<br>    for (int i = 0; i &lt; 4; i++) {<br>        d[i] = i + 1;<br>        summe += 1;<br>    }<br>    printf("%d\n", summe);<br>    free(d);<br>    return 0;<br>}</pre> |

### 9. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `malloc(bayt)` heap'ten yer ayırır ve adresini döndürür; olmazsa `NULL`.<br>- Boyut için `n * sizeof(tip)` yaz.<br>- İşin bitince `free(p);`, sonra `p = NULL;`.<br>- `free`'den sonra bloğa dokunma. | - `malloc(bytes)` reserviert Platz auf dem Heap und gibt die Adresse zurück; `NULL`, wenn es nicht geht.<br>- Für die Größe schreib `n * sizeof(typ)`.<br>- Wenn du fertig bist: `free(p);`, dann `p = NULL;`.<br>- Fass den Block nach `free` nicht mehr an. |
| *In your own words:* Stack ile heap arasındaki farkı kendi cümlenle anlat. `malloc`'a ne zaman ihtiyaç duyarsın? | *In your own words:* Erkläre den Unterschied zwischen Stack und Heap in deinen eigenen Worten. Wann brauchst du `malloc`? |

---

## ch5-t5 · C İşaretçi Örnekler

### 1. İşaretçilerle düşün → In Zeigern denken

| Türkçe | Deutsch |
|---|---|
| İşaretçilerle çalışırken iki soruyu sor: işaretçi **neyi** gösteriyor ve **ne zaman** ilerliyor? Bu derste ikisini birlikte kullanacaksın. | Wenn du mit Zeigern arbeitest, stell zwei Fragen: **Worauf** zeigt der Zeiger, und **wann** geht er weiter? In dieser Lektion setzt du beides zusammen ein. |

### 2. Sesli harfler → Vokale

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "programlama";<br>    int sesli = 0;<br>    for (char *p = s; *p != '\0'; p++) {<br>        if (*p == 'a' \|\| *p == 'e' \|\| *p == 'i' \|\| *p == 'o' \|\| *p == 'u') {<br>            sesli++;<br>        }<br>    }<br>    printf("%d\n", sesli);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "programmieren";<br>    int vokale = 0;<br>    for (char *p = s; *p != '\0'; p++) {<br>        if (*p == 'a' \|\| *p == 'e' \|\| *p == 'i' \|\| *p == 'o' \|\| *p == 'u') {<br>            vokale++;<br>        }<br>    }<br>    printf("%d\n", vokale);<br>    return 0;<br>}</pre> |
| `for` döngüsünün değişkeni bir işaretçi: her turda bir harf ilerliyor. | Die Variable der `for`-Schleife ist ein Zeiger: In jeder Runde geht sie einen Buchstaben weiter. |

### 3. *p++ → *p++

| Türkçe | Deutsch |
|---|---|
| `*p++` önce `*p`'yi kullanır, **sonra** `p`'yi ilerletir. Bu program ne yazar? | `*p++` benutzt zuerst `*p` und bewegt **dann** `p` weiter. Was gibt dieses Programm aus? |
| *Predict:* `5<br>6`<br>Options: 5<br>6 · 6<br>6 · 5<br>5<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {5, 6, 7};<br>    int *p = a;<br>    printf("%d\n", *p++);<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> | *Predict:* `5<br>6`<br>Options: 5<br>6 · 6<br>6 · 5<br>5<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[3] = {5, 6, 7};<br>    int *p = a;<br>    printf("%d\n", *p++);<br>    printf("%d\n", *p);<br>    return 0;<br>}</pre> |

### 4. 0'a kadar → Bis zur 0

| Türkçe | Deutsch |
|---|---|
| Dizide 0 görene kadar sayıları yazan programı kur. Bir satır bu programa ait değil. | Baue das Programm, das die Zahlen im Array ausgibt, bis es eine 0 sieht. Eine Zeile gehört nicht in dieses Programm. |
| *Put the lines in order:* distractors `(*p)++;`<pre>#include &lt;stdio.h><br>int main() {<br>    int a[4] = {3, 6, 9, 0};<br>    int *p = a;<br>    while (*p != 0) {<br>        printf("%d\n", *p);<br>        p++;<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:* distractors `(*p)++;`<pre>#include &lt;stdio.h><br>int main() {<br>    int a[4] = {3, 6, 9, 0};<br>    int *p = a;<br>    while (*p != 0) {<br>        printf("%d\n", *p);<br>        p++;<br>    }<br>    return 0;<br>}</pre> |

### 5. İlerlemeyen işaretçi → Ein Zeiger, der sich nicht bewegt

| Türkçe | Deutsch |
|---|---|
| Bu program "kod" yazmalıydı ama hep aynı harfi yazıyor ve durmuyor. Hatalı satırı bul. | Dieses Programm soll „Hut“ ausgeben, gibt aber immer denselben Buchstaben aus und hört nie auf. Finde die falsche Zeile. |
| *Spot the bug:* line 7 — `p` hiç ilerlemiyor: hep 'k'yı gösteriyor ve koşul hep doğru. Bu satırdan sonra `p++;` gerekir.<br>line 6: Koşul doğru: `'\0'` gelene kadar dön.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "kod";<br>    char *p = s;<br>    while (*p != '\0') {<br>        printf("%c", *p);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> | *Spot the bug:* line 7 — `p` geht nie weiter: Er zeigt immer auf 'H', also ist die Bedingung immer wahr. Nach dieser Zeile fehlt `p++;`.<br>line 6: Die Bedingung ist richtig: Wiederhole, bis `'\0'` kommt.<pre>#include &lt;stdio.h><br><br>int main() {<br>    char s[] = "Hut";<br>    char *p = s;<br>    while (*p != '\0') {<br>        printf("%c", *p);<br>    }<br>    printf("\n");<br>    return 0;<br>}</pre> |

### 6. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `p` ile dizide ilerleyerek en büyük elemanı bul. Çıktı 11 olmalı.<br>Expected: `11`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {4, 11, 7, 2};<br>    int *p = a;<br>    int enBuyuk = *p;<br>    printf("%d\n", enBuyuk);<br>    return 0;<br>}</pre> | *Challenge:* Geh mit `p` durch das Array und finde das größte Element. Die Ausgabe soll 11 sein.<br>Expected: `11`<pre>#include &lt;stdio.h><br><br>int main() {<br>    int a[4] = {4, 11, 7, 2};<br>    int *p = a;<br>    int groesste = *p;<br>    printf("%d\n", groesste);<br>    return 0;<br>}</pre> |

### 7. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Bir `char *` ile metni `'\0'`'a kadar gezebilirsin.<br>- `*p++`: önce değer, sonra ilerleme. `(*p)++`: değeri artırır, `p` yerinde kalır.<br>- Döngüde işaretçiyi ilerletmeyi unutma. | - Mit einem `char *` kannst du einen String bis `'\0'` durchgehen.<br>- `*p++`: erst der Wert, dann weiter. `(*p)++`: erhöht den Wert; `p` bleibt stehen.<br>- Vergiss nicht, den Zeiger in der Schleife weiterzubewegen. |
| *In your own words:* `*p++` ile `(*p)++` arasındaki farkı bir örnekle anlat. | *In your own words:* Erkläre den Unterschied zwischen `*p++` und `(*p)++` an einem Beispiel. |

---

## ch6-t1 · C Yapılar

### 1. Farklı tipleri bir arada tutmak → Verschiedene Typen zusammenhalten

| Türkçe | Deutsch |
|---|---|
| Bir [[struct\|yapı]], birbiriyle ilgili ama farklı tipteki değerleri tek bir adla toplar:<br><br>```c<br>struct ogrenci {<br>    char ad[20];<br>    int yas;<br>    double ortalama;<br>};<br>```<br><br>Bu, yeni bir tip tanımlar. Alanlara nokta ile ulaşırsın: `s.yas`. | Eine [[struct\|Struktur (struct)]] fasst zusammengehörige Werte verschiedener Typen unter einem Namen zusammen:<br><br>```c<br>struct schueler {<br>    char name[20];<br>    int alter;<br>    double schnitt;<br>};<br>```<br><br>Das definiert einen neuen Typ. Auf die Felder greifst du mit einem Punkt zu: `s.alter`. |
| *Simpler:* Yapı bir kimlik kartı gibidir: ad, yaş ve fotoğraf farklı türde bilgiler ama hepsi aynı kartta durur. | *Simpler:* Eine Struktur ist wie ein Ausweis: Name, Alter und Foto sind verschiedene Arten von Angaben, aber alle stehen auf derselben Karte. |

### 2. İlk yapın → Deine erste Struktur

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct ogrenci {<br>    char ad[20];<br>    int yas;<br>    double ortalama;<br>};<br><br>int main() {<br>    struct ogrenci s = {"Deniz", 19, 3.4};<br>    printf("%s, %d yasinda, ortalama %.1f\n", s.ad, s.yas, s.ortalama);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct schueler {<br>    char name[20];<br>    int alter;<br>    double schnitt;<br>};<br><br>int main() {<br>    struct schueler s = {"Deniz", 19, 3.4};<br>    printf("%s, %d Jahre alt, Schnitt %.1f\n", s.name, s.alter, s.schnitt);<br>    return 0;<br>}</pre> |

### 3. Bellekte bir yapı → Eine Struktur im Speicher

| Türkçe | Deutsch |
|---|---|
| Bir yapı değişkeni, alanlarını içinde taşıyan tek bir kutudur. | Eine Strukturvariable ist ein einzelner Kasten, der seine Felder in sich trägt. |
| *Step through:* 1) `p` iki alanıyla birlikte oluşturuldu: `x` 3, `y` 4.<br>2) `p.x = 7`: yalnızca `x` alanı değişti.<br>3) line 11<pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct nokta p = {3, 4};<br>    p.x = 7;<br>    printf("%d %d\n", p.x, p.y);<br>    return 0;<br>}</pre> | *Step through:* 1) `p` wurde mit seinen zwei Feldern angelegt: `x` ist 3, `y` ist 4.<br>2) `p.x = 7`: Nur das Feld `x` hat sich geändert.<br>3) line 11<pre>#include &lt;stdio.h><br><br>struct punkt {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct punkt p = {3, 4};<br>    p.x = 7;<br>    printf("%d %d\n", p.x, p.y);<br>    return 0;<br>}</pre> |

### 4. Alanların yeri → Wo die Felder liegen

| Türkçe | Deutsch |
|---|---|
| Derleyici her alanı, tipinin sevdiği bir adrese koyar; aralarda **boşluk** (padding) kalabilir. Alanların sırasını değiştir ve `sizeof`'un nasıl değiştiğine bak. | Der Compiler legt jedes Feld an eine Adresse, die sein Typ mag; dazwischen können **Lücken** (Padding) bleiben. Ändere die Reihenfolge der Felder und sieh, wie sich `sizeof` ändert. |
| *Struct layout:* `struct kayit { char harf; int yas; char sinif; }` | *Struct layout:* `struct eintrag { char buchstabe; int alter; char klasse; }` |

### 5. Yapı kopyalanır → Eine Struktur wird kopiert

| Türkçe | Deutsch |
|---|---|
| Bir yapıyı başka bir yapıya atadığında tüm alanları kopyalanır. Bu program ne yazar? | Wenn du eine Struktur einer anderen zuweist, werden alle Felder kopiert. Was gibt dieses Programm aus? |
| *Predict:* `5 9`<br>Options: 5 9 · 9 9 · 5 5<pre>#include &lt;stdio.h><br><br>struct sayac {<br>    int n;<br>};<br><br>int main() {<br>    struct sayac a = {5};<br>    struct sayac b = a;<br>    b.n = 9;<br>    printf("%d %d\n", a.n, b.n);<br>    return 0;<br>}</pre> | *Predict:* `5 9`<br>Options: 5 9 · 9 9 · 5 5<pre>#include &lt;stdio.h><br><br>struct zaehler {<br>    int n;<br>};<br><br>int main() {<br>    struct zaehler a = {5};<br>    struct zaehler b = a;<br>    b.n = 9;<br>    printf("%d %d\n", a.n, b.n);<br>    return 0;<br>}</pre> |

### 6. Noktalı virgül → Das Semikolon

| Türkçe | Deutsch |
|---|---|
| Bu program derlenmiyor. Hatalı satırı bul. | Dieses Programm lässt sich nicht kompilieren. Finde die falsche Zeile. |
| *Spot the bug:* line 5 — Yapı tanımı `};` ile biter: kapanan süslü parantezden sonra noktalı virgül gerekir.<br>line 8: Değişken doğru tanımlanmış.<pre>#include &lt;stdio.h><br><br>struct kitap {<br>    int sayfa;<br>}<br><br>int main() {<br>    struct kitap k = {320};<br>    printf("%d\n", k.sayfa);<br>    return 0;<br>}</pre> | *Spot the bug:* line 5 — Eine Strukturdefinition endet mit `};`: Nach der schließenden geschweiften Klammer braucht es ein Semikolon.<br>line 8: Die Variable ist richtig deklariert.<pre>#include &lt;stdio.h><br><br>struct buch {<br>    int seiten;<br>}<br><br>int main() {<br>    struct buch k = {320};<br>    printf("%d\n", k.seiten);<br>    return 0;<br>}</pre> |

### 7. Yapıyı kullan → Die Struktur benutzen

| Türkçe | Deutsch |
|---|---|
| Boşlukları doldur. Doğru olunca program 320 yazar. | Fülle die Lücken. Wenn es stimmt, gibt das Programm 320 aus. |
| *Fill the gap:* `struct`, `sayfa`<br>Hints: Yapı tipinin adı iki kelimedir. · Hangi alanda 320 var?<pre>#include &lt;stdio.h><br><br>struct kitap {<br>    int sayfa;<br>    int yil;<br>};<br><br>int main() {<br>    ___ kitap k = {320, 2020};<br>    printf("%d\n", k.___);<br>    return 0;<br>}</pre> | *Fill the gap:* `struct`, `seiten`<br>Hints: Der Name des Strukturtyps besteht aus zwei Wörtern. · In welchem Feld steht 320?<pre>#include &lt;stdio.h><br><br>struct buch {<br>    int seiten;<br>    int jahr;<br>};<br><br>int main() {<br>    ___ buch k = {320, 2020};<br>    printf("%d\n", k.___);<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* Dikdörtgenin alanını (`en` × `boy`) yazdır. Çıktı 20 olmalı.<br>Expected: `20`<pre>#include &lt;stdio.h><br><br>struct dikdortgen {<br>    int en;<br>    int boy;<br>};<br><br>int main() {<br>    struct dikdortgen d = {4, 5};<br>    printf("%d\n", d.en + d.boy);<br>    return 0;<br>}</pre> | *Challenge:* Gib die Fläche des Rechtecks aus (`breite` × `hoehe`). Die Ausgabe soll 20 sein.<br>Expected: `20`<pre>#include &lt;stdio.h><br><br>struct rechteck {<br>    int breite;<br>    int hoehe;<br>};<br><br>int main() {<br>    struct rechteck d = {4, 5};<br>    printf("%d\n", d.breite + d.hoehe);<br>    return 0;<br>}</pre> |

### 9. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `struct ad { alanlar };` yeni bir tip tanımlar; sonunda `;` var.<br>- `struct ad degisken = {...};` ve `degisken.alan`.<br>- Atama tüm alanları kopyalar.<br>- Alanların arasında boşluk olabilir; `sizeof` toplamdan büyük çıkabilir. | - `struct name { felder };` definiert einen neuen Typ; am Ende steht `;`.<br>- `struct name variable = {...};` und `variable.feld`.<br>- Eine Zuweisung kopiert alle Felder.<br>- Zwischen den Feldern kann Platz frei bleiben; `sizeof` kann größer sein als die Summe. |

---

## ch6-t2 · C Yapılar ve İşaretçiler

### 1. Yapıyı gösteren işaretçi → Ein Zeiger auf eine Struktur

| Türkçe | Deutsch |
|---|---|
| Bir yapının adresini bir işaretçide tutabilirsin: `struct nokta *p = &a;`<br><br>Alanlara işaretçi üzerinden ulaşmak için `->` kullanılır: `p->x`, `(*p).x`'in kısa yazılışıdır. | Die Adresse einer Struktur kannst du in einem Zeiger speichern: `struct punkt *p = &a;`<br><br>Um über einen Zeiger auf die Felder zuzugreifen, benutzt du `->`: `p->x` ist die Kurzform von `(*p).x`. |

### 2. Ok ile alan → Ein Feld über den Pfeil

| Türkçe | Deutsch |
|---|---|
| *Step through:* 1) line 9<br>2) `p`, `a`'nın adresini tutuyor.<br>3) `p->y = 10`: `p`'nin gösterdiği yapının `y` alanı değişti.<br>4) line 12<pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct nokta a = {1, 2};<br>    struct nokta *p = &a;<br>    p->y = 10;<br>    printf("%d %d\n", a.x, a.y);<br>    return 0;<br>}</pre> | *Step through:* 1) line 9<br>2) `p` enthält die Adresse von `a`.<br>3) `p->y = 10`: Das Feld `y` der Struktur, auf die `p` zeigt, hat sich geändert.<br>4) line 12<pre>#include &lt;stdio.h><br><br>struct punkt {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct punkt a = {1, 2};<br>    struct punkt *p = &a;<br>    p->y = 10;<br>    printf("%d %d\n", a.x, a.y);<br>    return 0;<br>}</pre> |

### 3. İki nokta → Zwei Punkte

| Türkçe | Deutsch |
|---|---|
| İki noktanın x ve y farkları, aralarındaki uzaklığın temelidir. Bu program uzaklığın **karesini** hesaplıyor: | Die Unterschiede in x und y zweier Punkte sind die Grundlage für ihren Abstand. Dieses Programm berechnet das **Quadrat** des Abstands: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>int uzaklikKare(struct nokta *a, struct nokta *b) {<br>    int dx = b->x - a->x;<br>    int dy = b->y - a->y;<br>    return dx * dx + dy * dy;<br>}<br><br>int main() {<br>    struct nokta p = {1, 1};<br>    struct nokta q = {7, 9};<br>    printf("%d\n", uzaklikKare(&p, &q));<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct punkt {<br>    int x;<br>    int y;<br>};<br><br>int abstandQuadrat(struct punkt *a, struct punkt *b) {<br>    int dx = b->x - a->x;<br>    int dy = b->y - a->y;<br>    return dx * dx + dy * dy;<br>}<br><br>int main() {<br>    struct punkt p = {1, 1};<br>    struct punkt q = {7, 9};<br>    printf("%d\n", abstandQuadrat(&p, &q));<br>    return 0;<br>}</pre> |

### 4. İki yazılış → Zwei Schreibweisen

| Türkçe | Deutsch |
|---|---|
| *Predict:* `7`<br>Options: 7 · 3 · 34<pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct nokta a = {3, 4};<br>    struct nokta *p = &a;<br>    printf("%d\n", (*p).x + p->y);<br>    return 0;<br>}</pre> | *Predict:* `7`<br>Options: 7 · 3 · 34<pre>#include &lt;stdio.h><br><br>struct punkt {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct punkt a = {3, 4};<br>    struct punkt *p = &a;<br>    printf("%d\n", (*p).x + p->y);<br>    return 0;<br>}</pre> |

### 5. Parantez neden? → Warum die Klammern?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `*p.x` neden çalışmaz?<br>✅ `.` önce uygulanır: `*(p.x)` olur, ama `p` bir yapı değil, işaretçi. — Evet: `.`'nın önceliği `*`'tan yüksek. Bu yüzden `(*p).x` ya da kısaca `p->x` yazılır.<br>◻️ `*` yapılarla hiç kullanılamaz. — Kullanılır: `(*p).x` geçerlidir.<br>◻️ Çalışır; `p->x` ile aynıdır. — Parantez olmadan anlamı değişir ve derlenmez. | *Quiz:* Warum funktioniert `*p.x` nicht?<br>✅ `.` wird zuerst angewendet: Es wird `*(p.x)`, aber `p` ist keine Struktur, sondern ein Zeiger. — Ja: `.` hat einen höheren Rang als `*`. Deshalb schreibt man `(*p).x` oder kurz `p->x`.<br>◻️ `*` kann man bei Strukturen nie verwenden. — Doch: `(*p).x` ist gültig.<br>◻️ Es funktioniert; es ist dasselbe wie `p->x`. — Ohne Klammern ändert sich die Bedeutung, und es lässt sich nicht kompilieren. |

### 6. Heap'te bir yapı → Eine Struktur auf dem Heap

| Türkçe | Deutsch |
|---|---|
| `malloc` ile bir yapı için de yer ayırabilirsin: | Auch für eine Struktur kannst du mit `malloc` Platz reservieren: |
| *Runnable:* <pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>struct urun {<br>    int stok;<br>    double fiyat;<br>};<br><br>int main() {<br>    struct urun *u = malloc(sizeof(struct urun));<br>    if (u == NULL) {<br>        return 1;<br>    }<br>    u->stok = 12;<br>    u->fiyat = 4.5;<br>    printf("%d adet, toplam %.2f\n", u->stok, u->stok * u->fiyat);<br>    free(u);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br>#include &lt;stdlib.h><br><br>struct produkt {<br>    int bestand;<br>    double preis;<br>};<br><br>int main() {<br>    struct produkt *u = malloc(sizeof(struct produkt));<br>    if (u == NULL) {<br>        return 1;<br>    }<br>    u->bestand = 12;<br>    u->preis = 4.5;<br>    printf("%d Stueck, gesamt %.2f\n", u->bestand, u->bestand * u->preis);<br>    free(u);<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `p` üzerinden noktayı x'te 2, y'de 3 kaydır. Çıktı "5 7" olmalı.<br>Expected: `5 7`<pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct nokta a = {3, 4};<br>    struct nokta *p = &a;<br>    printf("%d %d\n", a.x, a.y);<br>    return 0;<br>}</pre> | *Challenge:* Verschiebe den Punkt über `p` um 2 in x und um 3 in y. Die Ausgabe soll „5 7“ sein.<br>Expected: `5 7`<pre>#include &lt;stdio.h><br><br>struct punkt {<br>    int x;<br>    int y;<br>};<br><br>int main() {<br>    struct punkt a = {3, 4};<br>    struct punkt *p = &a;<br>    printf("%d %d\n", a.x, a.y);<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `struct tip *p = &degisken;`<br>- `p->alan` ile `(*p).alan` aynıdır.<br>- `*p.alan` yanlıştır: `.` önce uygulanır.<br>- Heap'te yapı: `malloc(sizeof(struct tip))`, sonra `free`. | - `struct typ *p = &variable;`<br>- `p->feld` und `(*p).feld` sind dasselbe.<br>- `*p.feld` ist falsch: `.` wird zuerst angewendet.<br>- Eine Struktur auf dem Heap: `malloc(sizeof(struct typ))`, danach `free`. |

---

## ch6-t3 · C Yapılar ve Fonksiyonlar

### 1. Kopya ya da adres → Kopie oder Adresse

| Türkçe | Deutsch |
|---|---|
| Bir yapıyı fonksiyona doğrudan verirsen **kopyası** gider; fonksiyon asıl yapıyı değiştiremez. Adresini verirsen değiştirebilir. Büyük yapılarda adres vermek, kopyalamaktan da hızlıdır. | Übergibst du einer Funktion eine Struktur direkt, wird eine **Kopie** übergeben; die Funktion kann das Original nicht ändern. Übergibst du ihre Adresse, kann sie es. Bei großen Strukturen ist die Adresse außerdem schneller als eine Kopie. |

### 2. İki fonksiyon, iki sonuç → Zwei Funktionen, zwei Ergebnisse

| Türkçe | Deutsch |
|---|---|
| `yatir` kopyaya, `yatirGercek` asıl hesaba para yatırıyor. Adım adım izle. | `einzahlen` zahlt Geld auf eine Kopie ein, `einzahlenEcht` auf das echte Konto. Verfolge es Schritt für Schritt. |
| *Step through:* 1) line 16<br>2) `h`, `a`'nın kopyası; 50 kopyaya eklendi. `a` hâlâ 100.<br>3) Bu kez `h`, `a`'nın adresini tutuyor: 50 asıl hesaba eklendi.<br>4) line 19<pre>#include &lt;stdio.h><br><br>struct hesap {<br>    int bakiye;<br>};<br><br>void yatir(struct hesap h) {<br>    h.bakiye += 50;<br>}<br><br>void yatirGercek(struct hesap *h) {<br>    h->bakiye += 50;<br>}<br><br>int main() {<br>    struct hesap a = {100};<br>    yatir(a);<br>    yatirGercek(&a);<br>    printf("%d\n", a.bakiye);<br>    return 0;<br>}</pre> | *Step through:* 1) line 16<br>2) `h` ist eine Kopie von `a`; die 50 kamen auf die Kopie. `a` ist immer noch 100.<br>3) Diesmal enthält `h` die Adresse von `a`: Die 50 kamen auf das echte Konto.<br>4) line 19<pre>#include &lt;stdio.h><br><br>struct konto {<br>    int saldo;<br>};<br><br>void einzahlen(struct konto h) {<br>    h.saldo += 50;<br>}<br><br>void einzahlenEcht(struct konto *h) {<br>    h->saldo += 50;<br>}<br><br>int main() {<br>    struct konto a = {100};<br>    einzahlen(a);<br>    einzahlenEcht(&a);<br>    printf("%d\n", a.saldo);<br>    return 0;<br>}</pre> |

### 3. Yapı döndürmek → Eine Struktur zurückgeben

| Türkçe | Deutsch |
|---|---|
| Bir fonksiyon bir yapı da döndürebilir: | Eine Funktion kann auch eine Struktur zurückgeben: |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct nokta {<br>    int x;<br>    int y;<br>};<br><br>struct nokta orta(struct nokta a, struct nokta b) {<br>    struct nokta m = {(a.x + b.x) / 2, (a.y + b.y) / 2};<br>    return m;<br>}<br><br>int main() {<br>    struct nokta p = {0, 0};<br>    struct nokta q = {8, 6};<br>    struct nokta m = orta(p, q);<br>    printf("(%d, %d)\n", m.x, m.y);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct punkt {<br>    int x;<br>    int y;<br>};<br><br>struct punkt mitte(struct punkt a, struct punkt b) {<br>    struct punkt m = {(a.x + b.x) / 2, (a.y + b.y) / 2};<br>    return m;<br>}<br><br>int main() {<br>    struct punkt p = {0, 0};<br>    struct punkt q = {8, 6};<br>    struct punkt m = mitte(p, q);<br>    printf("(%d, %d)\n", m.x, m.y);<br>    return 0;<br>}</pre> |

### 4. Hangisi değişti? → Welche hat sich geändert?

| Türkçe | Deutsch |
|---|---|
| *Predict:* `4 0`<br>Options: 4 0 · 0 0 · 4 4<pre>#include &lt;stdio.h><br><br>struct s {<br>    int n;<br>};<br><br>void f(struct s x) {<br>    x.n = 0;<br>}<br><br>void g(struct s *x) {<br>    x->n = 0;<br>}<br><br>int main() {<br>    struct s a = {4}, b = {4};<br>    f(a);<br>    g(&b);<br>    printf("%d %d\n", a.n, b.n);<br>    return 0;<br>}</pre> | *Predict:* `4 0`<br>Options: 4 0 · 0 0 · 4 4<pre>#include &lt;stdio.h><br><br>struct s {<br>    int n;<br>};<br><br>void f(struct s x) {<br>    x.n = 0;<br>}<br><br>void g(struct s *x) {<br>    x->n = 0;<br>}<br><br>int main() {<br>    struct s a = {4}, b = {4};<br>    f(a);<br>    g(&b);<br>    printf("%d %d\n", a.n, b.n);<br>    return 0;<br>}</pre> |

### 5. Noktayı yazdır → Den Punkt ausgeben

| Türkçe | Deutsch |
|---|---|
| Bir noktayı işaretçiyle alıp yazdıran fonksiyonu ve `main`'i kur. | Baue die Funktion, die einen Punkt über einen Zeiger bekommt und ausgibt, und das `main`, das sie benutzt. |
| *Put the lines in order:*<pre>#include &lt;stdio.h><br>struct nokta {<br>    int x;<br>    int y;<br>};<br>void yaz(struct nokta *p) {<br>    printf("(%d, %d)\n", p->x, p->y);<br>}<br>int main() {<br>    struct nokta a = {2, 5};<br>    yaz(&a);<br>    return 0;<br>}</pre> | *Put the lines in order:*<pre>#include &lt;stdio.h><br>struct punkt {<br>    int x;<br>    int y;<br>};<br>void zeige(struct punkt *p) {<br>    printf("(%d, %d)\n", p->x, p->y);<br>}<br>int main() {<br>    struct punkt a = {2, 5};<br>    zeige(&a);<br>    return 0;<br>}</pre> |

### 6. Neden adres? → Warum eine Adresse?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* 100 alanlı büyük bir yapıyı yalnızca okuyacak bir fonksiyona neden adresini vermek iyi bir fikir?<br>✅ Tüm alanları kopyalamak yerine yalnızca bir adres gider; daha hızlıdır. — Evet. Değiştirmeyecekse `const struct tip *p` yazarak bunu açıkça söyleyebilirsin.<br>◻️ Yapılar fonksiyona başka türlü verilemez. — Verilebilir; kopya olarak gider.<br>◻️ Adres verince yapı küçülür. — Yapı aynı kalır; yalnızca kopyalanmaz. | *Quiz:* Warum ist es eine gute Idee, einer Funktion, die eine große Struktur mit 100 Feldern nur liest, deren Adresse zu übergeben?<br>✅ Statt alle Felder zu kopieren, wird nur eine Adresse übergeben; das ist schneller. — Ja. Wenn sie sie nicht ändert, kannst du das mit `const struct typ *p` deutlich machen.<br>◻️ Anders kann man einer Funktion keine Struktur übergeben. — Doch; sie wird als Kopie übergeben.<br>◻️ Mit der Adresse wird die Struktur kleiner. — Die Struktur bleibt gleich; sie wird nur nicht kopiert. |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `buyut` dikdörtgenin enini ve boyunu iki katına çıkarsın. Çıktı "8 10" olmalı.<br>Expected: `8 10`<pre>#include &lt;stdio.h><br><br>struct dikdortgen {<br>    int en;<br>    int boy;<br>};<br><br>void buyut(struct dikdortgen d) {<br>    d.en = d.en * 2;<br>    d.boy = d.boy * 2;<br>}<br><br>int main() {<br>    struct dikdortgen r = {4, 5};<br>    buyut(r);<br>    printf("%d %d\n", r.en, r.boy);<br>    return 0;<br>}</pre> | *Challenge:* `vergroessere` soll Breite und Höhe des Rechtecks verdoppeln. Die Ausgabe soll „8 10“ sein.<br>Expected: `8 10`<pre>#include &lt;stdio.h><br><br>struct rechteck {<br>    int breite;<br>    int hoehe;<br>};<br><br>void vergroessere(struct rechteck d) {<br>    d.breite = d.breite * 2;<br>    d.hoehe = d.hoehe * 2;<br>}<br><br>int main() {<br>    struct rechteck r = {4, 5};<br>    vergroessere(r);<br>    printf("%d %d\n", r.breite, r.hoehe);<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Yapıyı doğrudan vermek: kopya gider, asıl değişmez.<br>- Adresini vermek (`&a`, `struct tip *p`): fonksiyon asıl yapıyı değiştirebilir.<br>- Fonksiyonlar yapı döndürebilir. | - Eine Struktur direkt übergeben: Eine Kopie wird übergeben, das Original ändert sich nicht.<br>- Ihre Adresse übergeben (`&a`, `struct typ *p`): Die Funktion kann das Original ändern.<br>- Funktionen können Strukturen zurückgeben. |

---

## ch6-t4 · C Unions

### 1. Aynı yeri paylaşan alanlar → Felder, die sich einen Platz teilen

| Türkçe | Deutsch |
|---|---|
| `union` bir yapıya benzer ama tüm alanları **aynı belleği** paylaşır. Boyutu en büyük alanınki kadardır ve bir anda yalnızca bir alan anlamlıdır: en son yazdığın.<br><br>```c<br>union kutu {<br>    int i;<br>    double d;<br>};<br>``` | Eine `union` sieht aus wie eine Struktur, aber alle ihre Felder teilen sich **denselben Speicher**. Sie ist so groß wie ihr größtes Feld, und es gilt immer nur ein Feld: das, in das du zuletzt geschrieben hast.<br><br>```c<br>union kiste {<br>    int i;<br>    double d;<br>};<br>``` |
| *Simpler:* Tek kişilik bir dolap düşün: içine ya ceket ya da şemsiye koyabilirsin; ikisini birden değil. | *Simpler:* Stell dir ein Schließfach vor, in das genau ein Ding passt: eine Jacke oder ein Regenschirm, aber nicht beides. |

### 2. Boyutları karşılaştır → Die Größen vergleichen

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct s {<br>    int i;<br>    double d;<br>};<br><br>union u {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    printf("struct: %zu bayt\n", sizeof(struct s));<br>    printf("union: %zu bayt\n", sizeof(union u));<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct s {<br>    int i;<br>    double d;<br>};<br><br>union u {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    printf("struct: %zu Bytes\n", sizeof(struct s));<br>    printf("union: %zu Bytes\n", sizeof(union u));<br>    return 0;<br>}</pre> |
| `struct` iki alanı yan yana tutar; `union` ise yalnızca en büyüğü kadar yer kaplar. | Eine `struct` hält beide Felder nebeneinander; eine `union` braucht nur so viel Platz wie ihr größtes Feld. |

### 3. Son yazılan kazanır → Das zuletzt Geschriebene gewinnt

| Türkçe | Deutsch |
|---|---|
| *Predict:* `2.5`<br>Options: 3 · 2.5 · 5.5<pre>#include &lt;stdio.h><br><br>union kutu {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    union kutu k;<br>    k.i = 3;<br>    k.d = 2.5;<br>    printf("%.1f\n", k.d);<br>    return 0;<br>}</pre> | *Predict:* `2.5`<br>Options: 3 · 2.5 · 5.5<pre>#include &lt;stdio.h><br><br>union kiste {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    union kiste k;<br>    k.i = 3;<br>    k.d = 2.5;<br>    printf("%.1f\n", k.d);<br>    return 0;<br>}</pre> |
| `k.d = 2.5` yazılınca `k.i`'deki 3'ün üzerine yazıldı. Artık `k.i` anlamsız bir değer tutuyor. | Als `k.d = 2.5` geschrieben wurde, hat es die 3 in `k.i` überschrieben. Jetzt enthält `k.i` einen sinnlosen Wert. |

### 4. Kaç bayt? → Wie viele Bytes?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `union { char c; int i; double d; }` kaç bayt kaplar?<br>✅ En büyük alan kadar: 8 — Evet: alanlar aynı yeri paylaşır; en büyüğü `double` (8 bayt).<br>◻️ Hepsinin toplamı: 13 — Toplam bir `struct` için geçerli olurdu (boşluklarla birlikte daha da büyük).<br>◻️ En küçüğü kadar: 1 — En büyük alan sığmalı. | *Quiz:* Wie viele Bytes belegt `union { char c; int i; double d; }`?<br>✅ So viele wie das größte Feld: 8 — Ja: Die Felder teilen sich denselben Platz; das größte ist das `double` (8 Bytes).<br>◻️ Alle zusammen: 13 — Die Summe gälte für eine `struct` (mit den Lücken sogar noch mehr).<br>◻️ So viele wie das kleinste: 1 — Das größte Feld muss hineinpassen. |

### 5. Etiketli union → Eine union mit Kennzeichen

| Türkçe | Deutsch |
|---|---|
| Hangi alanın geçerli olduğunu hatırlamak için union genellikle bir **etiketle** birlikte kullanılır: | Damit man weiß, welches Feld gerade gilt, benutzt man eine union meist zusammen mit einem **Kennzeichen** (Tag): |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct deger {<br>    char tur;<br>    union {<br>        int i;<br>        double d;<br>    } v;<br>};<br><br>void yaz(struct deger x) {<br>    if (x.tur == 'i') {<br>        printf("%d\n", x.v.i);<br>    } else {<br>        printf("%.2f\n", x.v.d);<br>    }<br>}<br><br>int main() {<br>    struct deger a = {'i', {.i = 42}};<br>    struct deger b = {'d', {.d = 3.75}};<br>    yaz(a);<br>    yaz(b);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct wert {<br>    char art;<br>    union {<br>        int i;<br>        double d;<br>    } v;<br>};<br><br>void zeige(struct wert x) {<br>    if (x.art == 'i') {<br>        printf("%d\n", x.v.i);<br>    } else {<br>        printf("%.2f\n", x.v.d);<br>    }<br>}<br><br>int main() {<br>    struct wert a = {'i', {.i = 42}};<br>    struct wert b = {'d', {.d = 3.75}};<br>    zeige(a);<br>    zeige(b);<br>    return 0;<br>}</pre> |

### 6. Yanlış alan → Das falsche Feld

| Türkçe | Deutsch |
|---|---|
| Bu program anlamsız bir sayı yazıyor. Hatalı satırı bul. | Dieses Programm gibt eine sinnlose Zahl aus. Finde die falsche Zeile. |
| *Spot the bug:* line 11 — En son `d`'ye yazıldı; `i` aynı baytları bir tam sayı gibi okur ve anlamsız bir değer verir. `printf("%.1f\n", k.d);` olmalı.<br>line 10: `d`'ye yazmak doğru; sorun sonra hangi alanın okunduğu.<pre>#include &lt;stdio.h><br><br>union kutu {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    union kutu k;<br>    k.d = 1.5;<br>    printf("%d\n", k.i);<br>    return 0;<br>}</pre> | *Spot the bug:* line 11 — Zuletzt wurde `d` beschrieben; `i` liest dieselben Bytes wie eine ganze Zahl und liefert einen sinnlosen Wert. Es muss `printf("%.1f\n", k.d);` heißen.<br>line 10: In `d` zu schreiben ist richtig; das Problem ist, welches Feld danach gelesen wird.<pre>#include &lt;stdio.h><br><br>union kiste {<br>    int i;<br>    double d;<br>};<br><br>int main() {<br>    union kiste k;<br>    k.d = 1.5;<br>    printf("%d\n", k.i);<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* `tur` 'd' iken `d` alanını iki basamakla yazdır. Çıktı 2.50 olmalı.<br>Expected: `2.50`<pre>#include &lt;stdio.h><br><br>int main() {<br>    char tur = 'd';<br>    union {<br>        int i;<br>        double d;<br>    } v;<br>    v.d = 2.5;<br>    if (tur == 'i') {<br>        printf("%d\n", v.i);<br>    }<br>    return 0;<br>}</pre> | *Challenge:* Wenn `art` gleich 'd' ist, gib das Feld `d` mit zwei Nachkommastellen aus. Die Ausgabe soll 2.50 sein.<br>Expected: `2.50`<pre>#include &lt;stdio.h><br><br>int main() {<br>    char art = 'd';<br>    union {<br>        int i;<br>        double d;<br>    } v;<br>    v.d = 2.5;<br>    if (art == 'i') {<br>        printf("%d\n", v.i);<br>    }<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `union`'ın alanları aynı belleği paylaşır; boyutu en büyük alan kadardır.<br>- Yalnızca en son yazılan alan anlamlıdır.<br>- Hangi alanın geçerli olduğunu bir etiketle (`tur`) takip et. | - Die Felder einer `union` teilen sich denselben Speicher; sie ist so groß wie das größte Feld.<br>- Nur das zuletzt beschriebene Feld gilt.<br>- Merke dir mit einem Kennzeichen (`art`), welches Feld gilt. |

---

## ch6-t5 · C Yapı (Struct) Örnekleri

### 1. Yapı dizileri → Arrays von Strukturen

| Türkçe | Deutsch |
|---|---|
| Bir sınıfın öğrencileri, bir mağazanın ürünleri… Aynı türden birçok kaydı bir **yapı dizisinde** tutarsın: `s[i].puan`, `i`'nci kaydın puanıdır. | Die Schüler einer Klasse, die Produkte eines Ladens … Viele gleichartige Datensätze speicherst du in einem **Array von Strukturen**: `s[i].punkte` sind die Punkte des Datensatzes `i`. |

### 2. Sınıf ortalaması → Der Klassendurchschnitt

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct ogrenci {<br>    char ad[10];<br>    int puan;<br>};<br><br>int main() {<br>    struct ogrenci s[3] = {{"Ece", 70}, {"Can", 90}, {"Ada", 80}};<br>    int toplam = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        printf("%s: %d\n", s[i].ad, s[i].puan);<br>        toplam += s[i].puan;<br>    }<br>    printf("Ortalama: %.1f\n", toplam / 3.0);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct schueler {<br>    char name[10];<br>    int punkte;<br>};<br><br>int main() {<br>    struct schueler s[3] = {{"Ece", 70}, {"Can", 90}, {"Ada", 80}};<br>    int summe = 0;<br>    for (int i = 0; i &lt; 3; i++) {<br>        printf("%s: %d\n", s[i].name, s[i].punkte);<br>        summe += s[i].punkte;<br>    }<br>    printf("Schnitt: %.1f\n", summe / 3.0);<br>    return 0;<br>}</pre> |

### 3. En iyisini bul → Den Besten finden

| Türkçe | Deutsch |
|---|---|
| Şimdiye kadarki en iyinin **indisini** tutup her kaydı onunla karşılaştırıyoruz. | Wir merken uns den **Index** des bisher Besten und vergleichen jeden Datensatz damit. |
| *Step through:* 1) Şimdilik en iyi 0. kayıt: Ece (70).<br>2) line 11<br>3) Can'ın 90'ı > Ece'nin 70'i: doğru.<br>4) line 13<br>5) line 11<br>6) Ada'nın 80'i > Can'ın 90'ı: yanlış.<br>7) line 16<pre>#include &lt;stdio.h><br><br>struct ogrenci {<br>    char ad[10];<br>    int puan;<br>};<br><br>int main() {<br>    struct ogrenci s[3] = {{"Ece", 70}, {"Can", 90}, {"Ada", 80}};<br>    int enIyi = 0;<br>    for (int i = 1; i &lt; 3; i++) {<br>        if (s[i].puan > s[enIyi].puan) {<br>            enIyi = i;<br>        }<br>    }<br>    printf("%s\n", s[enIyi].ad);<br>    return 0;<br>}</pre> | *Step through:* 1) Vorerst ist Datensatz 0 der beste: Ece (70).<br>2) line 11<br>3) Cans 90 > Eces 70: wahr.<br>4) line 13<br>5) line 11<br>6) Adas 80 > Cans 90: falsch.<br>7) line 16<pre>#include &lt;stdio.h><br><br>struct schueler {<br>    char name[10];<br>    int punkte;<br>};<br><br>int main() {<br>    struct schueler s[3] = {{"Ece", 70}, {"Can", 90}, {"Ada", 80}};<br>    int beste = 0;<br>    for (int i = 1; i &lt; 3; i++) {<br>        if (s[i].punkte > s[beste].punkte) {<br>            beste = i;<br>        }<br>    }<br>    printf("%s\n", s[beste].name);<br>    return 0;<br>}</pre> |

### 4. Sırayı düzenle → Die Reihenfolge ändern

| Türkçe | Deutsch |
|---|---|
| Bir kayıttaki alanları büyükten küçüğe sıralamak boşluğu azaltır. Dene: `sizeof` kaça kadar iniyor? | Wenn du die Felder eines Datensatzes von groß nach klein ordnest, werden die Lücken kleiner. Probier es: Wie weit sinkt `sizeof`? |
| *Struct layout:* `struct kayit { char harf; double ortalama; char sinif; int yas; }` | *Struct layout:* `struct eintrag { char buchstabe; double schnitt; char klasse; int alter; }` |

### 5. İlk harf → Der erste Buchstabe

| Türkçe | Deutsch |
|---|---|
| *Predict:* `C 70`<br>Options: C 70 · E 90 · Can 70<pre>#include &lt;stdio.h><br><br>struct ogrenci {<br>    char ad[10];<br>    int puan;<br>};<br><br>int main() {<br>    struct ogrenci s[2] = {{"Ece", 70}, {"Can", 90}};<br>    printf("%c %d\n", s[1].ad[0], s[0].puan);<br>    return 0;<br>}</pre> | *Predict:* `C 70`<br>Options: C 70 · E 90 · Can 70<pre>#include &lt;stdio.h><br><br>struct schueler {<br>    char name[10];<br>    int punkte;<br>};<br><br>int main() {<br>    struct schueler s[2] = {{"Ece", 70}, {"Can", 90}};<br>    printf("%c %d\n", s[1].name[0], s[0].punkte);<br>    return 0;<br>}</pre> |

### 6. Ürünleri yazdır → Die Produkte ausgeben

| Türkçe | Deutsch |
|---|---|
| Bir yapı dizisindeki ürünleri yazdıran programı kur. | Baue das Programm, das die Produkte in einem Array von Strukturen ausgibt. |
| *Put the lines in order:*<pre>#include &lt;stdio.h><br>struct urun {<br>    char ad[10];<br>    int fiyat;<br>};<br>int main() {<br>    struct urun u[2] = {{"Kalem", 5}, {"Defter", 12}};<br>    for (int i = 0; i &lt; 2; i++) {<br>        printf("%s: %d\n", u[i].ad, u[i].fiyat);<br>    }<br>    return 0;<br>}</pre> | *Put the lines in order:*<pre>#include &lt;stdio.h><br>struct produkt {<br>    char name[10];<br>    int preis;<br>};<br>int main() {<br>    struct produkt u[2] = {{"Stift", 5}, {"Heft", 12}};<br>    for (int i = 0; i &lt; 2; i++) {<br>        printf("%s: %d\n", u[i].name, u[i].preis);<br>    }<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* Ürünlerin toplam fiyatını yazdır. Çıktı 17 olmalı.<br>Expected: `17`<pre>#include &lt;stdio.h><br><br>struct urun {<br>    char ad[10];<br>    int fiyat;<br>};<br><br>int main() {<br>    struct urun u[2] = {{"Kalem", 5}, {"Defter", 12}};<br>    int toplam = 0;<br>    for (int i = 0; i &lt; 2; i++) {<br>        toplam++;<br>    }<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Challenge:* Gib den Gesamtpreis der Produkte aus. Die Ausgabe soll 17 sein.<br>Expected: `17`<pre>#include &lt;stdio.h><br><br>struct produkt {<br>    char name[10];<br>    int preis;<br>};<br><br>int main() {<br>    struct produkt u[2] = {{"Stift", 5}, {"Heft", 12}};<br>    int summe = 0;<br>    for (int i = 0; i &lt; 2; i++) {<br>        summe++;<br>    }<br>    printf("%d\n", summe);<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Yapı dizisi: `struct tip ad[n]`, eleman `ad[i].alan`.<br>- "En iyi" gibi aramalarda değeri değil, indisi tutmak işe yarar.<br>- Alanları büyükten küçüğe sıralamak boşluğu azaltır. | - Ein Array von Strukturen: `struct typ name[n]`, Element `name[i].feld`.<br>- Bei Suchen wie „der Beste“ ist es nützlich, den Index statt des Werts zu speichern.<br>- Felder von groß nach klein zu ordnen verkleinert die Lücken. |

---

## ch6-t6 · C Dosya İşleme

### 1. Dosyalar → Dateien

| Türkçe | Deutsch |
|---|---|
| Program bitince değişkenler kaybolur; kalıcı bir şey için [[file\|dosyaya]] yazarsın.<br><br>- `FILE *f = fopen("ad.txt", "w");` açar. Modlar: `"w"` yaz (siler, yoksa oluşturur), `"r"` oku, `"a"` sona ekle.<br>- `fprintf(f, ...)` yazar, `fscanf(f, ...)` ya da `fgets` okur.<br>- `fclose(f);` kapatır.<br><br>Açılamazsa `fopen` `NULL` döndürür. | Wenn ein Programm endet, sind seine Variablen weg; für etwas Dauerhaftes schreibst du in eine [[file\|Datei]].<br><br>- `FILE *f = fopen("name.txt", "w");` öffnet sie. Modi: `"w"` schreiben (leert sie oder legt sie an, wenn es sie nicht gibt), `"r"` lesen, `"a"` am Ende anhängen.<br>- `fprintf(f, ...)` schreibt; `fscanf(f, ...)` oder `fgets` liest.<br>- `fclose(f);` schließt sie.<br><br>Kann sie nicht geöffnet werden, gibt `fopen` `NULL` zurück. |

### 2. Yaz, sonra oku → Schreiben, dann lesen

| Türkçe | Deutsch |
|---|---|
| Dosya paneli, program ilerledikçe dosyanın içinde ne olduğunu gösteriyor. | Der Dateibereich zeigt, was in der Datei steht, während das Programm läuft. |
| *Step through:* 1) `"w"`: dosya boş olarak açıldı (yoksa oluşturuldu).<br>2) line 5<br>3) line 6<br>4) `fclose`: yazılanlar kaydedildi.<br>5) Şimdi okumak için açıldı; okuma dosyanın başından başlar.<br>6) `fscanf` bir kelime ve bir sayı okudu: ilk satır.<br>7) line 12<br>8) line 13<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("notlar.txt", "w");<br>    fprintf(f, "Ali 85\n");<br>    fprintf(f, "Ece 92\n");<br>    fclose(f);<br>    f = fopen("notlar.txt", "r");<br>    char ad[10];<br>    int puan;<br>    fscanf(f, "%s %d", ad, &puan);<br>    printf("%s: %d\n", ad, puan);<br>    fclose(f);<br>    return 0;<br>}</pre> | *Step through:* 1) `"w"`: Die Datei wurde leer geöffnet (oder angelegt, falls es sie nicht gab).<br>2) line 5<br>3) line 6<br>4) `fclose`: Das Geschriebene ist gespeichert.<br>5) Jetzt wird sie zum Lesen geöffnet; gelesen wird ab dem Anfang der Datei.<br>6) `fscanf` hat ein Wort und eine Zahl gelesen: die erste Zeile.<br>7) line 12<br>8) line 13<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("noten.txt", "w");<br>    fprintf(f, "Ali 85\n");<br>    fprintf(f, "Ece 92\n");<br>    fclose(f);<br>    f = fopen("noten.txt", "r");<br>    char name[10];<br>    int punkte;<br>    fscanf(f, "%s %d", name, &punkte);<br>    printf("%s: %d\n", name, punkte);<br>    fclose(f);<br>    return 0;<br>}</pre> |

### 3. Sona ekle → Am Ende anhängen

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("gunluk.txt", "w");<br>    fprintf(f, "Pazartesi: 2 saat\n");<br>    fclose(f);<br><br>    f = fopen("gunluk.txt", "a");<br>    fprintf(f, "Sali: 1 saat\n");<br>    fclose(f);<br><br>    f = fopen("gunluk.txt", "r");<br>    char satir[50];<br>    while (fgets(satir, 50, f) != NULL) {<br>        printf("%s", satir);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("tagebuch.txt", "w");<br>    fprintf(f, "Montag: 2 Stunden\n");<br>    fclose(f);<br><br>    f = fopen("tagebuch.txt", "a");<br>    fprintf(f, "Dienstag: 1 Stunde\n");<br>    fclose(f);<br><br>    f = fopen("tagebuch.txt", "r");<br>    char zeile[50];<br>    while (fgets(zeile, 50, f) != NULL) {<br>        printf("%s", zeile);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> |
| `"a"` yerine `"w"` yazıp çalıştır: Pazartesi satırı kaybolur. | Schreib `"w"` statt `"a"` und führe es aus: Die Montag-Zeile verschwindet. |

### 4. Yeniden w → Noch einmal w

| Türkçe | Deutsch |
|---|---|
| *Predict:* `iki`<br>Options: bir · iki · bir<br>iki<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("a.txt", "w");<br>    fprintf(f, "bir\n");<br>    fclose(f);<br>    f = fopen("a.txt", "w");<br>    fprintf(f, "iki\n");<br>    fclose(f);<br>    f = fopen("a.txt", "r");<br>    char s[10];<br>    fgets(s, 10, f);<br>    printf("%s", s);<br>    fclose(f);<br>    return 0;<br>}</pre> | *Predict:* `zwei`<br>Options: eins · zwei · eins<br>zwei<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("a.txt", "w");<br>    fprintf(f, "eins\n");<br>    fclose(f);<br>    f = fopen("a.txt", "w");<br>    fprintf(f, "zwei\n");<br>    fclose(f);<br>    f = fopen("a.txt", "r");<br>    char s[10];<br>    fgets(s, 10, f);<br>    printf("%s", s);<br>    fclose(f);<br>    return 0;<br>}</pre> |

### 5. Hangi mod? → Welcher Modus?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* Bir kayıt dosyasının sonuna, eskileri silmeden yeni bir satır eklemek istiyorsun. Hangi mod?<br>✅ `"a"` — Evet: "append", yani sona ekle.<br>◻️ `"w"` — `"w"` dosyayı açarken içini siler.<br>◻️ `"r"` — `"r"` yalnızca okur; yazamazsın. | *Quiz:* Du willst am Ende einer Protokolldatei eine neue Zeile hinzufügen, ohne die alten zu löschen. Welcher Modus?<br>✅ `"a"` — Ja: „append“, also am Ende anhängen.<br>◻️ `"w"` — `"w"` leert die Datei beim Öffnen.<br>◻️ `"r"` — `"r"` liest nur; schreiben kannst du nicht. |

### 6. Olmayan dosya → Eine Datei, die es nicht gibt

| Türkçe | Deutsch |
|---|---|
| `yok.txt` diye bir dosya yoksa bu program çöker. Hatalı satırı bul. | Wenn es keine Datei `fehlt.txt` gibt, stürzt dieses Programm ab. Finde die falsche Zeile. |
| *Spot the bug:* line 6 — Dosya açılamazsa `f` `NULL` olur ve `fgets` olmayan bir dosyadan okumaya çalışır. Önce `if (f == NULL) { ... }` ile denetle.<br>line 4: `fopen` doğru; ama başarısız olabilir. Sonucu ne zaman denetliyorsun?<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("yok.txt", "r");<br>    char s[20];<br>    fgets(s, 20, f);<br>    printf("%s", s);<br>    fclose(f);<br>    return 0;<br>}</pre> | *Spot the bug:* line 6 — Kann die Datei nicht geöffnet werden, ist `f` `NULL`, und `fgets` versucht, aus einer Datei zu lesen, die es nicht gibt. Prüfe vorher mit `if (f == NULL) { ... }`.<br>line 4: `fopen` ist richtig, kann aber fehlschlagen. Wann prüfst du das Ergebnis?<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("fehlt.txt", "r");<br>    char s[20];<br>    fgets(s, 20, f);<br>    printf("%s", s);<br>    fclose(f);<br>    return 0;<br>}</pre> |

### 7. Aç ve kapat → Öffnen und schließen

| Türkçe | Deutsch |
|---|---|
| Boşlukları doldur. Doğru olunca program "Yazildi" yazar. | Fülle die Lücken. Wenn es stimmt, gibt das Programm „Geschrieben“ aus. |
| *Fill the gap:* `w`, `fclose`<br>Hints: Yazmak için açıyorsun. · İşin bitince dosyayı kapat.<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("sayilar.txt", "___");<br>    for (int i = 1; i &lt;= 3; i++) {<br>        fprintf(f, "%d\n", i);<br>    }<br>    ___(f);<br>    printf("Yazildi\n");<br>    return 0;<br>}</pre> | *Fill the gap:* `w`, `fclose`<br>Hints: Du öffnest sie zum Schreiben. · Schließe die Datei, wenn du fertig bist.<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("zahlen.txt", "___");<br>    for (int i = 1; i &lt;= 3; i++) {<br>        fprintf(f, "%d\n", i);<br>    }<br>    ___(f);<br>    printf("Geschrieben\n");<br>    return 0;<br>}</pre> |

### 8. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* Dosyaya yazılan üç sayıyı okuyup toplamını yazdır. Çıktı 6 olmalı.<br>Expected: `6`<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("s.txt", "w");<br>    fprintf(f, "1 2 3\n");<br>    fclose(f);<br>    f = fopen("s.txt", "r");<br>    int x, toplam = 0;<br>    fscanf(f, "%d", &x);<br>    toplam += x;<br>    fclose(f);<br>    printf("%d\n", toplam);<br>    return 0;<br>}</pre> | *Challenge:* Lies die drei Zahlen aus der Datei und gib ihre Summe aus. Die Ausgabe soll 6 sein.<br>Expected: `6`<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("s.txt", "w");<br>    fprintf(f, "1 2 3\n");<br>    fclose(f);<br>    f = fopen("s.txt", "r");<br>    int x, summe = 0;<br>    fscanf(f, "%d", &x);<br>    summe += x;<br>    fclose(f);<br>    printf("%d\n", summe);<br>    return 0;<br>}</pre> |

### 9. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - `fopen(ad, mod)` → `FILE *`; başarısızsa `NULL`.<br>- `"w"` siler ve yazar, `"a"` sona ekler, `"r"` okur.<br>- `fprintf` yazar; `fscanf` ve `fgets` okur.<br>- Her `fopen`'ın bir `fclose`'u olsun. | - `fopen(name, modus)` → `FILE *`; `NULL`, wenn es fehlschlägt.<br>- `"w"` leert und schreibt, `"a"` hängt am Ende an, `"r"` liest.<br>- `fprintf` schreibt; `fscanf` und `fgets` lesen.<br>- Zu jedem `fopen` gehört ein `fclose`. |

---

## ch6-t7 · C Dosya Örnekleri

### 1. Dosyayı sonuna kadar oku → Eine Datei bis zum Ende lesen

| Türkçe | Deutsch |
|---|---|
| Bir dosyada kaç satır olduğunu çoğu zaman bilmezsin. İki yaygın kalıp:<br><br>- `while (fgets(satir, boyut, f) != NULL)`: satır satır, dosya bitince `NULL`.<br>- `while (fscanf(f, "%d", &x) == 1)`: `fscanf` okuyabildiği öğe sayısını döndürür; dosya bitince 1 olmaz. | Oft weißt du nicht, wie viele Zeilen eine Datei hat. Zwei verbreitete Muster:<br><br>- `while (fgets(zeile, groesse, f) != NULL)`: Zeile für Zeile; am Dateiende `NULL`.<br>- `while (fscanf(f, "%d", &x) == 1)`: `fscanf` gibt zurück, wie viele Elemente es lesen konnte; am Dateiende ist das nicht 1. |

### 2. Ortalamayı bul → Den Durchschnitt finden

| Türkçe | Deutsch |
|---|---|
| *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("puanlar.txt", "w");<br>    fprintf(f, "70 85 90 60\n");<br>    fclose(f);<br><br>    f = fopen("puanlar.txt", "r");<br>    int x, toplam = 0, adet = 0;<br>    while (fscanf(f, "%d", &x) == 1) {<br>        toplam += x;<br>        adet++;<br>    }<br>    fclose(f);<br>    printf("%d puan, ortalama %.2f\n", adet, (double)toplam / adet);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("punkte.txt", "w");<br>    fprintf(f, "70 85 90 60\n");<br>    fclose(f);<br><br>    f = fopen("punkte.txt", "r");<br>    int x, summe = 0, anzahl = 0;<br>    while (fscanf(f, "%d", &x) == 1) {<br>        summe += x;<br>        anzahl++;<br>    }<br>    fclose(f);<br>    printf("%d Punkte, Schnitt %.2f\n", anzahl, (double)summe / anzahl);<br>    return 0;<br>}</pre> |

### 3. Satırları say → Die Zeilen zählen

| Türkçe | Deutsch |
|---|---|
| `fgets` her turda bir satır okuyor; dosya bitince `NULL` döndürüyor. | `fgets` liest in jeder Runde eine Zeile; am Dateiende gibt es `NULL` zurück. |
| *Step through:* 1) line 4<br>2) line 5<br>3) Okumak için yeniden açıldı.<br>4) `fgets` ilk satırı okudu (sonundaki satır sonuyla birlikte).<br>5) line 11<br>6) line 10<br>7) line 11<br>8) Okunacak satır kalmadı: `fgets` `NULL` döndürdü, döngü bitti.<br>9) line 14<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("liste.txt", "w");<br>    fprintf(f, "elma\narmut\n");<br>    fclose(f);<br>    f = fopen("liste.txt", "r");<br>    char satir[20];<br>    int n = 0;<br>    while (fgets(satir, 20, f) != NULL) {<br>        n++;<br>    }<br>    fclose(f);<br>    printf("%d satir\n", n);<br>    return 0;<br>}</pre> | *Step through:* 1) line 4<br>2) line 5<br>3) Sie wurde zum Lesen erneut geöffnet.<br>4) `fgets` hat die erste Zeile gelesen (mit dem Zeilenumbruch am Ende).<br>5) line 11<br>6) line 10<br>7) line 11<br>8) Keine Zeile mehr zu lesen: `fgets` hat `NULL` zurückgegeben, die Schleife endet.<br>9) line 14<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("liste.txt", "w");<br>    fprintf(f, "Apfel\narmut\n");<br>    fclose(f);<br>    f = fopen("liste.txt", "r");<br>    char zeile[20];<br>    int n = 0;<br>    while (fgets(zeile, 20, f) != NULL) {<br>        n++;<br>    }<br>    fclose(f);<br>    printf("%d Zeilen\n", n);<br>    return 0;<br>}</pre> |

### 4. w sonra a → w, dann a

| Türkçe | Deutsch |
|---|---|
| *Predict:* `A<br>B`<br>Options: A<br>B · B · A<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("g.txt", "w");<br>    fprintf(f, "A\n");<br>    fclose(f);<br>    f = fopen("g.txt", "a");<br>    fprintf(f, "B\n");<br>    fclose(f);<br>    f = fopen("g.txt", "r");<br>    char s[5];<br>    while (fgets(s, 5, f) != NULL) {<br>        printf("%s", s);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> | *Predict:* `A<br>B`<br>Options: A<br>B · B · A<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("g.txt", "w");<br>    fprintf(f, "A\n");<br>    fclose(f);<br>    f = fopen("g.txt", "a");<br>    fprintf(f, "B\n");<br>    fclose(f);<br>    f = fopen("g.txt", "r");<br>    char s[5];<br>    while (fgets(s, 5, f) != NULL) {<br>        printf("%s", s);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> |

### 5. fscanf ne döndürür? → Was gibt fscanf zurück?

| Türkçe | Deutsch |
|---|---|
| *Quiz:* `fscanf(f, "%d %d", &a, &b)` dosyanın sonunda çağrılırsa ne döndürür?<br>✅ Okuyabildiği öğe sayısından azını (dosya bitince `EOF`) — Evet: başarılı okumada 2 döndürür. Bu yüzden döngüde `== 2` diye denetlersin.<br>◻️ Her zaman 0 — Başarılı okumada okunan öğe sayısını döndürür.<br>◻️ Okuduğu sayıların toplamını — Sayıları değişkenlere yazar; döndürdüğü şey kaç tane okuduğudur. | *Quiz:* Was gibt `fscanf(f, "%d %d", &a, &b)` zurück, wenn es am Dateiende aufgerufen wird?<br>✅ Weniger als die Zahl der zu lesenden Elemente (`EOF`, wenn die Datei zu Ende ist) — Ja: Bei erfolgreichem Lesen gibt es 2 zurück. Deshalb prüfst du in der Schleife `== 2`.<br>◻️ Immer 0 — Bei erfolgreichem Lesen gibt es die Zahl der gelesenen Elemente zurück.<br>◻️ Die Summe der gelesenen Zahlen — Es schreibt die Zahlen in die Variablen; zurück gibt es, wie viele es gelesen hat. |

### 6. Kayıtları sakla → Datensätze speichern

| Türkçe | Deutsch |
|---|---|
| Yapılar ve dosyalar birlikte: kayıtları dosyaya yaz, sonra geri oku. | Strukturen und Dateien zusammen: Schreib die Datensätze in eine Datei und lies sie dann wieder ein. |
| *Runnable:* <pre>#include &lt;stdio.h><br><br>struct ogrenci {<br>    char ad[10];<br>    int puan;<br>};<br><br>int main() {<br>    struct ogrenci s[2] = {{"Ece", 70}, {"Can", 90}};<br>    FILE *f = fopen("sinif.txt", "w");<br>    for (int i = 0; i &lt; 2; i++) {<br>        fprintf(f, "%s %d\n", s[i].ad, s[i].puan);<br>    }<br>    fclose(f);<br><br>    f = fopen("sinif.txt", "r");<br>    struct ogrenci o;<br>    while (fscanf(f, "%s %d", o.ad, &o.puan) == 2) {<br>        printf("%s -> %d\n", o.ad, o.puan);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> | *Runnable:* <pre>#include &lt;stdio.h><br><br>struct schueler {<br>    char name[10];<br>    int punkte;<br>};<br><br>int main() {<br>    struct schueler s[2] = {{"Ece", 70}, {"Can", 90}};<br>    FILE *f = fopen("klasse.txt", "w");<br>    for (int i = 0; i &lt; 2; i++) {<br>        fprintf(f, "%s %d\n", s[i].name, s[i].punkte);<br>    }<br>    fclose(f);<br><br>    f = fopen("klasse.txt", "r");<br>    struct schueler o;<br>    while (fscanf(f, "%s %d", o.name, &o.punkte) == 2) {<br>        printf("%s -> %d\n", o.name, o.punkte);<br>    }<br>    fclose(f);<br>    return 0;<br>}</pre> |

### 7. Kendin dene → Probier es selbst

| Türkçe | Deutsch |
|---|---|
| *Challenge:* Dosyadaki sayıların en büyüğünü yazdır. Çıktı 9 olmalı.<br>Expected: `9`<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("n.txt", "w");<br>    fprintf(f, "4 9 2\n");<br>    fclose(f);<br>    f = fopen("n.txt", "r");<br>    int x, enBuyuk = 0;<br>    while (fscanf(f, "%d", &x) == 1) {<br>        enBuyuk = x;<br>    }<br>    fclose(f);<br>    printf("%d\n", enBuyuk);<br>    return 0;<br>}</pre> | *Challenge:* Gib die größte Zahl aus der Datei aus. Die Ausgabe soll 9 sein.<br>Expected: `9`<pre>#include &lt;stdio.h><br><br>int main() {<br>    FILE *f = fopen("n.txt", "w");<br>    fprintf(f, "4 9 2\n");<br>    fclose(f);<br>    f = fopen("n.txt", "r");<br>    int x, groesste = 0;<br>    while (fscanf(f, "%d", &x) == 1) {<br>        groesste = x;<br>    }<br>    fclose(f);<br>    printf("%d\n", groesste);<br>    return 0;<br>}</pre> |

### 8. Özet → Zusammenfassung

| Türkçe | Deutsch |
|---|---|
| - Satır satır: `while (fgets(...) != NULL)`.<br>- Değer değer: `while (fscanf(...) == okunacak_sayi)`.<br>- Yapıları `fprintf` ile satır satır yazıp `fscanf` ile geri okuyabilirsin. | - Zeile für Zeile: `while (fgets(...) != NULL)`.<br>- Wert für Wert: `while (fscanf(...) == anzahl_werte)`.<br>- Strukturen kannst du mit `fprintf` zeilenweise schreiben und mit `fscanf` wieder einlesen. |
| *In your own words:* Bir programın verilerini dosyaya yazması neden önemli? Kendi hayatından bir örnek ver. | *In your own words:* Warum ist es wichtig, dass ein Programm seine Daten in eine Datei schreiben kann? Nenne ein Beispiel aus deinem Alltag. |

---

**Total:** 36 lessons, 297 cards.
