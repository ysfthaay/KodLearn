# Lessons — Türkçe (review)

**Status:** draft by Claude, waiting for Yusuf's review · **Plan:** `docs/lessons-plan.md` (decision 4)

Source: `content/lessons/tr/*.json`, generated into this file by `node content/generate.mjs`. Write notes straight into this file or tell Claude; Claude carries them into the JSON.

---

## ch1-t1 · C Dilini Tanıyalım

### Kart 1: C nedir?

C bir programlama dilidir. 1972'de Bell Labs'te **Dennis Ritchie** tarafından geliştirildi.

C hızlıdır ve bilgisayarın donanımına yakındır. Bu yüzden işletim sistemleri (örneğin Linux), oyun motorları ve çamaşır makinesi gibi cihazlardaki küçük bilgisayarlar çoğunlukla C ile yazılır.

*Simpler explanation:* C, bilgisayara ne yapacağını söylediğimiz bir dildir. Hızlıdır; telefonlarda, oyunlarda ve ev aletlerinde çalışan programlar çoğu zaman C ile yazılır.

### Kart 2: Neden C öğrenmeli?

- Bilgisayarın belleği nasıl kullandığını adım adım görürsün.
- C++, Java ve Python gibi birçok dil C'den etkilenmiştir; C'yi bilen onları daha kolay öğrenir.
- Küçük ve sade bir dildir: az kural, çok pratik.

### Kart 3: İlk programın

Çoğu programcı yeni bir dile ekrana bir selam yazdırarak başlar. C'de bu program şöyle görünür:

*Runnable:*

```c
#include <stdio.h>

int main() {
    printf("Merhaba Dunya!\n");
    return 0;
}
```

Program çalışınca ekranda `Merhaba Dunya!` yazar. **Çalıştır**'a basıp dene; istersen metni değiştirip tekrar çalıştır.

### Kart 4: Satır satır

```c
#include <stdio.h>

int main() {
    printf("Merhaba Dunya!\n");
    return 0;
}
```

- `#include <stdio.h>`: ekrana yazmak için gereken araçları (`printf` gibi) programa ekler.
- `int main()`: programın başladığı yer. Her C programında bir `main` vardır.
- `printf("...")`: tırnak içindeki metni ekrana yazar. `\n` satır sonu demektir.
- `return 0;`: programın sorunsuz bittiğini söyler.
- `{ }` süslü parantezler bir bloğun başını ve sonunu gösterir; `;` her komutun sonuna gelir.

*Quiz:* `printf` içindeki `\n` ne yapar?

- ✅ Yeni bir satıra geçer. — `\n` "satır sonu" karakteridir; sonra yazılanlar bir alt satırda başlar.
- ◻️ Ekrana ters bölü ve n harfi yazar. — Ters bölü bir kaçış işaretidir: `\n` iki harf değil, tek bir özel karakterdir.
- ◻️ Programı bitirir. — Programı bitiren `return 0;` satırıdır; `\n` sadece satır atlar.

### Kart 5: Önce düşün

Çalıştırmadan önce düşün: iki `printf` arka arkaya ne yazar?

*Predict:* output `C ogreniyorum`

Options: `C↵ogreniyorum` · `C ogreniyorum` · `Cogreniyorum`

```c
#include <stdio.h>

int main() {
    printf("C ");
    printf("ogreniyorum\n");
    return 0;
}
```

### Kart 6: Kendin dene

Şimdi küçük bir değişiklik yap. Sadece tırnak içindeki metni değiştirmen yeterli.

*Challenge:* Programı, ekrana Merhaba KodLearn! yazacak şekilde değiştir.

Expected output: `Merhaba KodLearn!`

```c
#include <stdio.h>

int main() {
    printf("Merhaba Dunya!\n");
    return 0;
}
```

### Kart 7: Eksik parçalar

Eksik iki parçayı yaz, sonra **Kontrol et**'e bas.

*Fill the gap:* answers `stdio.h`, `printf`

Hints: İlk boşluk, ekrana yazma araçlarını getiren kütüphanenin adı. · İkinci boşluk, ekrana metin yazan fonksiyon.

```c
#include <___>

int main() {
    ___("Merhaba!\n");
    return 0;
}
```

### Kart 8: Bir şey eksik

Bu program derlenmiyor. Hangi satırda bir şey eksik?

*Spot the bug:* line 4 — 4. satırın sonunda `;` eksik. C'de her komut noktalı virgülle biter.

- line 1: Bu satır doğru: `stdio.h` eklenmiş.
- line 3: `main` doğru yazılmış; süslü parantez de açılmış.
- line 5: `return 0;` doğru, sonunda `;` var.

```c
#include <stdio.h>

int main() {
    printf("Merhaba Dunya!\n")
    return 0;
}
```

### Kart 9: Kod nasıl çalışır?

Bilgisayar C kodunu doğrudan anlamaz. [[compiler|Derleyici]] denen bir program (örneğin `gcc`) kodunu bilgisayarın anladığı makine koduna çevirir; sonra bu kod çalışır.

KodLearn bunu senin için yapar: editörde **Çalıştır**'a bastığında kodun derlenir ve çalıştırılır. Bir yazım hatası varsa derleyici hangi satırda olduğunu söyler.

*Simpler explanation:* Sen C ile yazarsın, bilgisayar başka bir dil konuşur. **Derleyici** bir çevirmen gibidir: senin kodunu bilgisayarın diline çevirir.

*In your own words (Koda gives feedback):* **Derleyici** ne iş yapar? Bir arkadaşına anlatır gibi bir iki cümleyle yaz.

### Kart 10: Özet

- C, hızlı ve donanıma yakın bir programlama dilidir.
- Her C programı [[main|main]] fonksiyonundan başlar.
- `printf` ekrana yazar, `\n` yeni satıra geçer.
- Derleyici kodu çalıştırılabilir hâle getirir.

Sıradaki adım: ilk problemi çözerek kendi `printf` satırını yaz.

---

## ch1-t2 · C Anahtar Kelimeler ve Tanımlayıcılar — *draft, waiting for review; English and German follow*

### Kart 1: C'nin ayrılmış kelimeleri

C bazı kelimeleri kendine ayırmıştır. Bunlara [[keyword|anahtar kelime]] (keyword) denir. Her birinin sabit bir anlamı vardır; onları başka bir şeyin adı olarak kullanamazsın.

Bugüne kadar gördüğün `int` ve `return` birer anahtar kelimedir.

### Kart 2: Sık gördüğün anahtar kelimeler

```c
#include <stdio.h>

int main() {
    int sayi = 7;
    if (sayi > 5) {
        printf("Buyuk\n");
    } else {
        printf("Kucuk\n");
    }
    return 0;
}
```

- `int`, `float`, `char`: veri tipleri.
- `if`, `else`: karar verme.
- `for`, `while`: tekrar (döngü).
- `return`: fonksiyondan çıkıp bir değer döndürme.

Editör anahtar kelimeleri farklı renkte gösterir; bu, onları tanımana yardım eder.

### Kart 3: Tanımlayıcı nedir?

Senin verdiğin isimlere [[identifier|tanımlayıcı]] (identifier) denir: değişkenlerin, fonksiyonların adları.

Aşağıdaki programda `yas`, `boy` ve `main` birer tanımlayıcıdır.

```c
#include <stdio.h>

int main() {
    int yas = 20;
    float boy = 1.75;
    printf("%d %.2f\n", yas, boy);
    return 0;
}
```

### Kart 4: İsim verme kuralları

- Harfle ya da alt çizgiyle (`_`) başlar, rakamla başlamaz.
- Harf, rakam ve `_` içerebilir; boşluk içeremez.
- Bir anahtar kelime olamaz (`int` adında bir değişken olmaz).
- Büyük ve küçük harf farklıdır: `sayi` ile `Sayi` iki ayrı isimdir.
- Türkçe karakterleri (ç, ğ, ı, ö, ş, ü) kullanma; `ogrenci` gibi yaz.

*Quiz:* Hangisi geçerli bir tanımlayıcıdır?

- ✅ `ogrenci_sayisi` — Harfle başlıyor; yalnızca harf ve `_` içeriyor.
- ◻️ `2sayi` — Tanımlayıcılar rakamla başlayamaz.
- ◻️ `int` — `int` bir anahtar kelime; isim olarak kullanılamaz.
- ◻️ `toplam puan` — İsimde boşluk olamaz; `toplam_puan` yazabilirsin.

### Kart 5: Büyük harf, küçük harf

C, harflerin büyük ya da küçük olmasını önemser. Çalıştırmadan önce tahmin et:

*Predict:* output `1 2`

Options: `1 1` · `1 2` · `2 2`

```c
#include <stdio.h>

int main() {
    int sayi = 1;
    int Sayi = 2;
    printf("%d %d\n", sayi, Sayi);
    return 0;
}
```

### Kart 6: Bir isim yanlış

Bu program derlenmiyor. Sorun hangi satırda?

*Spot the bug:* line 5 — `float` bir anahtar kelime; değişken adı olarak kullanılamaz. Örneğin `int adet = 3;` yazabilirsin.

- line 4: `yas` geçerli bir isim: harfle başlıyor.
- line 6: Bu `printf` satırı doğru.

```c
#include <stdio.h>

int main() {
    int yas = 20;
    int float = 3;
    printf("%d\n", yas);
    return 0;
}
```

### Kart 7: İyi isimler seç

Kurallara uyan her isim çalışır, ama iyi bir isim kodu okumayı kolaylaştırır.

- `x` yerine `ogrenci_sayisi` ne tuttuğunu söyler.
- Çok kısa ya da çok uzun isimlerden kaçın.
- Bir yazım biçimi seç ve ona sadık kal: `toplam_puan` ya da `toplamPuan`.

### Kart 8: Özet

- Anahtar kelimeler C'ye aittir: `int`, `if`, `return`…
- Tanımlayıcılar senin verdiğin isimlerdir.
- İsimler harf ya da `_` ile başlar, boşluk içermez, anahtar kelime olamaz.
- `sayi` ile `Sayi` farklıdır.

---

## ch1-t3 · Değişkenler ve Sabitler — *draft, waiting for review; English and German follow*

### Kart 1: Değişken nedir?

Bir [[variable|değişken]], bellekte bir değer tutan, adı olan bir kutudur. Bir değişkeni kullanmadan önce tanımlarsın: önce tipini, sonra adını, istersen bir ilk değer yazarsın.

`int yas = 20;` → tipi `int`, adı `yas`, değeri `20`.

*Simpler explanation:* Değişken, üstünde isim yazan bir kutu gibidir. Kutunun içine bir sayı koyarsın; sonra o sayıyı ismiyle çağırırsın.

Bellekte nasıl göründüğüne bak. Her değişkenin bir adı, bir tipi, bir değeri ve bir [[address|adresi]] vardır. Adres, kutunun [[memory|bellekteki]] yeridir.

*Step through (3 steps):*

1. line 4 — main(yas=20) · Bellekte `yas` adında 4 baytlık bir kutu açıldı ve içine 20 kondu. Kutunun adresi `0x10`.
2. line 5 — main(yas=21) · Aynı kutuya 21 yazıldı. Kutu ve adres aynı kaldı; sadece içindeki değer değişti.
3. line 6 — main(yas=21) · prints `21↵` · `printf` kutudaki değeri okudu ve yazdı.

```c
#include <stdio.h>

int main() {
    int yas = 20;
    yas = 21;
    printf("%d\n", yas);
    return 0;
}
```

*In your own words (Koda gives feedback):* Değişken nedir? Kendi cümlenle, bir arkadaşına anlatır gibi yaz.

### Kart 2: İlk değişkenin

*Runnable:*

```c
#include <stdio.h>

int main() {
    int yas = 20;
    printf("Yasim: %d\n", yas);
    return 0;
}
```

`%d`, `printf`'e "buraya bir tam sayı gelecek" der; virgülden sonraki `yas` o sayıyı verir. Değeri değiştirip tekrar çalıştır.

### Kart 3: Değeri değiştirmek

Bir değişkene `=` ile yeni bir değer verebilirsin; eski değer silinir. Tahmin et:

*Predict:* output `25`

Options: `10` · `25` · `35`

```c
#include <stdio.h>

int main() {
    int puan = 10;
    puan = 25;
    printf("%d\n", puan);
    return 0;
}
```

### Kart 4: Kendisiyle güncellemek

`sayac = sayac + 2;` önce sağ tarafı hesaplar, sonra sonucu `sayac`'a yazar. Bu kez tahminini kendin yaz:

*Predict:* output `10` (typed)

```c
#include <stdio.h>

int main() {
    int sayac = 3;
    sayac = sayac + 2;
    sayac = sayac * 2;
    printf("%d\n", sayac);
    return 0;
}
```

Şimdi adım adım izle: her satırda değişkenler nasıl değişiyor?

*Step through (5 steps):*

1. line 4 — main(sayac=3) · `sayac` 3 değeriyle oluşturuldu.
2. line 5 — main(sayac=5) · Önce sağ taraf hesaplandı: 3 + 2 = 5. Sonuç `sayac`'a yazıldı.
3. line 6 — main(sayac=10) · 5 * 2 = 10. Eski değer silindi.
4. line 7 — main(sayac=10) · prints `10↵` · `printf`, `sayac`'ın şu anki değerini yazdı.
5. line 8 — main(sayac=10) · `return 0;` ile program bitti.

```c
#include <stdio.h>

int main() {
    int sayac = 3;
    sayac = sayac + 2;
    sayac = sayac * 2;
    printf("%d\n", sayac);
    return 0;
}
```

### Kart 5: Kendin dene

*Challenge:* `elma` değişkeninin değerini 8 yap; program `Elma: 8` yazsın.

Expected output: `Elma: 8`

```c
#include <stdio.h>

int main() {
    int elma = 3;
    printf("Elma: %d\n", elma);
    return 0;
}
```

### Kart 6: Sabitler

Bazı değerler hiç değişmez: haftadaki gün sayısı, pi sayısı. Bunlar için [[constant|sabit]] kullanırsın:

- `const int HAFTA = 7;` değiştirilemeyen bir değişken.
- `#define PI 3.14` derlemeden önce her `PI`'yi `3.14` ile değiştirir.

Sabit isimleri genelde BÜYÜK harfle yazılır; böylece kodda hemen fark edilir.

*Runnable:*

```c
#include <stdio.h>
#define PI 3.14

int main() {
    const int HAFTA = 7;
    printf("Bir haftada %d gun var.\n", HAFTA);
    printf("Pi yaklasik %.2f\n", PI);
    return 0;
}
```

### Kart 7: Bir sabit değişmez

Bu program derlenmiyor. Hangi satır bir kuralı bozuyor?

*Spot the bug:* line 6 — `max` bir `const`: değeri tanımlandıktan sonra değiştirilemez. Değişmesi gerekiyorsa `const` yazma.

- line 4: `const` tanımı doğru; ilk değer burada verilir.
- line 5: `sayi` sıradan bir değişken, sorun yok.

```c
#include <stdio.h>

int main() {
    const int max = 100;
    int sayi = 50;
    max = 200;
    printf("%d %d\n", max, sayi);
    return 0;
}
```

### Kart 8: İlk değer vermezsen?

*Quiz:* İlk değer vermeden tanımlanan bir yerel değişkenin (`int x;`) değeri nedir?

- ✅ Belirsizdir: içinde rastgele bir sayı olabilir. — C yerel değişkenleri kendiliğinden sıfırlamaz. Kullanmadan önce mutlaka bir değer ver.
- ◻️ Her zaman 0 olur. — Bazen 0 görünebilir, ama buna güvenemezsin.
- ◻️ Program derlenmez. — Genellikle derlenir; sorun çalışırken yanlış sonuç olarak çıkar.

### Kart 9: Özet

- Değişken: tipi, adı ve değeri olan bir kutu (`int yas = 20;`).
- `=` yeni değer verir; `sayac = sayac + 1` kendini günceller.
- Sabitler değişmez: `const` ya da `#define`.
- Bir değişkeni kullanmadan önce mutlaka ilk değer ver.

---

## ch1-t4 · C Veri Tipleri — *draft, waiting for review; English and German follow*

### Kart 1: Neden tipler var?

Her değişkenin bir [[data-type|tipi]] vardır. Tip, değişkenin ne tür bir değer tuttuğunu ve bellekte ne kadar yer kapladığını söyler: tam sayı mı, ondalıklı sayı mı, tek bir karakter mi?

### Kart 2: Temel tipler

- `int`: tam sayı (`42`, `-7`). `printf`'te `%d`.
- `float`: ondalıklı sayı (`1.75`). `printf`'te `%f`.
- `double`: daha hassas ondalıklı sayı. `printf`'te `%f`, `scanf`'te `%lf`.
- `char`: tek bir karakter, tek tırnakla (`'K'`). `printf`'te `%c`.

*Runnable:*

```c
#include <stdio.h>

int main() {
    int yas = 20;
    float boy = 1.75;
    char harf = 'K';
    printf("Yas: %d\n", yas);
    printf("Boy: %.2f\n", boy);
    printf("Harf: %c\n", harf);
    return 0;
}
```

### Kart 3: Tam sayı bölmesi

İki `int`'i böldüğünde sonuç da `int` olur: küsurat atılır. Tahmin et:

*Predict:* output `3`

Options: `3` · `3.5` · `4`

```c
#include <stdio.h>

int main() {
    printf("%d\n", 7 / 2);
    return 0;
}
```

### Kart 4: Ondalıklı bölme

Sayılardan biri ondalıklıysa (`7.0`) bölme de ondalıklı yapılır. `%.1f` virgülden sonra bir basamak gösterir. Tahminini yaz:

*Predict:* output `3.5` (typed)

```c
#include <stdio.h>

int main() {
    printf("%.1f\n", 7.0 / 2);
    return 0;
}
```

### Kart 5: Kaç bayt?

`sizeof` bir tipin bellekte kaç [[byte|bayt]] kapladığını söyler. Sonuçlar bilgisayara göre değişebilir; çoğu bilgisayarda `int` 4 bayttır.

*Runnable:*

```c
#include <stdio.h>

int main() {
    printf("char:   %zu bayt\n", sizeof(char));
    printf("int:    %zu bayt\n", sizeof(int));
    printf("float:  %zu bayt\n", sizeof(float));
    printf("double: %zu bayt\n", sizeof(double));
    return 0;
}
```

Şimdi bu kutuları bellekte yan yana gör. Her kutunun boyu tipine göre değişir.

*Step through (4 steps):*

1. line 4 — main(harf='K') · `harf` 1 bayt kaplar: adresi `0x10`.
2. line 5 — main(harf='K', yas=20) · `yas` 4 bayt kaplar. `0x11`'den değil `0x14`'ten başladı: bilgisayar `int`'leri 4'ün katı olan adreslere koymayı sever.
3. line 6 — main(harf='K', yas=20, boy=1.75) · `boy` 8 bayt kaplar ve `0x18`'den başlar.
4. line 7 — main(harf='K', yas=20, boy=1.75) · prints `1 4 8↵` · `sizeof` her kutunun boyunu verdi: 1, 4 ve 8 bayt.

```c
#include <stdio.h>

int main() {
    char harf = 'K';
    int yas = 20;
    double boy = 1.75;
    printf("%zu %zu %zu\n", sizeof harf, sizeof yas, sizeof boy);
    return 0;
}
```

### Kart 6: Doğru format tutucu

Her tipin kendi format tutucusu vardır. Boşlukları doldur:

*Fill the gap:* answers `d / i`, `f`

Hints: Tam sayılar için `printf`'te kullandığın harfi hatırla. · Ondalıklı sayılar için kullanılan harf `float` kelimesinin ilk harfi.

```c
#include <stdio.h>

int main() {
    int adet = 3;
    float fiyat = 2.5;
    printf("%___ adet\n", adet);
    printf("%.2___ TL\n", fiyat);
    return 0;
}
```

### Kart 7: Tek tırnak, çift tırnak

*Quiz:* Hangisi bir `char` değeridir?

- ✅ `'A'` — Tek tırnak, tek bir karakter demektir.
- ◻️ `"A"` — Çift tırnak bir metindir (string), tek karakter değil.
- ◻️ `A` — Tırnaksız `A`, bir değişkenin adı gibi okunur.

### Kart 8: Özet

- `int` tam sayı, `float`/`double` ondalıklı sayı, `char` tek karakter tutar.
- Format tutucular: `%d`, `%f`, `%c`.
- İki tam sayının bölmesi küsuratı atar: `7 / 2` → `3`.
- `sizeof` bir tipin kaç bayt olduğunu söyler.

---

## ch1-t5 · C Giriş / Çıkış — *draft, waiting for review; English and German follow*

### Kart 1: printf ile yazdırmak

`printf` ekrana yazar. Metnin içine [[format-specifier|format tutucular]] koyarsın; virgülden sonra gelen değerler sırayla onların yerine geçer.

*Runnable:*

```c
#include <stdio.h>

int main() {
    int a = 4;
    int b = 6;
    printf("%d ile %d toplami %d\n", a, b, a + b);
    return 0;
}
```

### Kart 2: Biçimle oyna

Format tutucuya bir sayı ekleyerek çıktının genişliğini ve kaç basamak gösterileceğini seçebilirsin:

- `%5d`: en az 5 karakter, sağa yaslı
- `%-5d`: en az 5 karakter, sola yaslı
- `%.2f`: noktadan sonra 2 basamak

Bir biçim seç, değeri değiştir ve çıktının nasıl değiştiğine bak.

*printf bench:* `%d` `%5d` `%-5d` `%05d` `%f` `%.2f` `%8.3f` `%c` `%s` `%10s` `%-10s`

*Simpler explanation:* Sayıdan önce yazdığın genişlik, çıktıya ayrılan yer gibidir. Sayı kısa kalırsa boş yerler boşlukla dolar.

### Kart 3: Özel karakterler

Bazı karakterler ters bölüyle yazılır:

- `\n` yeni satır
- `\t` sekme (tab)
- `\\` ters bölü
- `%%` yüzde işareti (çünkü tek `%` bir format tutucuyu başlatır)

Tahmin et:

*Predict:* output `100%`

Options: `100%%` · `100%` · `100`

```c
#include <stdio.h>

int main() {
    printf("100%%\n");
    return 0;
}
```

### Kart 4: scanf ile okumak

`scanf` klavyeden okur. `&` işareti, okunan değerin hangi değişkene yazılacağını söyler (değişkenin [[address|adresi]]).

**Çalıştır**'a bas: program senden bir sayı isteyecek. Terminaldeki kutuya yaz ve Enter'a bas.

*Runnable:*

```c
#include <stdio.h>

int main() {
    int yas = 0;
    printf("Yasini gir: ");
    scanf("%d", &yas);
    printf("Gelecek yil %d olacaksin.\n", yas + 1);
    return 0;
}
```

### Kart 5: & unutulmasın

Bu program bir sayı okuyup iki katını yazmalı, ama bir satırda önemli bir şey eksik.

*Spot the bug:* line 6 — `scanf` değerin yazılacağı adresi ister: `&sayi` yazılmalı. `&` olmadan program çökebilir.

- line 5: Kullanıcıya ne yazacağını söyleyen satır; doğru.
- line 7: İki katını yazdıran satır doğru.

```c
#include <stdio.h>

int main() {
    int sayi = 0;
    printf("Bir sayi gir: ");
    scanf("%d", sayi);
    printf("%d\n", sayi * 2);
    return 0;
}
```

### Kart 6: Ondalıklı bir sayı oku

*Fill the gap:* answers `f`, `&`

Hints: `float` okurken kullanılan harf, yazdırırken kullandığınla aynı. · İkinci boşluk, değişkenin adresini veren işaret.

```c
#include <stdio.h>

int main() {
    float boy = 0;
    printf("Boyunu gir: ");
    scanf("%___", ___boy);
    printf("Boyun %.2f\n", boy);
    return 0;
}
```

### Kart 7: Doğru tutucu

*Quiz:* `double` tipinde bir değişkeni `scanf` ile okurken hangi format tutucuyu kullanırsın?

- ✅ `%lf` — `scanf` `double` için `%lf` ister (`printf`'te `%f` yeterli).
- ◻️ `%d` — `%d` tam sayılar içindir.
- ◻️ `%c` — `%c` tek bir karakter okur.

### Kart 8: Kendin dene

*Challenge:* Programı `4 + 6 = 10` yazacak şekilde değiştir. Sonucu elle yazma; `a + b` kullan.

Expected output: `4 + 6 = 10`

```c
#include <stdio.h>

int main() {
    int a = 4;
    int b = 6;
    printf("%d\n", a);
    return 0;
}
```

### Kart 9: Özet

- `printf` yazar, `scanf` okur.
- Format tutucular değerlerin yerini gösterir: `%d`, `%f`, `%c`, `%lf` (`scanf` ile `double`).
- `scanf`'te değişkenin önüne `&` koy.
- `\n` yeni satır, `%%` yüzde işareti.

---

## ch1-t6 · C Operatörleri — *draft, waiting for review; English and German follow*

### Kart 1: Aritmetik operatörler

- `+` toplama, `-` çıkarma, `*` çarpma, `/` bölme
- `%` [[modulo|kalan (mod)]]: bölmeden kalan sayı

*Simpler explanation:* Operatörler hesap makinesinin tuşları gibidir: `+` toplar, `-` çıkarır, `*` çarpar, `/` böler. `%` ise bölmeden ne kaldığını söyler: 7 elmayı 2 kişiye paylaştırınca 1 elma kalır.

*Runnable:*

```c
#include <stdio.h>

int main() {
    int a = 17;
    int b = 5;
    printf("%d + %d = %d\n", a, b, a + b);
    printf("%d - %d = %d\n", a, b, a - b);
    printf("%d * %d = %d\n", a, b, a * b);
    printf("%d / %d = %d\n", a, b, a / b);
    printf("%d %% %d = %d\n", a, b, a % b);
    return 0;
}
```

### Kart 2: Kalan operatörü

`%` bölmeden kalanı verir. Bir sayının çift olup olmadığını anlamanın en kolay yolu budur: `sayi % 2` 0 ise sayı çifttir. Tahmin et:

*Predict:* output `2`

Options: `2` · `3` · `3.4`

```c
#include <stdio.h>

int main() {
    printf("%d\n", 17 % 5);
    return 0;
}
```

### Kart 3: İşlem önceliği

C'de de matematikteki gibi bir [[precedence|işlem önceliği]] vardır: `*`, `/` ve `%`, `+` ve `-`'den önce yapılır. Önce yapılmasını istediğin işlemi paranteze al. Tahmin et:

*Predict:* output `14`

Options: `20` · `14` · `24`

```c
#include <stdio.h>

int main() {
    printf("%d\n", 2 + 3 * 4);
    return 0;
}
```

Şimdi C'nin bir ifadeyi hangi sırayla hesapladığını adım adım izle. Kendi ifadeni de yazabilirsin.

*Operator precedence:* `2 + 3 * 4` · `(2 + 3) * 4` · `10 - 4 - 3` · `7 / 2 * 2` · `10 % 3 + 1` · `1 + 2 < 4`

### Kart 4: Karşılaştırma

`==` eşit mi, `!=` eşit değil mi, `<`, `>`, `<=`, `>=`. Sonuç doğruysa `1`, yanlışsa `0` olur. Tahmin et:

*Predict:* output `1`

Options: `1` · `0` · `true`

```c
#include <stdio.h>

int main() {
    printf("%d\n", 5 > 3);
    return 0;
}
```

### Kart 5: = ile ==

*Quiz:* `x = 5` ile `x == 5` arasındaki fark nedir?

- ✅ `=` atama yapar, `==` karşılaştırır. — `x = 5` x'e 5 yazar; `x == 5` x 5 mi diye sorar ve 1 ya da 0 verir.
- ◻️ İkisi aynıdır. — Çok sık yapılan bir hata: `if (x = 5)` karşılaştırma değil, atamadır.
- ◻️ `==` atama yapar, `=` karşılaştırır. — Tam tersi: atama tek `=`, karşılaştırma çift `==`.

*In your own words (Koda gives feedback):* `=` ile `==` arasındaki farkı kendi cümlenle anlat.

### Kart 6: Mantıksal operatörler

- `&&` ve: iki koşul da doğruysa doğru.
- `||` veya: koşullardan biri doğruysa doğru.
- `!` değil: doğruyu yanlış, yanlışı doğru yapar.

*Runnable:*

```c
#include <stdio.h>

int main() {
    int yas = 20;
    int bilet = 1;
    printf("Girebilir mi? %d\n", yas >= 18 && bilet == 1);
    printf("Indirim var mi? %d\n", yas < 12 || yas > 65);
    return 0;
}
```

### Kart 7: Kısaltmalar

`x += 3` demek `x = x + 3` demektir. `x++` x'i bir artırır. Tahminini yaz:

*Predict:* output `9` (typed)

```c
#include <stdio.h>

int main() {
    int x = 5;
    x += 3;
    x++;
    printf("%d\n", x);
    return 0;
}
```

Şimdi adım adım izle: her satırda değişkenler nasıl değişiyor?

*Step through (5 steps):*

1. line 4 — main(x=5) · `x` 5 ile başladı.
2. line 5 — main(x=8) · `x += 3`, `x = x + 3` demektir: 5 + 3 = 8.
3. line 6 — main(x=9) · `x++` x'i bir artırdı.
4. line 7 — main(x=9) · prints `9↵` · `printf` 9 yazdı.
5. line 8 — main(x=9) · Program bitti.

```c
#include <stdio.h>

int main() {
    int x = 5;
    x += 3;
    x++;
    printf("%d\n", x);
    return 0;
}
```

### Kart 8: Çift mi?

*Fill the gap:* answers `%`

Hints: Bölmeden kalanı veren operatörü düşün.

```c
#include <stdio.h>

int main() {
    int sayi = 14;
    if (sayi ___ 2 == 0) {
        printf("Cift\n");
    }
    return 0;
}
```

### Kart 9: Özet

- Aritmetik: `+ - * / %`.
- `*`, `/`, `%` önce yapılır; parantez sırayı değiştirir.
- Karşılaştırma `1` ya da `0` verir; `==` karşılaştırma, `=` atamadır.
- Mantıksal: `&&`, `||`, `!`.
- `x += 3`, `x++` kısaltmalardır.

---

## ch1-t7 · C Programlamaya Giriş Örnekleri — *draft, waiting for review; English and German follow*

### Kart 1: Öğrendiklerini birleştir

Bu bölümde değişkenleri, tipleri, `printf`/`scanf`'i ve operatörleri gördün. Şimdi bunları küçük programlarda birlikte kullanacaksın.

### Kart 2: Dikdörtgenin alanı

*Runnable:*

```c
#include <stdio.h>

int main() {
    int en = 8;
    int boy = 5;
    int alan = en * boy;
    printf("Alan: %d\n", alan);
    return 0;
}
```

Değerleri değiştir ve tekrar çalıştır. Alanı ayrı bir değişkende tutmak, sonucu adlandırmanı sağlar.

### Kart 3: Saniyeleri çevir

*Challenge:* `dakika` ve `kalan` değişkenlerini `/` ve `%` ile hesapla; program `2 dakika 30 saniye` yazsın.

Expected output: `2 dakika 30 saniye`

```c
#include <stdio.h>

int main() {
    int saniye = 150;
    int dakika = 0;
    int kalan = 0;
    printf("%d dakika %d saniye\n", dakika, kalan);
    return 0;
}
```

### Kart 4: Ortalama (tam sayı)

İki notun ortalamasını hesaplayan bu program ne yazar?

*Predict:* output `7`

Options: `7` · `7.5` · `8`

```c
#include <stdio.h>

int main() {
    int a = 7;
    int b = 8;
    printf("%d\n", (a + b) / 2);
    return 0;
}
```

Şimdi adım adım izle: her satırda değişkenler nasıl değişiyor?

*Step through (4 steps):*

1. line 4 — main(a=7)
2. line 5 — main(a=7, b=8)
3. line 6 — main(a=7, b=8) · prints `7↵` · Önce parantez: 7 + 8 = 15. Sonra 15 / 2: iki tam sayının bölmesi küsuratı atar, sonuç 7.
4. line 7 — main(a=7, b=8) · Program bitti.

```c
#include <stdio.h>

int main() {
    int a = 7;
    int b = 8;
    printf("%d\n", (a + b) / 2);
    return 0;
}
```

### Kart 5: Neden 7.0?

Bu program `7.5` yazmalı, ama `7.0` yazıyor. Sorun hangi satırda?

*Spot the bug:* line 6 — `toplam / adet` iki tam sayının bölmesi: önce `7` olur, sonra `float`'a çevrilir. `(float)toplam / adet` yazarsan bölme ondalıklı yapılır.

- line 4: `toplam` tam sayı olabilir; sorun burada değil.
- line 7: `%.1f` doğru; yazdırılan değer zaten yanlış.

```c
#include <stdio.h>

int main() {
    int toplam = 15;
    int adet = 2;
    float ortalama = toplam / adet;
    printf("%.1f\n", ortalama);
    return 0;
}
```

### Kart 6: Hafta ve gün

Bir gün sayısı oku, kaç hafta kaç gün ettiğini yazdır. **Çalıştır**'a bas ve bir sayı gir (örneğin 23).

*Runnable:*

```c
#include <stdio.h>

int main() {
    int gun = 0;
    printf("Kac gun? ");
    scanf("%d", &gun);
    printf("%d hafta %d gun\n", gun / 7, gun % 7);
    return 0;
}
```

### Kart 7: Hatırla

*Quiz:* `int` tipindeki `toplam = 15` ve `adet = 2` için `7.5` sonucunu hangi ifade verir?

- ✅ `(float)toplam / adet` — Bölmeden önce `toplam` ondalıklıya çevrilir, böylece küsurat kaybolmaz.
- ◻️ `(float)(toplam / adet)` — Parantez içindeki tam sayı bölmesi önce yapılır: sonuç `7.0` olur.
- ◻️ `toplam / adet` — İki tam sayının bölmesi `7` verir.

### Kart 8: Satır satır kur

Bir program, satırlarının sırası doğru olduğunda çalışır: bir değişkeni kullanmadan önce tanımlaman gerekir. Aşağıdaki satırlar karışmış. Onları sıraya koy; bir satır bu programa ait değil.

*Put the lines in order:* distractors `int alan = en + boy;`

```c
#include <stdio.h>
int main() {
    int en = 4;
    int boy = en + 2;
    int alan = en * boy;
    printf("Alan: %d\n", alan);
    return 0;
}
```

*Simpler explanation:* Önce kutuyu aç (tanımla), sonra içine bak (kullan). Ters sırada olursa derleyici "bu ne?" der.

### Kart 9: Özet

- Küçük programlar: değerleri değişkenlerde tut, hesapla, yazdır.
- `/` ve `%` birlikte birim çevirmede çok işe yarar.
- [[integer-division|Tam sayı bölmesine]] dikkat: gerekiyorsa `(float)` ile çevir.

Şimdi Bölüm 1'in problemlerini çözerek öğrendiklerini dene.

---

**Total:** 7 lessons, 62 cards.
