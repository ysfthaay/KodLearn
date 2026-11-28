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

## ch2-t1 · C if else — *draft, waiting for review; English and German follow*

### Kart 1: Karar vermek

Programlar her zaman aynı yoldan gitmez; duruma göre karar verir. `if`, bir [[condition|koşul]] doğruysa bir [[block|bloğu]] çalıştırır:

```c
if (sicaklik > 25) {
    printf("Hava sicak\n");
}
```

Koşul yanlışsa blok atlanır ve program bir sonraki satırdan devam eder.

*Simpler explanation:* `if` bir kapı gibidir: koşul doğruysa kapı açılır ve içeri girersin; yanlışsa kapının önünden geçip yoluna devam edersin.

### Kart 2: İlk if

*Runnable:*

```c
#include <stdio.h>

int main() {
    int sicaklik = 30;
    if (sicaklik > 25) {
        printf("Hava sicak\n");
    }
    printf("Bitti\n");
    return 0;
}
```

Şimdi `sicaklik` değerini 20 yap ve tekrar çalıştır. Hangi satır kayboldu? `Bitti` neden hâlâ yazılıyor?

### Kart 3: else ile iki yol

`else`, koşul yanlış olduğunda çalışacak bloğu verir. İki yoldan **tam olarak biri** çalışır.

*Runnable:*

```c
#include <stdio.h>

int main() {
    int yas = 16;
    if (yas >= 18) {
        printf("Oy verebilir\n");
    } else {
        printf("Henuz degil\n");
    }
    return 0;
}
```

Şimdi adım adım izle: hangi satırlar çalışıyor, hangileri atlanıyor?

*Step through (4 steps):*

1. line 4 — main(yas=16) · `yas` 16 değeriyle oluşturuldu.
2. line 5 — main(yas=16) · Koşul: 16 >= 18 yanlış. `if` bloğu atlanır, `else` bloğuna gidilir.
3. line 8 — main(yas=16) · prints `Henuz degil↵` · `else` bloğundaki `printf` çalıştı.
4. line 10 — main(yas=16) · `return 0;` ile program bitti. 6. satır hiç çalışmadı.

```c
#include <stdio.h>

int main() {
    int yas = 16;
    if (yas >= 18) {
        printf("Oy verebilir\n");
    } else {
        printf("Henuz degil\n");
    }
    return 0;
}
```

### Kart 4: else if zinciri

Daha fazla seçenek için `else if` kullanırsın. Koşullar yukarıdan aşağıya denenir; **ilk doğru olan** çalışır, gerisine bakılmaz.

Notu değiştir ve programın hangi yoldan gittiğine bak.

*if/else flow:* `not >= 85` → AA · `not >= 70` → BB · `not >= 50` → CC · else → FF (not from 0 to 100)

*Simpler explanation:* Merdiven gibi düşün: en üst basamaktan başlarsın ve ilk uyan basamakta durursun.

### Kart 5: Tek mi çift mi?

Bir sayının 2'ye bölümünden kalan 0 ise sayı çifttir. Bu program ne yazar?

*Predict:* output `tek`

Options: `cift` · `tek` · `cift↵tek`

```c
#include <stdio.h>

int main() {
    int x = 7;
    if (x % 2 == 0) {
        printf("cift\n");
    } else {
        printf("tek\n");
    }
    return 0;
}
```

### Kart 6: Bir eşittir eksik

Bu program `puan` 100 değilken bile "Tam puan!" yazıyor. Hatalı satırı bul.

*Spot the bug:* line 5 — `=` atama yapar: `puan`'a 100 yazar ve koşul her zaman doğru olur. Karşılaştırmak için `==` gerekir.

- line 4: `puan` 40 ile başlıyor; burada sorun yok.

```c
#include <stdio.h>

int main() {
    int puan = 40;
    if (puan = 100) {
        printf("Tam puan!\n");
    }
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* Sayı negatifse "negatif", sıfırsa "sifir", pozitifse "pozitif" yazsın. `sayi = -3` için çıktı "negatif" olmalı.

Expected output: `negatif`

```c
#include <stdio.h>

int main() {
    int sayi = -3;
    if (sayi > 0) {
        printf("pozitif\n");
    }
    return 0;
}
```

### Kart 8: Özet

- `if (koşul) { ... }`: koşul doğruysa blok çalışır.
- `else`: koşul yanlışsa çalışan blok.
- `else if`: sırayla denenen ek koşullar; ilk doğru olan kazanır.
- Karşılaştırmada `==` kullan, `=` atamadır.

*In your own words (Koda gives feedback):* `if` ile `else if` zinciri nasıl çalışır? Kendi cümlenle, bir örnekle anlat.

---

## ch2-t2 · C For Döngüsü — *draft, waiting for review; English and German follow*

### Kart 1: Tekrar etmek

Bir işi birçok kez yapmak için [[loop|döngü]] kullanırsın. `for` döngüsünün üç parçası vardır:

```c
for (int i = 1; i <= 5; i++) {
    printf("%d\n", i);
}
```

- `int i = 1`: başlangıç, bir kez çalışır.
- `i <= 5`: koşul, her turdan önce bakılır.
- `i++`: güncelleme, her turun sonunda çalışır.

*Simpler explanation:* Merdiven çıkmak gibi: birinci basamaktan başlarsın (başlangıç), en üste gelmediysen devam edersin (koşul) ve her seferinde bir basamak çıkarsın (güncelleme).

### Kart 2: İlk for

*Runnable:*

```c
#include <stdio.h>

int main() {
    for (int i = 1; i <= 5; i++) {
        printf("%d\n", i);
    }
    return 0;
}
```

`5`'i `10` yap ve tekrar çalıştır. Sonra `i++` yerine `i += 2` dene.

### Kart 3: Tur tur izle

Döngünün her turunda `i` nasıl değişiyor, koşula ne zaman bakılıyor? Adım adım izle.

*Step through (8 steps):*

1. line 4 — main(i=0) · `i` 0 ile başlar. Koşul: 0 < 3 doğru.
2. line 5 — main(i=0) · prints `0↵` · Döngünün içi çalıştı.
3. line 4 — main(i=1) · `i++`: `i` 1 oldu. Koşul: 1 < 3 doğru.
4. line 5 — main(i=1) · prints `1↵`
5. line 4 — main(i=2) · `i` 2 oldu. Koşul: 2 < 3 doğru.
6. line 5 — main(i=2) · prints `2↵`
7. line 4 — main(i=3) · `i` 3 oldu. Koşul: 3 < 3 yanlış. Döngü biter.
8. line 7 — main() · prints `Bitti↵` · `i` yalnızca döngünün içinde vardı; artık yok.

```c
#include <stdio.h>

int main() {
    for (int i = 0; i < 3; i++) {
        printf("%d\n", i);
    }
    printf("Bitti\n");
    return 0;
}
```

### Kart 4: Kaydırıcılarla dene

Başlangıcı, bitişi, adımı ve koşulu değiştir. Döngü kaç tur dönüyor? Döngüden sonra `i` kaç oluyor? Hiç dönmeyen ya da hiç bitmeyen bir döngü bulabilir misin?

*Loop sliders:* `for (int i = 0; i < 5; i += 1)`

### Kart 5: Geriye doğru

Döngü geriye de sayabilir. Bu program ne yazar?

*Predict:* output `10 7 4 1`

Options: `10 7 4 1` · `10 7 4` · `10 7 4 1 0`

```c
#include <stdio.h>

int main() {
    for (int i = 10; i > 0; i -= 3) {
        printf("%d ", i);
    }
    printf("\n");
    return 0;
}
```

### Kart 6: Toplamı bul

1'den 10'a kadar sayıların toplamını bulan programın boşluklarını doldur. Doğru çalışınca 55 yazar.

*Fill the gap:* answers `<=`, `+=`

Hints: 10 de toplama girmeli: koşul `i` 10 olduğunda da doğru olmalı. · `toplam`'a `i`'yi eklemek için kısaltılmış bir operatör kullan.

```c
#include <stdio.h>

int main() {
    int toplam = 0;
    for (int i = 1; i ___ 10; i++) {
        toplam ___ i;
    }
    printf("%d\n", toplam);
    return 0;
}
```

### Kart 7: Girintiyle kur

Satırları sıraya koy ve döngünün içindeki satırları içeri al. Girinti, hangi satırın hangi bloğa ait olduğunu gösterir.

*Put the lines in order (indentation counts):*

```c
#include <stdio.h>
int main() {
    for (int i = 1; i <= 3; i++) {
        printf("%d. tur\n", i);
    }
    printf("Bitti\n");
    return 0;
}
```

### Kart 8: Kendin dene

*Challenge:* 5'ten 1'e geriye doğru say: her sayı ayrı satırda.

Expected output: `5↵4↵3↵2↵1`

```c
#include <stdio.h>

int main() {
    for (int i = 1; i <= 5; i++) {
        printf("%d\n", i);
    }
    return 0;
}
```

### Kart 9: Özet

- `for (başlangıç; koşul; güncelleme) { ... }`
- Koşul her turdan **önce** denetlenir; yanlış olunca döngü biter.
- Döngünün içinde tanımlanan `i`, döngüden sonra yoktur.
- Geriye saymak için `i--` ya da `i -= 2` kullan.

---

## ch2-t3 · C While ve do…While — *draft, waiting for review; English and German follow*

### Kart 1: Koşul doğru oldukça

`while`, koşulu doğru olduğu sürece bloğu tekrar eder. Kaç tur döneceğini önceden bilmediğinde işine yarar.

```c
while (n > 0) {
    ...
}
```

Koşul en baştan yanlışsa blok hiç çalışmaz.

### Kart 2: Geri sayım

*Runnable:*

```c
#include <stdio.h>

int main() {
    int n = 3;
    while (n > 0) {
        printf("%d\n", n);
        n--;
    }
    printf("Kalkis!\n");
    return 0;
}
```

`n--` satırını silersen ne olur? Önce tahmin et. (Çalıştırırsan Durdur düğmesini kullan.)

### Kart 3: Tur tur izle

Koşula her turdan önce bakılıyor. `n` 0 olduğu anda ne oluyor?

*Step through (12 steps):*

1. line 4 — main(n=3) · `n` 3 ile başlar.
2. line 5 — main(n=3) · Koşul: 3 > 0 doğru.
3. line 6 — main(n=3) · prints `3↵`
4. line 7 — main(n=2) · `n--`: `n` 2 oldu.
5. line 5 — main(n=2) · Koşul: 2 > 0 doğru.
6. line 6 — main(n=2) · prints `2↵`
7. line 7 — main(n=1) · `n--`: `n` 1 oldu.
8. line 5 — main(n=1) · Koşul: 1 > 0 doğru.
9. line 6 — main(n=1) · prints `1↵`
10. line 7 — main(n=0) · `n--`: `n` 0 oldu.
11. line 5 — main(n=0) · Koşul: 0 > 0 yanlış. Döngü biter.
12. line 9 — main(n=0) · prints `Kalkis!↵`

```c
#include <stdio.h>

int main() {
    int n = 3;
    while (n > 0) {
        printf("%d\n", n);
        n--;
    }
    printf("Kalkis!\n");
    return 0;
}
```

### Kart 4: do…while: en az bir kez

`do…while`, önce bloğu çalıştırır, **sonra** koşula bakar. Bu yüzden blok en az bir kez çalışır:

*Runnable:*

```c
#include <stdio.h>

int main() {
    int n = 10;
    do {
        printf("%d\n", n);
        n++;
    } while (n < 5);
    return 0;
}
```

Koşul (10 < 5) en baştan yanlış ama 10 yine de yazıldı.

*In your own words (Koda gives feedback):* `while` ile `do…while` arasındaki farkı kendi cümlenle anlat. Hangisini ne zaman seçerdin?

### Kart 5: Hangisi çalışır?

İki döngünün koşulu da en baştan yanlış. Bu program ne yazar?

*Predict:* output `do`

Options: `while↵do` · `do` · `while`

```c
#include <stdio.h>

int main() {
    int a = 5;
    while (a < 3) {
        printf("while\n");
        a++;
    }
    do {
        printf("do\n");
    } while (a < 3);
    return 0;
}
```

### Kart 6: Bitmeyen döngü

Bu program 0'dan 4'e kadar saymalıydı ama hiç durmuyor. Hatalı satırı bul.

*Spot the bug:* line 7 — `i` her turda azalıyor: 0, -1, -2… 5'e hiç ulaşmaz, koşul hep doğru kalır. `i++` olmalı.

- line 5: Koşul doğru görünüyor: `i` 5'ten küçük oldukça döner.

```c
#include <stdio.h>

int main() {
    int i = 0;
    while (i < 5) {
        printf("%d\n", i);
        i--;
    }
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* `while` ile 100'den küçük 2'nin kuvvetlerini yazdır: 1, 2, 4, 8, 16, 32, 64, her biri ayrı satırda.

Expected output: `1↵2↵4↵8↵16↵32↵64`

```c
#include <stdio.h>

int main() {
    int x = 1;
    while (x < 100) {
        printf("%d\n", x);
        x = x + 1;
    }
    return 0;
}
```

### Kart 8: Özet

- `while (koşul) { ... }`: önce koşul, sonra blok.
- `do { ... } while (koşul);`: önce blok, sonra koşul; en az bir kez çalışır.
- Döngünün içinde koşulu bir gün yanlış yapacak bir değişiklik olmalı; yoksa döngü bitmez.

---

## ch2-t4 · C break ve continue — *draft, waiting for review; English and German follow*

### Kart 1: break: döngüden çık

`break`, döngüyü o anda bitirir. Program, döngüden sonraki satırdan devam eder.

*Runnable:*

```c
#include <stdio.h>

int main() {
    for (int i = 1; i <= 10; i++) {
        if (i == 4) {
            break;
        }
        printf("%d\n", i);
    }
    return 0;
}
```

### Kart 2: continue: bu turu atla

`continue`, turun geri kalanını atlar ve bir sonraki tura geçer. Döngü bitmez.

*Runnable:*

```c
#include <stdio.h>

int main() {
    for (int i = 1; i <= 6; i++) {
        if (i % 2 == 0) {
            continue;
        }
        printf("%d\n", i);
    }
    return 0;
}
```

*Simpler explanation:* `break` oyunu bırakıp eve gitmek gibidir; `continue` ise bu eli pas geçip bir sonraki elde oynamaya devam etmek gibi.

### Kart 3: break anında

`break` çalıştığı anda ne oluyor? Adım adım izle.

*Step through (10 steps):*

1. line 4 — main(i=1) · `i` 1 ile başlar. 1 <= 5 doğru.
2. line 5 — main(i=1) · 1 == 3 yanlış.
3. line 8 — main(i=1) · prints `1↵`
4. line 4 — main(i=2) · `i` 2 oldu.
5. line 5 — main(i=2) · 2 == 3 yanlış.
6. line 8 — main(i=2) · prints `2↵`
7. line 4 — main(i=3) · `i` 3 oldu.
8. line 5 — main(i=3) · 3 == 3 doğru.
9. line 6 — main(i=3) · `break`: döngüden hemen çıkılır. 3 yazılmaz.
10. line 10 — main() · prints `Bitti↵`

```c
#include <stdio.h>

int main() {
    for (int i = 1; i <= 5; i++) {
        if (i == 3) {
            break;
        }
        printf("%d\n", i);
    }
    printf("Bitti\n");
    return 0;
}
```

### Kart 4: Ne yazılır?

*Predict:* output `135`

Options: `135` · `12345` · `1`

```c
#include <stdio.h>

int main() {
    for (int i = 1; i <= 5; i++) {
        if (i == 2 || i == 4) {
            continue;
        }
        printf("%d", i);
    }
    printf("\n");
    return 0;
}
```

### Kart 5: Hangisi?

*Quiz:* Kullanıcıdan sayılar okuyorsun ve 0 gelince okumayı tamamen bırakmak istiyorsun. Hangisini kullanırsın?

- ✅ `break` — Evet: `break` döngüyü bitirir, okuma durur.
- ◻️ `continue` — `continue` yalnızca bu turu atlar; döngü okumaya devam eder.
- ◻️ Hiçbiri; döngü kendisi durur — Koşul değişmedikçe döngü durmaz; bir şeyin onu bitirmesi gerekir.

### Kart 6: İlk 7'nin katı

50 ile 100 arasındaki ilk 7'nin katını yazıp duran programı tamamla. Doğru çalışınca yalnızca 56 yazar.

*Fill the gap:* answers `break`

Hints: İlk katı bulunca döngünün durması gerekiyor.

```c
#include <stdio.h>

int main() {
    for (int i = 50; i <= 100; i++) {
        if (i % 7 == 0) {
            printf("%d\n", i);
            ___;
        }
    }
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* 1'den 10'a kadar sayıları yazdır ama 3'e bölünenleri `continue` ile atla.

Expected output: `1↵2↵4↵5↵7↵8↵10`

```c
#include <stdio.h>

int main() {
    for (int i = 1; i <= 10; i++) {
        printf("%d\n", i);
    }
    return 0;
}
```

### Kart 8: Özet

- `break`: döngüden tamamen çıkar.
- `continue`: bu turun geri kalanını atlar, döngü sürer.
- İkisi de genellikle bir `if` içinde kullanılır.

---

## ch2-t5 · C switch … case — *draft, waiting for review; English and German follow*

### Kart 1: Birçok seçenek

Bir değişkenin değerine göre birçok yoldan birini seçmek için `switch` kullanabilirsin:

```c
switch (gun) {
    case 1:
        printf("Pazartesi\n");
        break;
    default:
        printf("Bilinmeyen gun\n");
}
```

`case` değerleri sabit olmalıdır: bir sayı ya da `'A'` gibi bir karakter.

### Kart 2: İlk switch

*Runnable:*

```c
#include <stdio.h>

int main() {
    int gun = 3;
    switch (gun) {
        case 1:
            printf("Pazartesi\n");
            break;
        case 2:
            printf("Sali\n");
            break;
        case 3:
            printf("Carsamba\n");
            break;
        default:
            printf("Bilinmeyen gun\n");
    }
    return 0;
}
```

`gun`'ü 7 yap: hiçbir `case` uymayınca `default` çalışır.

### Kart 3: Adım adım

`switch` doğrudan uyan `case`'e atlar. `break` ise switch'ten çıkarır.

*Step through (5 steps):*

1. line 4 — main(not='B') · `not` 'B' değeriyle oluşturuldu.
2. line 5 — main(not='B') · `switch`: değer 'B', doğrudan `case 'B'` etiketine atlanır.
3. line 10 — main(not='B') · prints `Iyi↵`
4. line 11 — main(not='B') · `break`: switch'ten çıkılır, `default` çalışmaz.
5. line 15 — main(not='B')

```c
#include <stdio.h>

int main() {
    char not = 'B';
    switch (not) {
        case 'A':
            printf("Harika\n");
            break;
        case 'B':
            printf("Iyi\n");
            break;
        default:
            printf("Calis\n");
    }
    return 0;
}
```

### Kart 4: break unutulursa

`break` yazmazsan program bir sonraki `case`'e **düşer** ve onu da çalıştırır. Bu program ne yazar?

*Predict:* output `iki↵uc↵diger`

Options: `iki` · `iki↵uc↵diger` · `bir↵iki↵uc↵diger`

```c
#include <stdio.h>

int main() {
    int x = 2;
    switch (x) {
        case 1:
            printf("bir\n");
        case 2:
            printf("iki\n");
        case 3:
            printf("uc\n");
        default:
            printf("diger\n");
    }
    return 0;
}
```

### Kart 5: Fazladan çay

1 seçilince yalnızca "Kahve" yazılmalı ama "Cay" da yazılıyor. Hatanın olduğu satırı bul.

*Spot the bug:* line 7 — "Kahve" yazıldıktan sonra `break;` yok. Program `case 2`'ye düşer ve "Cay" da yazılır. Bu satırdan sonra `break;` gerekir.

- line 10: Bu `break` doğru yerde: "Cay"dan sonra switch'ten çıkar.

```c
#include <stdio.h>

int main() {
    int secim = 1;
    switch (secim) {
        case 1:
            printf("Kahve\n");
        case 2:
            printf("Cay\n");
            break;
        default:
            printf("Su\n");
    }
    return 0;
}
```

### Kart 6: switch mi if mi?

*Quiz:* Hangi durumda `switch` yerine `if` kullanmak gerekir?

- ✅ Bir sayının 18'den büyük olup olmadığını denetlerken — Doğru: `case` yalnızca tek tek sabit değerlerle eşleşir; `> 18` gibi aralıklar için `if` gerekir.
- ◻️ Menüde 1, 2, 3 seçeneklerinden birini seçerken — Bu tam `switch`'e göre bir iş: birkaç sabit değer var.
- ◻️ Bir karakterin 'E' ya da 'H' olduğunu denetlerken — `case 'E':` ve `case 'H':` ile `switch` burada da çalışır.

### Kart 7: Kendin dene

*Challenge:* `islem` karakterine göre (`+`, `-`, `*`, `/`) `a` ile `b`'nin sonucunu yazdır. `islem = '*'` için çıktı 12 olmalı.

Expected output: `12`

```c
#include <stdio.h>

int main() {
    int a = 3, b = 4;
    char islem = '*';
    switch (islem) {
        case '+':
            printf("%d\n", a + b);
            break;
    }
    return 0;
}
```

### Kart 8: Özet

- `switch (değer)` uyan `case`'e atlar; hiçbiri uymazsa `default` çalışır.
- Her `case`'in sonuna `break;` yaz; yoksa bir sonrakine düşer.
- Aralıklar ve karmaşık koşullar için `if` kullan.

---

## ch2-t6 · C goto — *draft, waiting for review; English and German follow*

### Kart 1: goto nedir?

`goto`, programı aynı fonksiyondaki bir **etikete** atlatır. Etiket, bir isim ve iki noktadan oluşur: `basa:`

C'de vardır ama çok az kullanılır: atlamalar çoğalınca programı okumak zorlaşır. Döngüler ve `break` neredeyse her işi daha okunur yapar.

### Kart 2: Bir örnek

*Runnable:*

```c
#include <stdio.h>

int main() {
    int i = 1;
basa:
    printf("%d\n", i);
    i++;
    if (i <= 3) {
        goto basa;
    }
    printf("Bitti\n");
    return 0;
}
```

Bu program 1'den 3'e sayıyor. Aynısını bir döngüyle yazmak daha kolay okunur:

```c
#include <stdio.h>

int main() {
    for (int i = 1; i <= 3; i++) {
        printf("%d\n", i);
    }
    printf("Bitti\n");
    return 0;
}
```

### Kart 3: Atlanan satır

`goto` bazı satırların üzerinden atlayabilir. Bu program ne yazar?

*Predict:* output `A↵C`

Options: `A↵B↵C` · `A↵C` · `C`

```c
#include <stdio.h>

int main() {
    printf("A\n");
    goto son;
    printf("B\n");
son:
    printf("C\n");
    return 0;
}
```

### Kart 4: Ne zaman?

*Quiz:* `goto` için en makul kullanım hangisi?

- ✅ İç içe birkaç döngüden tek hamlede çıkmak — Evet: `break` yalnızca bir döngüden çıkar. Bu nadir durumda `goto` bazen okunur bir çözümdür.
- ◻️ Her döngünün yerine — Döngüler aynı işi daha okunur yapar; `goto` ile yazılmış döngüyü izlemek zordur.
- ◻️ Başka bir fonksiyonun içine atlamak — `goto` yalnızca aynı fonksiyonun içindeki bir etikete atlayabilir.

*Simpler explanation:* `goto` bir ışınlanma gibidir: işe yarar ama çok kullanırsan kimse nerede olduğunu bilemez.

### Kart 5: Kendin dene

*Challenge:* `goto` olmadan, bir `while` ile 1'den 3'e kadar say: her sayı ayrı satırda.

Expected output: `1↵2↵3`

```c
#include <stdio.h>

int main() {
    int i = 1;
    while (i < 3) {
        printf("%d\n", i);
        i++;
    }
    return 0;
}
```

### Kart 6: Özet

- `goto etiket;` aynı fonksiyondaki `etiket:` satırına atlar.
- Çoğu zaman bir döngü ya da `break` daha okunurdur.
- Okuduğun kodda görürsen tanı; kendi kodunda nadiren kullan.

---

## ch2-t7 · Karar Verme Yapıları ve Örnekler — *draft, waiting for review; English and German follow*

### Kart 1: Hepsini birleştir

Gerçek programlarda döngüler ve kararlar iç içe kullanılır: bir döngünün her turunda bir `if` karar verir. Bu derste bunları birlikte kullanacaksın.

### Kart 2: Çiftleri say

*Runnable:*

```c
#include <stdio.h>

int main() {
    int sayac = 0;
    for (int i = 1; i <= 10; i++) {
        if (i % 2 == 0) {
            sayac++;
        }
    }
    printf("%d cift sayi var\n", sayac);
    return 0;
}
```

Programı 3'e bölünenleri sayacak şekilde değiştir.

### Kart 3: En büyüğü bul

Üç sayının en büyüğünü bulmanın bir yolu: ilkini en büyük say, sonra diğerlerini onunla karşılaştır.

*Step through (6 steps):*

1. line 4 — main(a=7, b=12, c=9) · Üç sayı oluşturuldu.
2. line 5 — main(a=7, b=12, c=9, enBuyuk=7) · Şimdilik en büyük `a`.
3. line 6 — main(a=7, b=12, c=9, enBuyuk=7) · 12 > 7 doğru.
4. line 7 — main(a=7, b=12, c=9, enBuyuk=12)
5. line 9 — main(a=7, b=12, c=9, enBuyuk=12) · 9 > 12 yanlış; blok atlanır.
6. line 12 — main(a=7, b=12, c=9, enBuyuk=12) · prints `12↵`

```c
#include <stdio.h>

int main() {
    int a = 7, b = 12, c = 9;
    int enBuyuk = a;
    if (b > enBuyuk) {
        enBuyuk = b;
    }
    if (c > enBuyuk) {
        enBuyuk = c;
    }
    printf("%d\n", enBuyuk);
    return 0;
}
```

### Kart 4: Fizz'e ısınma

Bu program ne yazar?

*Predict:* output `1↵2↵Fizz↵4↵5↵Fizz`

Options: `1↵2↵Fizz↵4↵5↵Fizz` · `1↵2↵3↵4↵5↵6` · `Fizz↵Fizz`

```c
#include <stdio.h>

int main() {
    for (int i = 1; i <= 6; i++) {
        if (i % 3 == 0) {
            printf("Fizz\n");
        } else {
            printf("%d\n", i);
        }
    }
    return 0;
}
```

### Kart 5: Hangi yol?

Koşulların sırası önemlidir: 15 hem 3'e hem 5'e bölünür. Önce `% 15` denetlendiği için 15'te ne yazılıyor? Sayıyı değiştirip dene.

*if/else flow:* `sayi % 15 == 0` → FizzBuzz · `sayi % 3 == 0` → Fizz · `sayi % 5 == 0` → Buzz · else → (sayinin kendisi) (sayi from 1 to 30)

### Kart 6: İç içe kur

1'den 5'e kadar sayılardan yalnızca 2'den büyükleri yazan programı kur. Girintiye dikkat: `if`, döngünün içinde. Bir satır bu programa ait değil.

*Put the lines in order (indentation counts):* distractors `if (i < 2) {`

```c
#include <stdio.h>
int main() {
    for (int i = 1; i <= 5; i++) {
        if (i > 2) {
            printf("%d\n", i);
        }
    }
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* 1'den 20'ye kadar hem 2'ye hem 3'e bölünen sayıları yazdır: her biri ayrı satırda.

Expected output: `6↵12↵18`

```c
#include <stdio.h>

int main() {
    for (int i = 1; i <= 20; i++) {
        if (i % 2 == 0) {
            printf("%d\n", i);
        }
    }
    return 0;
}
```

### Kart 8: Özet

- Döngü tekrar eder, `if` karar verir; ikisi birlikte çoğu problemi çözer.
- Koşulların sırası önemlidir: daha özel olanı önce denetle.
- "Şimdiye kadarki en büyük" gibi bir değişken, döngüde ya da adım adım güncellenir.

*In your own words (Koda gives feedback):* FizzBuzz'da neden önce 15'e bölünmeyi denetliyoruz? Kendi cümlenle anlat.

---

## ch3-t1 · C ile Fonksiyonlara Giriş — *draft, waiting for review; English and German follow*

### Kart 1: Neden fonksiyon?

Bir [[function|fonksiyon]], adı olan bir kod parçasıdır. Bir kez yazarsın, istediğin kadar çağırırsın. `main` de bir fonksiyondur: program oradan başlar.

Fonksiyonlar uzun programları küçük, anlaşılır parçalara böler.

*Simpler explanation:* Fonksiyon bir tarif gibidir: "kek yap" dediğinde adımları tek tek söylemene gerek kalmaz; tarif zaten yazılıdır.

### Kart 2: İlk fonksiyonun

*Runnable:*

```c
#include <stdio.h>

void selamla() {
    printf("Merhaba!\n");
}

int main() {
    selamla();
    selamla();
    return 0;
}
```

`void`, bu fonksiyonun bir değer döndürmediğini söyler. `selamla();` satırını bir kez daha ekleyip çalıştır.

### Kart 3: Değer döndürmek

Bir fonksiyon `return` ile bir değer geri verebilir. Parantez içindeki `int n` bir **parametredir**: çağırırken verdiğin değer ona yazılır.

*Runnable:*

```c
#include <stdio.h>

int kare(int n) {
    return n * n;
}

int main() {
    int s = kare(4);
    printf("%d\n", s);
    return 0;
}
```

### Kart 4: Çağrıyı izle

`kare(4)` çağrılınca ne oluyor? Her fonksiyon çağrısı kendi değişkenleriyle gelir; `main` o sırada bekler.

*Step through (5 steps):*

1. line 8 — main(s=?) · `main` çalışıyor; `kare(4)` çağrılacak. `s` henüz bir değer almadı.
2. line 4 — main(s=?) › kare(n=4) · `kare` çağrıldı: `n` 4 oldu. `main` bekliyor.
3. line 8 — main(s=16) · `kare` 16 döndürdü; değer `s`'ye yazıldı. `kare`'nin `n`'i artık yok.
4. line 9 — main(s=16) · prints `16↵`
5. line 10 — main(s=16)

```c
#include <stdio.h>

int kare(int n) {
    return n * n;
}

int main() {
    int s = kare(4);
    printf("%d\n", s);
    return 0;
}
```

### Kart 5: İç içe çağrı

Bir fonksiyonun sonucu başka bir çağrıya verilebilir. İçteki önce çalışır. Bu program ne yazar?

*Predict:* output `12`

Options: `6` · `12` · `9`

```c
#include <stdio.h>

int ikiKati(int x) {
    return x * 2;
}

int main() {
    printf("%d\n", ikiKati(ikiKati(3)));
    return 0;
}
```

### Kart 6: void ne demek?

*Quiz:* `void cizgiCiz()` diye tanımlanmış bir fonksiyon için hangisi doğru?

- ✅ Bir değer döndürmez; yalnızca bir iş yapar. — Evet: `void` "boş" demektir; `return` ile bir değer vermez.
- ◻️ 0 döndürür. — Hiçbir şey döndürmez; `int x = cizgiCiz();` yazmak hatadır.
- ◻️ Hiç çağrılamaz. — Çağrılabilir: `cizgiCiz();` yazman yeterli.

### Kart 7: Kendin dene

*Challenge:* `kup` fonksiyonu bir sayının küpünü döndürsün. `kup(3)` için çıktı 27 olmalı.

Expected output: `27`

```c
#include <stdio.h>

int kup(int n) {
    return n * n;
}

int main() {
    printf("%d\n", kup(3));
    return 0;
}
```

### Kart 8: Özet

- Fonksiyon: `dönüş_tipi ad(parametreler) { ... }`
- `return değer;` sonucu geri verir; `void` fonksiyon bir şey döndürmez.
- Her çağrının kendi değişkenleri vardır; çağrı bitince silinir.
- İç içe çağrıda içteki önce çalışır.

---

## ch3-t2 · C ile Kullanıcı tanımlı fonksiyonlar — *draft, waiting for review; English and German follow*

### Kart 1: Bir fonksiyonun parçaları

```c
int topla(int a, int b) {
    return a + b;
}
```

- `int`: dönüş tipi
- `topla`: ad
- `int a, int b`: parametreler
- `{ ... }`: gövde

Fonksiyonu `main`'den sonra yazmak istersen, önce bir **prototip** (bildirim) yazarsın: `int topla(int a, int b);`

### Kart 2: Prototip

*Runnable:*

```c
#include <stdio.h>

int topla(int a, int b);

int main() {
    printf("%d\n", topla(2, 3));
    return 0;
}

int topla(int a, int b) {
    return a + b;
}
```

Prototip satırını silip derlemeyi dene: derleyici `topla`'yı tanımadığını söyler.

### Kart 3: Küçük olanı döndür

*Runnable:*

```c
#include <stdio.h>

int kucuk(int a, int b) {
    if (a < b) {
        return a;
    }
    return b;
}

int main() {
    printf("%d\n", kucuk(8, 3));
    return 0;
}
```

`return` çalıştığı anda fonksiyon biter; bu yüzden `else` gerekmiyor.

### Kart 4: Bir kopya gider

Fonksiyona bir değişken verdiğinde, değerinin **kopyası** gider. Bu program ne yazar?

*Predict:* output `5`

Options: `5` · `6` · `0`

```c
#include <stdio.h>

void artir(int x) {
    x = x + 1;
}

int main() {
    int a = 5;
    artir(a);
    printf("%d\n", a);
    return 0;
}
```

### Kart 5: Kopyayı izle

*Step through (5 steps):*

1. line 8 — main(a=5) · `a` 5 ile oluşturuldu.
2. line 3 — main(a=5) › artir(x=5) · `artir(a)`: `x`, `a`'nın kopyası olarak 5 aldı.
3. line 4 — main(a=5) › artir(x=6) · `x` 6 oldu. `a` değişmedi: ikisi ayrı kutular.
4. line 10 — main(a=5) · prints `5↵` · `artir` bitti, `x` silindi. `a` hâlâ 5.
5. line 11 — main(a=5)

```c
#include <stdio.h>

void artir(int x) {
    x = x + 1;
}

int main() {
    int a = 5;
    artir(a);
    printf("%d\n", a);
    return 0;
}
```

*Simpler explanation:* Arkadaşına ödevinin fotokopisini verirsin; o fotokopiye ne yazarsa yazsın, senin defterin değişmez.

### Kart 6: İki katı değil

`kare(5)` 25 yerine 10 veriyor. Hatalı satırı bul.

*Spot the bug:* line 4 — `n * 2` sayının iki katıdır. Kare için sayıyı kendisiyle çarp: `n * n`.

- line 8: Çağrı doğru: `kare`'ye 5 gönderiliyor.

```c
#include <stdio.h>

int kare(int n) {
    return n * 2;
}

int main() {
    printf("%d\n", kare(5));
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* `mutlak` fonksiyonu bir sayının mutlak değerini döndürsün. `mutlak(-7)` için çıktı 7 olmalı.

Expected output: `7`

```c
#include <stdio.h>

int mutlak(int n) {
    return n;
}

int main() {
    printf("%d\n", mutlak(-7));
    return 0;
}
```

### Kart 8: Özet

- Dönüş tipi, ad, parametreler, gövde.
- `main`'den sonra tanımlanan fonksiyon için önce prototip yaz.
- Parametreler kopyadır: fonksiyon içindeki değişiklik çağıranın değişkenini değiştirmez.
- `return` fonksiyonu hemen bitirir.

---

## ch3-t3 · C Fonksiyon Türleri — *draft, waiting for review; English and German follow*

### Kart 1: Dört tür

Fonksiyonlar, bir şey alıp almadıklarına ve bir şey döndürüp döndürmediklerine göre dört türlüdür:

- Almaz, döndürmez: `void cizgi()`
- Alır, döndürmez: `void yaz(int n)`
- Almaz, döndürür: `int sansliSayi()`
- Alır, döndürür: `int us(int taban, int kuvvet)`

### Kart 2: Hepsi bir arada

*Runnable:*

```c
#include <stdio.h>

void cizgi() {
    printf("----------\n");
}

void yaz(int n) {
    printf("Sayi: %d\n", n);
}

int sansliSayi() {
    return 7;
}

int main() {
    cizgi();
    yaz(sansliSayi());
    cizgi();
    return 0;
}
```

### Kart 3: Üs alma

Bir döngüyle üs alan bir fonksiyon. `us(3, 2)` çağrısını adım adım izle.

*Step through (6 steps):*

1. line 12 — main() · `us(3, 2)` çağrılıyor.
2. line 4 — main() › us(taban=3, kuvvet=2, sonuc=1) · `taban` 3, `kuvvet` 2. `sonuc` 1 ile başlar.
3. line 6 — main() › us(taban=3, kuvvet=2, sonuc=3, i=0) · 1. tur: sonuc = 1 * 3.
4. line 6 — main() › us(taban=3, kuvvet=2, sonuc=9, i=1) · 2. tur: sonuc = 3 * 3.
5. line 8 — main() › us(taban=3, kuvvet=2, sonuc=9) · `i` 2 oldu; 2 < 2 yanlış. `sonuc` döndürülüyor.
6. line 12 — main() · prints `9↵` · `us` 9 döndürdü; `printf` yazdı.

```c
#include <stdio.h>

int us(int taban, int kuvvet) {
    int sonuc = 1;
    for (int i = 0; i < kuvvet; i++) {
        sonuc *= taban;
    }
    return sonuc;
}

int main() {
    printf("%d\n", us(3, 2));
    return 0;
}
```

### Kart 4: Hangi tür?

*Quiz:* Bir sayı alıp ekrana o kadar yıldız çizen fonksiyon hangi türdür?

- ✅ Alır, döndürmez: `void yildiz(int n)` — Evet: bir sayı alıyor, işi ekrana çizmek; geri bir değer vermesi gerekmiyor.
- ◻️ Almaz, döndürür: `int yildiz()` — Kaç yıldız çizeceğini bilmesi için bir sayı alması gerekir.
- ◻️ Alır, döndürür: `int yildiz(int n)` — Olabilir ama gereksiz: çizim için bir sonuç döndürmesi gerekmiyor.

### Kart 5: Bölüm küsuratı

*Predict:* output `3`

Options: `3` · `3.5` · `4`

```c
#include <stdio.h>

int yariyaBol(int n) {
    return n / 2;
}

void yaz(int n) {
    printf("%d\n", n);
}

int main() {
    yaz(yariyaBol(7));
    return 0;
}
```

### Kart 6: Tipleri yaz

İki fonksiyonun dönüş tiplerini yaz. Doğru olunca program 7 yazar.

*Fill the gap:* answers `int`, `void`

Hints: `topla` bir tam sayı döndürüyor. · `yazdir` yalnızca yazıyor, bir şey döndürmüyor.

```c
#include <stdio.h>

___ topla(int a, int b) {
    return a + b;
}

___ yazdir(int n) {
    printf("%d\n", n);
}

int main() {
    yazdir(topla(2, 5));
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* `ortalama(4, 7)` ondalıklı sonucu döndürsün: çıktı 5.50 olmalı. (İpucu: tam sayı bölmesi.)

Expected output: `5.50`

```c
#include <stdio.h>

double ortalama(int a, int b) {
    return (a + b) / 2;
}

int main() {
    printf("%.2f\n", ortalama(4, 7));
    return 0;
}
```

### Kart 8: Özet

- Fonksiyon bir şey alabilir (parametre) ve bir şey döndürebilir (`return`).
- Döndürmeyenin tipi `void`'dur.
- Ondalıklı sonuç döndürmek için `double` kullan ve tam sayı bölmesine dikkat et.

---

## ch3-t4 · C Özyineleme — *draft, waiting for review; English and German follow*

### Kart 1: Kendini çağıran fonksiyon

Bir fonksiyon kendini çağırabilir: buna **özyineleme** denir. Her çağrı problemi biraz küçültür. Sonunda bir **durma koşulu** gelir ve çağrılar geri döner.

```c
int topla(int n) {
    if (n == 0) {
        return 0;      // durma koşulu
    }
    return n + topla(n - 1);
}
```

*Simpler explanation:* Matruşka bebekleri gibi: her bebeğin içinde daha küçük bir bebek var; en küçüğe gelince açmayı bırakırsın.

### Kart 2: Geri sayım

*Runnable:*

```c
#include <stdio.h>

void geriSay(int n) {
    if (n == 0) {
        printf("Kalkis!\n");
        return;
    }
    printf("%d\n", n);
    geriSay(n - 1);
}

int main() {
    geriSay(3);
    return 0;
}
```

### Kart 3: Çağrı yığını

Her çağrı yığına yeni bir kopya ekler ve bir sonrakini bekler. Durma koşuluna gelince kopyalar sırayla geri döner.

*Step through (13 steps):*

1. line 11 — main() · `topla(3)` çağrılıyor.
2. line 4 — main() › topla(n=3) · n = 3: 3 == 0 yanlış.
3. line 7 — main() › topla(n=3) · 3 + topla(2) hesaplanacak: önce `topla(2)` çağrılır; bu kopya bekler.
4. line 4 — main() › topla(n=3) › topla(n=2) · Yeni bir kopya: n = 2.
5. line 7 — main() › topla(n=3) › topla(n=2) · 2 + topla(1): bir kopya daha.
6. line 4 — main() › topla(n=3) › topla(n=2) › topla(n=1) · n = 1.
7. line 7 — main() › topla(n=3) › topla(n=2) › topla(n=1) · 1 + topla(0).
8. line 4 — main() › topla(n=3) › topla(n=2) › topla(n=1) › topla(n=0) · n = 0: durma koşulu doğru.
9. line 5 — main() › topla(n=3) › topla(n=2) › topla(n=1) › topla(n=0) · 0 döndürülür; artık çağrılar geri dönmeye başlar.
10. line 7 — main() › topla(n=3) › topla(n=2) › topla(n=1) · 1 + 0 = 1 döndürülür.
11. line 7 — main() › topla(n=3) › topla(n=2) · 2 + 1 = 3 döndürülür.
12. line 7 — main() › topla(n=3) · 3 + 3 = 6 döndürülür.
13. line 11 — main() · prints `6↵` · `topla(3)` 6 döndürdü.

```c
#include <stdio.h>

int topla(int n) {
    if (n == 0) {
        return 0;
    }
    return n + topla(n - 1);
}

int main() {
    printf("%d\n", topla(3));
    return 0;
}
```

### Kart 4: Ne yazılır?

*Predict:* output `1↵2↵3`

Options: `3↵2↵1` · `1↵2↵3` · `3`

```c
#include <stdio.h>

void yaz(int n) {
    if (n == 0) {
        return;
    }
    yaz(n - 1);
    printf("%d\n", n);
}

int main() {
    yaz(3);
    return 0;
}
```

*Simpler explanation:* `printf` çağrıdan **sonra** geliyor: önce en derindeki çağrı (n = 1) yazar, sonra geri dönerken diğerleri.

### Kart 5: Durmayan çağrı

Bu program hiç bitmiyor (ya da çöküyor). Hatalı satırı bul.

*Spot the bug:* line 4 — Durma koşulu yok: `topla` kendini sonsuza kadar çağırır. Bu satırdan önce `if (n == 0) { return 0; }` gerekir.

- line 8: Çağrı doğru; sorun fonksiyonun içinde.

```c
#include <stdio.h>

int topla(int n) {
    return n + topla(n - 1);
}

int main() {
    printf("%d\n", topla(3));
    return 0;
}
```

### Kart 6: Olmazsa olmaz

*Quiz:* Her özyinelemeli fonksiyonda mutlaka ne olmalı?

- ✅ Kendini çağırmadan döndüğü bir durma koşulu — Evet: yoksa çağrılar hiç bitmez ve program çöker.
- ◻️ Bir döngü — Özyineleme döngünün yerini tutar; ayrıca döngü gerekmez.
- ◻️ Global bir değişken — Gerekmez: her çağrının kendi parametreleri vardır.

### Kart 7: Kendin dene

*Challenge:* `us(taban, kuvvet)` özyinelemeyle üs alsın: `us(2, 10)` için çıktı 1024 olmalı.

Expected output: `1024`

```c
#include <stdio.h>

int us(int taban, int kuvvet) {
    if (kuvvet == 0) {
        return 1;
    }
    return taban + us(taban, kuvvet - 1);
}

int main() {
    printf("%d\n", us(2, 10));
    return 0;
}
```

### Kart 8: Özet

- Özyineleme: fonksiyon kendini daha küçük bir problemle çağırır.
- Durma koşulu şart.
- Her çağrı yığına kendi kopyasıyla eklenir; dönüşler ters sırada olur.

*In your own words (Koda gives feedback):* Özyinelemede durma koşulu neden gerekli? Bir örnekle anlat.

---

## ch3-t5 · C Depolama Sınıfı — *draft, waiting for review; English and German follow*

### Kart 1: Değişken nerede yaşar?

Bir değişken tanımlandığı [[block|bloğun]] içinde yaşar:

- **Yerel** değişken: bir fonksiyonun ya da bloğun içinde. Blok bitince silinir.
- **Global** değişken: tüm fonksiyonların dışında. Program boyunca yaşar ve her yerden görülür.

C'de dört depolama sınıfı vardır: `auto` (yerellerin varsayılanı), `static`, `extern` ve `register`.

### Kart 2: Yerel ve global

*Runnable:*

```c
#include <stdio.h>

int sayac = 0;

void artir() {
    sayac++;
}

int main() {
    artir();
    artir();
    printf("%d\n", sayac);
    return 0;
}
```

`sayac` global olduğu için `artir` onu değiştirebiliyor. Global değişkenleri az kullan: kimin değiştirdiğini izlemek zorlaşır.

### Kart 3: static: hatırlayan yerel

`static` yerel bir değişken yalnızca bir kez oluşturulur ve çağrılar arasında değerini korur.

*Step through (7 steps):*

1. line 10 — main() · `say()` ilk kez çağrılıyor.
2. line 5 — main() › say(kez=1) · `static int kez = 0;` yalnızca bir kez çalışır; şimdi `kez` 1.
3. line 6 — main() › say(kez=1) · prints `1. kez↵`
4. line 11 — main() · `say()` bitti ama `kez` silinmedi; ikinci kez çağrılıyor.
5. line 5 — main() › say(kez=2) · `kez` yeniden 0 olmadı: 1'den 2'ye çıktı.
6. line 6 — main() › say(kez=2) · prints `2. kez↵`
7. line 12 — main()

```c
#include <stdio.h>

void say() {
    static int kez = 0;
    kez++;
    printf("%d. kez\n", kez);
}

int main() {
    say();
    say();
    return 0;
}
```

### Kart 4: static mi değil mi?

*Predict:* output `1 1 1 1 2 3`

Options: `1 1 1 1 2 3` · `1 2 3 1 2 3` · `1 1 1 1 1 1`

```c
#include <stdio.h>

void a() {
    int x = 0;
    x++;
    printf("%d ", x);
}

void b() {
    static int y = 0;
    y++;
    printf("%d ", y);
}

int main() {
    a();
    a();
    a();
    b();
    b();
    b();
    printf("\n");
    return 0;
}
```

### Kart 5: Bloğun dışında

Bu program derlenmiyor. Hatalı satırı bul.

*Spot the bug:* line 8 — `sonuc` `if` bloğunun içinde tanımlandı ve blok bitince silindi. Dışarıda kullanmak için bloktan önce tanımla.

- line 6: Burada `sonuc` tanımlanıyor; sorun onu nerede kullandığın.

```c
#include <stdio.h>

int main() {
    int puan = 80;
    if (puan > 50) {
        int sonuc = 1;
    }
    printf("%d\n", sonuc);
    return 0;
}
```

### Kart 6: Aynı ad

*Quiz:* Global bir `x` varken bir fonksiyonun içinde `int x = 3;` tanımlarsan, o fonksiyonda `x` hangisidir?

- ✅ Yerel olan (3); global `x`'i gölgeler — Evet: en yakın tanım kazanır. Global `x` değişmeden kalır.
- ◻️ Global olan — İçeride aynı adla yeni bir değişken tanımlayınca o kullanılır.
- ◻️ Derleyici hata verir — Hata vermez ama kafa karıştırır; farklı adlar seçmek iyi bir alışkanlık.

### Kart 7: Kendin dene

*Challenge:* Her çağrıda bir sonraki bilet numarasını döndüren `bilet()` yaz: üç çağrı 1, 2, 3 yazsın.

Expected output: `1↵2↵3`

```c
#include <stdio.h>

int bilet() {
    int no = 0;
    no++;
    return no;
}

int main() {
    printf("%d\n", bilet());
    printf("%d\n", bilet());
    printf("%d\n", bilet());
    return 0;
}
```

### Kart 8: Özet

- Yerel değişken bloğunda yaşar; blok bitince silinir.
- Global değişken her yerden görülür; az kullan.
- `static` yerel, çağrılar arasında değerini korur.
- `extern` başka dosyadaki bir globali bildirir; `register` bugün pek kullanılmaz.

---

## ch3-t6 · C Fonksiyon Örnekleri — *draft, waiting for review; English and German follow*

### Kart 1: Küçük parçalar

İyi bir fonksiyon tek bir iş yapar ve adı o işi söyler: `asalMi`, `ortalama`, `buyukHarf`. Böylece `main` bir hikâye gibi okunur.

### Kart 2: Asal sayılar

`asalMi` 1 (doğru) ya da 0 (yanlış) döndürür. `main` onu bir döngüde kullanıyor:

*Runnable:*

```c
#include <stdio.h>

int asalMi(int n) {
    if (n < 2) {
        return 0;
    }
    for (int i = 2; i * i <= n; i++) {
        if (n % i == 0) {
            return 0;
        }
    }
    return 1;
}

int main() {
    for (int n = 2; n <= 20; n++) {
        if (asalMi(n)) {
            printf("%d ", n);
        }
    }
    printf("\n");
    return 0;
}
```

### Kart 3: asalMi(9) adım adım

`i * i <= n` yeterli: 9'un bir böleni varsa 3'ten büyük olmayan bir böleni de vardır.

*Step through (8 steps):*

1. line 16 — main() · `asalMi(9)` çağrılıyor.
2. line 4 — main() › asalMi(n=9) · 9 < 2 yanlış.
3. line 7 — main() › asalMi(n=9, i=2) · i = 2: 2 * 2 = 4 <= 9 doğru.
4. line 8 — main() › asalMi(n=9, i=2) · 9 % 2 = 1: bölünmüyor.
5. line 7 — main() › asalMi(n=9, i=3) · i = 3: 3 * 3 = 9 <= 9 doğru.
6. line 8 — main() › asalMi(n=9, i=3) · 9 % 3 = 0: bölünüyor!
7. line 9 — main() › asalMi(n=9, i=3) · Asal değil: 0 döndürülür, döngü de biter.
8. line 16 — main() · prints `0↵`

```c
#include <stdio.h>

int asalMi(int n) {
    if (n < 2) {
        return 0;
    }
    for (int i = 2; i * i <= n; i++) {
        if (n % i == 0) {
            return 0;
        }
    }
    return 1;
}

int main() {
    printf("%d\n", asalMi(9));
    return 0;
}
```

### Kart 4: Fonksiyonu kur

İki sayının büyüğünü döndüren fonksiyonu ve onu kullanan `main`'i kur. Girinti de önemli.

*Put the lines in order (indentation counts):*

```c
#include <stdio.h>
int buyuk(int a, int b) {
    if (a > b) {
        return a;
    }
    return b;
}
int main() {
    printf("%d\n", buyuk(3, 8));
    return 0;
}
```

### Kart 5: Su ihtiyacı

`double` alan ve `double` döndüren bir fonksiyon. Bu program ne yazar?

*Predict:* output `2.10`

Options: `2.10` · `2` · `21.00`

```c
#include <stdio.h>

double suIhtiyaci(double kilo) {
    return kilo * 0.035;
}

int main() {
    printf("%.2f\n", suIhtiyaci(60));
    return 0;
}
```

### Kart 6: Kendin dene

*Challenge:* `basamakSayisi(4721)` 4 döndürsün: sayıyı 10'a bölerek basamakları say.

Expected output: `4`

```c
#include <stdio.h>

int basamakSayisi(int n) {
    int sayac = 0;
    while (n > 0) {
        n = n / 10;
    }
    return sayac;
}

int main() {
    printf("%d\n", basamakSayisi(4721));
    return 0;
}
```

### Kart 7: Özet

- Her fonksiyon tek bir iş yapsın; adı o işi söylesin.
- 1/0 döndüren fonksiyonlar `if` içinde doğrudan kullanılabilir.
- Önce küçük fonksiyonları yaz ve dene, sonra `main`'de birleştir.

*In your own words (Koda gives feedback):* Bir programı fonksiyonlara bölmek neden işe yarar? Kendi cümlenle anlat.

---

## ch4-t1 · Diziler — *draft, waiting for review; English and German follow*

### Kart 1: Aynı tipten birçok değer

Bir [[array|dizi]], aynı tipten değerleri yan yana tutar. Her elemana bir [[index|indisle]] ulaşırsın ve indis **0'dan** başlar:

```c
int notlar[5] = {70, 85, 90, 60, 75};
printf("%d\n", notlar[0]);   // 70
printf("%d\n", notlar[4]);   // 75
```

5 elemanlı bir dizinin son indisi 4'tür.

*Simpler explanation:* Dizi, numaralı dolaplar sırası gibidir. İlk dolabın numarası 0'dır.

### Kart 2: Hepsini yazdır

*Runnable:*

```c
#include <stdio.h>

int main() {
    int notlar[5] = {70, 85, 90, 60, 75};
    for (int i = 0; i < 5; i++) {
        printf("%d. not: %d\n", i, notlar[i]);
    }
    return 0;
}
```

Döngünün `i`'si dizinin indisi olarak kullanılıyor. Bir not daha ekle (dizinin boyunu ve döngüyü de değiştirmeyi unutma).

### Kart 3: Bellekte yan yana

Dizinin elemanları bellekte arka arkaya durur. `int` 4 bayt olduğu için her kutunun [[address|adresi]] bir öncekinden 4 fazladır.

*Step through (3 steps):*

1. line 4 — main(a=[10, 20, 30]) · Üç kutu yan yana: `a[0]` 0x20'de, `a[1]` 0x24'te, `a[2]` 0x28'de.
2. line 5 — main(a=[10, 25, 30]) · Yalnızca `a[1]` değişti.
3. line 6 — main(a=[10, 25, 30]) · prints `35↵` · 10 + 25 = 35.

```c
#include <stdio.h>

int main() {
    int a[3] = {10, 20, 30};
    a[1] = 25;
    printf("%d\n", a[0] + a[1]);
    return 0;
}
```

### Kart 4: Hangi eleman?

*Predict:* output `2`

Options: `8` · `2` · `9`

```c
#include <stdio.h>

int main() {
    int a[4] = {5, 8, 2, 9};
    printf("%d\n", a[2]);
    return 0;
}
```

### Kart 5: Kaç kez geçiyor?

Bir dizide bir değeri aramak için her elemana bakarsın. Bu program 3'ün kaç kez geçtiğini sayıyor:

*Runnable:*

```c
#include <stdio.h>

int main() {
    int sayilar[6] = {3, 1, 3, 7, 3, 2};
    int kez = 0;
    for (int i = 0; i < 6; i++) {
        if (sayilar[i] == 3) {
            kez++;
        }
    }
    printf("%d kez\n", kez);
    return 0;
}
```

### Kart 6: Bir fazla

Bu program 5 elemanlı diziyi yazdırırken sonda tuhaf bir sayı da yazıyor. Hatalı satırı bul.

*Spot the bug:* line 5 — İndisler 0'dan 4'e kadar. `i <= 5`, dizinin dışındaki `a[5]`'i de okur. `i < 5` olmalı.

- line 4: Dizi doğru tanımlanmış: 5 eleman.

```c
#include <stdio.h>

int main() {
    int a[5] = {1, 2, 3, 4, 5};
    for (int i = 0; i <= 5; i++) {
        printf("%d\n", a[i]);
    }
    return 0;
}
```

### Kart 7: Toplamı bul

Dizinin toplamını bulan programı tamamla. Doğru olunca 15 yazar.

*Fill the gap:* answers `5`, `i`

Hints: Dizide kaç eleman var? · Her turda hangi indisteki elemanı eklemelisin?

```c
#include <stdio.h>

int main() {
    int sayilar[5] = {1, 2, 3, 4, 5};
    int toplam = 0;
    for (int i = 0; i < ___; i++) {
        toplam += sayilar[___];
    }
    printf("%d\n", toplam);
    return 0;
}
```

### Kart 8: Kendin dene

*Challenge:* Diziyi sondan başa doğru yazdır: her sayı ayrı satırda.

Expected output: `9↵2↵8↵5`

```c
#include <stdio.h>

int main() {
    int a[4] = {5, 8, 2, 9};
    for (int i = 0; i < 4; i++) {
        printf("%d\n", a[i]);
    }
    return 0;
}
```

### Kart 9: Özet

- `tip ad[boyut] = {...};`
- İndis 0'dan başlar; son indis `boyut - 1`.
- Elemanlar bellekte yan yana durur.
- Dizinin dışına çıkmak (örneğin `a[5]`) hatadır ve derleyici seni durdurmaz.

---

## ch4-t2 · Çok Boyutlu Diziler — *draft, waiting for review; English and German follow*

### Kart 1: Satırlar ve sütunlar

İki boyutlu dizi bir tablo gibidir: `int t[2][3]` 2 satır ve 3 sütundur. `t[satır][sütun]` ile bir hücreye ulaşırsın.

```c
int t[2][3] = {
    {1, 2, 3},
    {4, 5, 6}
};
printf("%d\n", t[1][2]);   // 6
```

### Kart 2: Tabloyu yazdır

*Runnable:*

```c
#include <stdio.h>

int main() {
    int t[2][3] = {{1, 2, 3}, {4, 5, 6}};
    for (int i = 0; i < 2; i++) {
        for (int j = 0; j < 3; j++) {
            printf("%d ", t[i][j]);
        }
        printf("\n");
    }
    return 0;
}
```

Dıştaki döngü satırları, içteki döngü sütunları geziyor.

### Kart 3: Bellekte bir sıra

Bellekte tablo yoktur: satırlar arka arkaya dizilir. `t[1][0]`, 0'dan sayınca 3. kutudur.

*Step through (3 steps):*

1. line 4 — main(t=[1, 2, 3, 4, 5, 6]) · Önce 0. satır (1, 2, 3), hemen ardından 1. satır (4, 5, 6).
2. line 5 — main(t=[1, 2, 3, 9, 5, 6]) · `t[1][0]`: 1. satırın başı, yani 3. kutu.
3. line 6 — main(t=[1, 2, 3, 9, 5, 6]) · prints `12↵` · `t[1][0]` + `t[0][2]` = 9 + 3.

```c
#include <stdio.h>

int main() {
    int t[2][3] = {{1, 2, 3}, {4, 5, 6}};
    t[1][0] = 9;
    printf("%d\n", t[1][0] + t[0][2]);
    return 0;
}
```

### Kart 4: Köşegen

`m[i][i]`, satır ve sütun numarası aynı olan hücrelerdir: köşegen. Bu program ne yazar?

*Predict:* output `15`

Options: `15` · `45` · `12`

```c
#include <stdio.h>

int main() {
    int m[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int toplam = 0;
    for (int i = 0; i < 3; i++) {
        toplam += m[i][i];
    }
    printf("%d\n", toplam);
    return 0;
}
```

### Kart 5: Kaç hücre?

*Quiz:* `int x[3][4];` kaç tam sayı tutar?

- ✅ 12 — Evet: 3 satır × 4 sütun.
- ◻️ 7 — Boyutlar toplanmaz, çarpılır: 3 × 4.
- ◻️ 20 — İndisler 0'dan başlasa da hücre sayısı 3 × 4'tür.

### Kart 6: Yıldız karesi

3×3 yıldız çizen programı kur. İçteki döngü bir satır çizer; satır bitince alt satıra geçilir.

*Put the lines in order (indentation counts):*

```c
#include <stdio.h>
int main() {
    for (int i = 0; i < 3; i++) {
        for (int j = 0; j < 3; j++) {
            printf("*");
        }
        printf("\n");
    }
    return 0;
}
```

### Kart 7: Küçük bir tahta

Bir oyun tahtası da iki boyutlu bir karakter dizisidir. Taşı başka bir hücreye koyup tekrar çalıştır.

*Runnable:*

```c
#include <stdio.h>

int main() {
    char tahta[4][4];
    for (int i = 0; i < 4; i++) {
        for (int j = 0; j < 4; j++) {
            tahta[i][j] = '.';
        }
    }
    tahta[1][2] = 'P';
    for (int i = 0; i < 4; i++) {
        for (int j = 0; j < 4; j++) {
            printf("%c", tahta[i][j]);
        }
        printf("\n");
    }
    return 0;
}
```

### Kart 8: Kendin dene

*Challenge:* Her satırın toplamını ayrı bir satıra yaz: 6, 15 ve 24.

Expected output: `6↵15↵24`

```c
#include <stdio.h>

int main() {
    int m[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int toplam = 0;
    for (int i = 0; i < 3; i++) {
        for (int j = 0; j < 3; j++) {
            toplam += m[i][j];
        }
    }
    printf("%d\n", toplam);
    return 0;
}
```

### Kart 9: Özet

- `tip ad[satır][sütun]`; hücre `ad[i][j]`.
- İç içe döngülerle gezilir: dıştaki satır, içteki sütun.
- Bellekte satırlar arka arkaya durur.

---

## ch4-t3 · Diziler ve Fonksiyonlar — *draft, waiting for review; English and German follow*

### Kart 1: Diziyi fonksiyona vermek

Bir diziyi fonksiyona verirken boyutunu da ayrıca verirsin:

```c
int toplam(int dizi[], int n) { ... }
```

Önemli fark: `int` gibi tek bir değer kopyalanır, ama dizinin **kopyası gitmez**. Fonksiyon dizinin [[address|adresini]] alır; elemanları değiştirirse asıl dizi değişir.

### Kart 2: Toplam

*Runnable:*

```c
#include <stdio.h>

int toplam(int dizi[], int n) {
    int t = 0;
    for (int i = 0; i < n; i++) {
        t += dizi[i];
    }
    return t;
}

int main() {
    int notlar[4] = {70, 80, 90, 60};
    printf("%d\n", toplam(notlar, 4));
    return 0;
}
```

### Kart 3: Asıl dizi değişir

`dizi` bir kopya değil, `main`'deki `a`'yı gösteren bir adres. Ok, nereyi gösterdiğini çiziyor.

*Step through (5 steps):*

1. line 10 — main(a=[1, 2, 3]) · `main`'de `a` oluşturuldu.
2. line 5 — main(a=[2, 2, 3]) › ikiyeKatla(dizi→a, n=3, i=0) · `dizi`, `a`'nın adresini (0x10) tutuyor. `dizi[0]` değişince `a[0]` değişti.
3. line 5 — main(a=[2, 4, 3]) › ikiyeKatla(dizi→a, n=3, i=1)
4. line 5 — main(a=[2, 4, 6]) › ikiyeKatla(dizi→a, n=3, i=2)
5. line 12 — main(a=[2, 4, 6]) · prints `2 4 6↵` · Fonksiyon bitti; `a`'daki değişiklikler kaldı.

```c
#include <stdio.h>

void ikiyeKatla(int dizi[], int n) {
    for (int i = 0; i < n; i++) {
        dizi[i] = dizi[i] * 2;
    }
}

int main() {
    int a[3] = {1, 2, 3};
    ikiyeKatla(a, 3);
    printf("%d %d %d\n", a[0], a[1], a[2]);
    return 0;
}
```

### Kart 4: Ne yazılır?

*Predict:* output `0 8`

Options: `7 8` · `0 8` · `0 0`

```c
#include <stdio.h>

void sifirla(int d[]) {
    d[0] = 0;
}

int main() {
    int x[2] = {7, 8};
    sifirla(x);
    printf("%d %d\n", x[0], x[1]);
    return 0;
}
```

### Kart 5: Boyut neden ayrı?

*Quiz:* `int toplam(int dizi[], int n)` fonksiyonunda `n` neden gerekli?

- ✅ Fonksiyon yalnızca dizinin adresini alır; kaç eleman olduğunu bilemez. — Evet: `dizi` bir adrestir. Nerede bittiğini söyleyen bir bilgi yok, bu yüzden boyutu sen verirsin.
- ◻️ C'de her fonksiyon iki parametre almak zorunda. — Böyle bir kural yok.
- ◻️ `n` olmazsa dizi kopyalanır. — Dizi hiçbir zaman kopyalanmaz; `n` yalnızca uzunluğu söyler.

### Kart 6: Yer değiştirmek

Sıralamanın temel hareketi: iki elemanın yerini değiştirmek. Bunun için geçici bir kutu gerekir; yoksa bir değer kaybolur.

*Step through (6 steps):*

1. line 4 — main(a=[7, 3, 5])
2. line 5 — main(a=[7, 3, 5]) · 7 > 3 doğru: yer değiştirilecek.
3. line 6 — main(a=[7, 3, 5], gecici=7) · 7, `gecici`'ye kopyalandı.
4. line 7 — main(a=[3, 3, 5], gecici=7) · `a[0]`'a 3 yazıldı. 7 kaybolmadı: `gecici`'de duruyor.
5. line 8 — main(a=[3, 7, 5], gecici=7) · `a[1]`'e 7 yazıldı.
6. line 10 — main(a=[3, 7, 5]) · prints `3 7 5↵` · Blok bitti, `gecici` silindi.

```c
#include <stdio.h>

int main() {
    int a[3] = {7, 3, 5};
    if (a[0] > a[1]) {
        int gecici = a[0];
        a[0] = a[1];
        a[1] = gecici;
    }
    printf("%d %d %d\n", a[0], a[1], a[2]);
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* `enKucuk` fonksiyonu dizinin en küçük elemanını döndürsün. Çıktı 1 olmalı.

Expected output: `1`

```c
#include <stdio.h>

int enKucuk(int dizi[], int n) {
    int k = dizi[0];
    return k;
}

int main() {
    int a[4] = {4, 9, 1, 7};
    printf("%d\n", enKucuk(a, 4));
    return 0;
}
```

### Kart 8: Özet

- Dizi parametresi: `tip ad[]`, yanında boyut.
- Fonksiyon dizinin adresini alır; elemanları değiştirirse asıl dizi değişir.
- İki elemanın yerini değiştirmek için geçici bir değişken kullan.

---

## ch4-t4 · Dizi Örnekleri — *draft, waiting for review; English and German follow*

### Kart 1: Metin bir karakter dizisidir

C'de bir [[string|metin]], `char` dizisidir ve sonunda görünmeyen bir [[null-terminator|`'\0'`]] karakteri vardır. `"Ali"` 3 harftir ama 4 kutu kaplar.

*Step through (3 steps):*

1. line 4 — main(ad="Ali") · 'A', 'l', 'i' ve sonda '\0': dört kutu.
2. line 5 — main(ad="Vli") · İlk harf değişti; metin bir dizi olduğu için harfleri tek tek değiştirebilirsin.
3. line 6 — main(ad="Vli") · prints `Vli↵` · `%s`, '\0' görene kadar yazar.

```c
#include <stdio.h>

int main() {
    char ad[4] = "Ali";
    ad[0] = 'V';
    printf("%s\n", ad);
    return 0;
}
```

### Kart 2: Uzunluğu say

*Runnable:*

```c
#include <stdio.h>

int main() {
    char s[] = "Merhaba";
    int n = 0;
    while (s[n] != '\0') {
        n++;
    }
    printf("%d\n", n);
    return 0;
}
```

`'\0'` gelene kadar sayıyoruz. `char s[] = ...` yazınca boyutu derleyici kendisi hesaplar.

### Kart 3: Harfleri seç

*Predict:* output `dk`

Options: `dk` · `ko` · `kd`

```c
#include <stdio.h>

int main() {
    char s[] = "kod";
    printf("%c%c\n", s[2], s[0]);
    return 0;
}
```

### Kart 4: Büyük harfe çevir

Küçük harfler ASCII'de büyüklerinden 32 fazladır. Metni harf harf gezip çeviriyoruz:

*Runnable:*

```c
#include <stdio.h>

int main() {
    char s[] = "merhaba";
    for (int i = 0; s[i] != '\0'; i++) {
        if (s[i] >= 'a' && s[i] <= 'z') {
            s[i] = s[i] - 32;
        }
    }
    printf("%s\n", s);
    return 0;
}
```

### Kart 5: Harf harf yaz

Metnin her harfini ayrı satıra yazan programı kur. Bir satır bu programa ait değil.

*Put the lines in order (indentation counts):* distractors `for (int i = 0; i <= 3; i++) {`

```c
#include <stdio.h>
int main() {
    char s[] = "abc";
    for (int i = 0; s[i] != '\0'; i++) {
        printf("%c\n", s[i]);
    }
    return 0;
}
```

### Kart 6: Bir kutu eksik

Bu program bazen "Ali"nin arkasına tuhaf karakterler yazıyor. Hatalı satırı bul.

*Spot the bug:* line 4 — "Ali" 3 harf ve bir `'\0'`, yani 4 kutu ister. `ad[3]`'te `'\0'`'a yer kalmaz; `%s` nerede duracağını bilemez. `char ad[4]` (ya da `char ad[]`) olmalı.

- line 5: `%s` doğru; ama metnin sonunu bulması gerekiyor.

```c
#include <stdio.h>

int main() {
    char ad[3] = "Ali";
    printf("%s\n", ad);
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* Dizideki çift sayıların kaç tane olduğunu yaz. Çıktı 3 olmalı.

Expected output: `3`

```c
#include <stdio.h>

int main() {
    int a[5] = {3, 8, 6, 1, 4};
    int sayac = 0;
    for (int i = 0; i < 5; i++) {
        sayac++;
    }
    printf("%d\n", sayac);
    return 0;
}
```

### Kart 8: Özet

- Metin, `'\0'` ile biten bir `char` dizisidir.
- `"Ali"` için 4 kutu gerekir.
- Metni gezerken `s[i] != '\0'` koşulunu kullan.
- Harfler sayıdır: `'a' - 32` büyük `'A'`'dır.

*In your own words (Koda gives feedback):* Bir metnin sonunda neden `'\0'` var? Olmasaydı ne olurdu?

---

## ch5-t1 · C İşaretçiler (Pointers) — *draft, waiting for review; English and German follow*

### Kart 1: Adres tutan değişken

Her değişkenin bellekte bir [[address|adresi]] vardır. Bir [[pointer|işaretçi]], başka bir değişkenin adresini tutan değişkendir.

- `&x`: `x`'in adresi
- `int *p = &x;`: `p` bir `int` işaretçisi ve `x`'i gösteriyor
- `*p`: `p`'nin gösterdiği yerdeki değer

*Simpler explanation:* İşaretçi, bir evin adresinin yazılı olduğu kâğıt gibidir. Kâğıdı (`p`) değil, adresteki evi (`*p`) boyarsan ev (`x`) değişir.

### Kart 2: Ok ile izle

Ok, `p`'nin hangi kutuyu gösterdiğini çiziyor. `*p`'ye yazınca hangi kutu değişiyor?

*Step through (4 steps):*

1. line 4 — main(x=5)
2. line 5 — main(x=5, p→x) · `&x`, `x`'in adresi (0x10). `p` bu adresi tutuyor.
3. line 6 — main(x=8, p→x) · `*p = 8`: `p`'nin gösterdiği kutuya 8 yazıldı. `x` değişti!
4. line 7 — main(x=8, p→x) · prints `8↵`

```c
#include <stdio.h>

int main() {
    int x = 5;
    int *p = &x;
    *p = 8;
    printf("%d\n", x);
    return 0;
}
```

### Kart 3: Gerçek adresler

Gerçek adresler uzundur ve her çalıştırmada değişebilir. `%p` bir adresi yazdırır:

*Runnable:*

```c
#include <stdio.h>

int main() {
    int x = 5;
    int *p = &x;
    printf("x'in adresi: %p\n", (void *)&x);
    printf("p'nin tuttugu: %p\n", (void *)p);
    printf("*p: %d\n", *p);
    return 0;
}
```

### Kart 4: Ne yazılır?

*Predict:* output `7 7`

Options: `3 7` · `7 7` · `3 3`

```c
#include <stdio.h>

int main() {
    int a = 3;
    int *p = &a;
    *p = *p + 4;
    printf("%d %d\n", a, *p);
    return 0;
}
```

### Kart 5: Boş işaretçi

`NULL`, hiçbir yeri göstermeyen işaretçidir. Bir işaretçiyi henüz bir yere bağlamadıysan `NULL` yapmak iyi bir alışkanlıktır. Ama `NULL`'ın gösterdiği yere yazamazsın. Hatalı satırı bul.

*Spot the bug:* line 5 — `p` `NULL`: hiçbir kutuyu göstermiyor. `*p = 10` olmayan bir yere yazmaya çalışır ve program çöker. Önce `p = &x;` gibi geçerli bir adres ver.

- line 4: `NULL` ile başlamak güvenli; sorun sonra.

```c
#include <stdio.h>

int main() {
    int *p = NULL;
    *p = 10;
    printf("%d\n", *p);
    return 0;
}
```

### Kart 6: İlk değeri yok

*Quiz:* `int *p;` yazdın ve başka bir şey yapmadın. `p` için hangisi doğru?

- ✅ Rastgele bir yeri gösteriyor olabilir; `*p` kullanmak tehlikeli. — Evet: ilk değer verilmemiş bir işaretçi bilinmeyen bir adres tutar. `NULL` ya da geçerli bir adresle başlat.
- ◻️ Otomatik olarak `NULL`'dır. — Yerel değişkenler kendiliğinden sıfırlanmaz; içinde ne olduğu belli değildir.
- ◻️ 0 değerini tutan bir `int`'i gösterir. — Hiçbir şeyi bilinçli olarak göstermez.

### Kart 7: & ve *

Boşluklara `&` ya da `*` koy. Doğru olunca program 12 yazar.

*Fill the gap:* answers `&`, `*`

Hints: `p`'ye `x`'in adresi lazım. · `p`'nin gösterdiği değeri istiyorsun.

```c
#include <stdio.h>

int main() {
    int x = 12;
    int *p = ___x;
    printf("%d\n", ___p);
    return 0;
}
```

### Kart 8: Kendin dene

*Challenge:* `x`'e doğrudan dokunmadan, `p` üzerinden `x`'i iki katına çıkar. Çıktı 14 olmalı.

Expected output: `14`

```c
#include <stdio.h>

int main() {
    int x = 7;
    int *p = &x;
    printf("%d\n", x);
    return 0;
}
```

### Kart 9: Özet

- `&x`: adres; `*p`: adresteki değer.
- `int *p = &x;` `p`'yi `x`'e bağlar.
- `*p`'ye yazmak `x`'i değiştirir.
- `NULL` hiçbir yeri göstermez; onun üzerinden okuyup yazma.

---

## ch5-t2 · C İşaretçiler ve Diziler — *draft, waiting for review; English and German follow*

### Kart 1: Dizinin adı bir adrestir

Bir dizinin adı, ilk elemanının adresidir: `int *p = a;` ile `p`, `a[0]`'ı gösterir.

`p + 1` bir sonraki **elemanın** adresidir: `int` için 4 bayt ileri. Bu yüzden `*(p + i)` ile `a[i]` aynı şeydir.

### Kart 2: p++ ile ilerle

`p++` işaretçiyi bir eleman ileri taşır. Ok her adımda bir sonraki kutuya kayıyor.

*Step through (6 steps):*

1. line 4 — main(a=[4, 7, 9])
2. line 5 — main(a=[4, 7, 9], p→a[0]) · `p = a`: dizinin adı, ilk elemanın adresi (0x20).
3. line 6 — main(a=[4, 7, 9], p→a[1]) · `p++`: bir `int` ileri, yani 4 bayt: 0x24.
4. line 7 — main(a=[4, 7, 9], p→a[1]) · prints `7↵`
5. line 8 — main(a=[4, 7, 9], p→a[2]) · Bir eleman daha: 0x28.
6. line 9 — main(a=[4, 7, 9], p→a[2]) · prints `9↵`

```c
#include <stdio.h>

int main() {
    int a[3] = {4, 7, 9};
    int *p = a;
    p++;
    printf("%d\n", *p);
    p++;
    printf("%d\n", *p);
    return 0;
}
```

### Kart 3: Harf harf

Bir `char` işaretçisi de metnin harflerini tek tek gezebilir: `'\0'` gelene kadar ilerle.

*Runnable:*

```c
#include <stdio.h>

int main() {
    char s[] = "kod";
    char *p = s;
    while (*p != '\0') {
        printf("%c-", *p);
        p++;
    }
    printf("\n");
    return 0;
}
```

### Kart 4: İki adım ötesi

*Predict:* output `20 40`

Options: `20 40` · `10 30` · `20 30`

```c
#include <stdio.h>

int main() {
    int a[4] = {10, 20, 30, 40};
    int *p = a + 1;
    printf("%d %d\n", *p, *(p + 2));
    return 0;
}
```

### Kart 5: Aynı mı?

*Quiz:* `int a[5];` için `a[2]` ile `*(a + 2)` hakkında hangisi doğru?

- ✅ İkisi de aynı elemanı verir. — Evet: `a[i]`, aslında `*(a + i)`'nin kısa yazılışıdır.
- ◻️ `*(a + 2)`, `a[0] + 2` demektir. — Bu `*a + 2` olurdu: önce `*`, sonra `+`. Parantez burada sırayı değiştiriyor.
- ◻️ `a + 2` 2 bayt ileri gider. — 2 **eleman** ileri gider: `int` için 8 bayt.

### Kart 6: Tersten, işaretçiyle

Diziyi sondan başa `*(a + i)` ile yazan programı kur. Bir satır bu programa ait değil: önceliğe dikkat!

*Put the lines in order (indentation counts):* distractors `printf("%d\n", *a + i);`

```c
#include <stdio.h>
int main() {
    int a[3] = {1, 2, 3};
    for (int i = 2; i >= 0; i--) {
        printf("%d\n", *(a + i));
    }
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* `p` ile dizide ilerleyerek elemanların **çarpımını** bul. Çıktı 24 olmalı.

Expected output: `24`

```c
#include <stdio.h>

int main() {
    int a[3] = {2, 3, 4};
    int *p = a;
    int sonuc = 0;
    for (int i = 0; i < 3; i++) {
        sonuc += *p;
        p++;
    }
    printf("%d\n", sonuc);
    return 0;
}
```

### Kart 8: Özet

- Dizinin adı ilk elemanın adresidir.
- `p + i`, `i` eleman ilerisidir; `*(p + i)` ile `p[i]` aynıdır.
- `p++` işaretçiyi bir eleman ileri taşır.
- `*a + i` ile `*(a + i)` farklıdır: parantez önemli.

---

## ch5-t3 · C İşaretçiler ve Fonksiyonlar — *draft, waiting for review; English and German follow*

### Kart 1: Kopya yerine adres

Bir fonksiyona değişkenin kendisini verirsen kopyası gider; fonksiyon asıl değişkeni değiştiremez. **Adresini** verirsen fonksiyon, işaretçi üzerinden asıl değişkene ulaşır:

```c
void sifirla(int *p) {
    *p = 0;
}
...
sifirla(&x);
```

### Kart 2: Yer değiştirme

`degistir`'in `a` ve `b`'si, `main`'deki `x` ve `y`'yi gösteriyor. Oklar fonksiyonun içinden `main`'in kutularına uzanıyor.

*Step through (5 steps):*

1. line 10 — main(x=3, y=8)
2. line 4 — main(x=3, y=8) › degistir(a→x, b→y, gecici=3) · `a` `x`'in, `b` `y`'nin adresini tutuyor. `*a` (3) `gecici`'ye kopyalandı.
3. line 5 — main(x=8, y=8) › degistir(a→x, b→y, gecici=3) · `*a = *b`: `a`'nın gösterdiği `x`'e, `y`'deki 8 yazıldı.
4. line 6 — main(x=8, y=3) › degistir(a→x, b→y, gecici=3) · `*b = gecici`: `y`'ye 3 yazıldı.
5. line 12 — main(x=8, y=3) · prints `8 3↵` · Fonksiyon bitti; `x` ve `y`'deki değişiklikler kaldı.

```c
#include <stdio.h>

void degistir(int *a, int *b) {
    int gecici = *a;
    *a = *b;
    *b = gecici;
}

int main() {
    int x = 3, y = 8;
    degistir(&x, &y);
    printf("%d %d\n", x, y);
    return 0;
}
```

### Kart 3: Kopya mı, adres mi?

*Predict:* output `5 0`

Options: `5 0` · `0 0` · `5 5`

```c
#include <stdio.h>

void a(int x) {
    x = 0;
}

void b(int *x) {
    *x = 0;
}

int main() {
    int m = 5, n = 5;
    a(m);
    b(&n);
    printf("%d %d\n", m, n);
    return 0;
}
```

### Kart 4: İki sonuç birden

Bir fonksiyon yalnızca bir değer döndürebilir. Daha fazla sonuç için adresler kullanılır:

*Runnable:*

```c
#include <stdio.h>

void bol(int a, int b, int *bolum, int *kalan) {
    *bolum = a / b;
    *kalan = a % b;
}

int main() {
    int q, r;
    bol(17, 5, &q, &r);
    printf("Bolum: %d, Kalan: %d\n", q, r);
    return 0;
}
```

### Kart 5: & unutulursa

Bu program derlenmiyor. Hatalı satırı bul.

*Spot the bug:* line 9 — `sifirla` bir adres bekliyor ama `x`'in değeri (9) gönderiliyor. `sifirla(&x);` olmalı.

- line 4: Fonksiyon doğru: gösterdiği yere 0 yazıyor.

```c
#include <stdio.h>

void sifirla(int *p) {
    *p = 0;
}

int main() {
    int x = 9;
    sifirla(x);
    printf("%d\n", x);
    return 0;
}
```

### Kart 6: scanf'teki &

*Quiz:* `scanf("%d", &yas);` satırında neden `&` var?

- ✅ `scanf` okuduğu değeri `yas`'a yazabilsin diye adresini alıyor. — Evet: değeri değil, kutunun adresini verirsin; `scanf` o adrese yazar.
- ◻️ `&` metni sayıya çeviriyor. — Çeviriyi `%d` yapar; `&` yalnızca adresi verir.
- ◻️ Süs; olmasa da çalışır. — Olmazsa `scanf` bir değeri adres sanar ve program çökebilir.

### Kart 7: Kendin dene

*Challenge:* `sifirla` fonksiyonu, `p`'nin gösterdiği değeri 0 yapsın. Çıktı 0 olmalı.

Expected output: `0`

```c
#include <stdio.h>

void sifirla(int *p) {
    p = 0;
}

int main() {
    int x = 42;
    sifirla(&x);
    printf("%d\n", x);
    return 0;
}
```

### Kart 8: Özet

- Fonksiyonun asıl değişkeni değiştirmesi için adresini (`&x`) ver.
- Fonksiyonda `*p = ...` gösterilen yere yazar; `p = ...` yalnızca işaretçinin kendi kopyasını değiştirir.
- Birden çok sonuç için birden çok işaretçi parametre kullanılabilir.

---

## ch5-t4 · C Bellek Ayırma — *draft, waiting for review; English and German follow*

### Kart 1: Stack ve heap

Şimdiye kadarki değişkenler **stack**'te yaşadı: fonksiyon bitince silinirler ve boyutları önceden bellidir.

`malloc` ise **heap**'ten, program çalışırken istediğin kadar [[memory|bellek]] ayırır ve adresini döndürür. İşin bitince `free` ile geri verirsin. İkisi de `<stdlib.h>`'tadır.

*Simpler explanation:* Stack, masandaki çekmeceler gibidir: hazırdır ama sayısı bellidir. Heap ise depodan istediğin kadar kutu ödünç almak gibidir; işin bitince geri götürmen gerekir.

### Kart 2: malloc ve free

`malloc` heap'te bir blok ayırıyor; `p` onu gösteriyor. `free`'den sonra ne olduğuna dikkat et.

*Step through (7 steps):*

1. line 5 — main(p→#1) · heap: #1=[?, ?, ?] · `malloc` heap'te 3 `int`'lik (12 bayt) yer ayırdı ve adresini döndürdü. İçi henüz belirsiz.
2. line 6 — main(p→#1) · heap: #1=[10, ?, ?] · `p[0]`: bloğun ilk kutusu.
3. line 7 — main(p→#1) · heap: #1=[10, 20, ?]
4. line 8 — main(p→#1) · heap: #1=[10, 20, 30]
5. line 9 — main(p→#1) · heap: #1=[10, 20, 30] · prints `40↵`
6. line 10 — main(p→#1) · heap: #1=[10, 20, 30] (freed) · `free`: blok geri verildi. Ama `p` hâlâ eski adresi tutuyor: onu kullanmak tehlikeli!
7. line 11 — main(p→NULL) · heap: #1=[10, 20, 30] (freed) · `p = NULL`: artık hiçbir yeri göstermiyor. Güvenli.

```c
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *p = malloc(3 * sizeof(int));
    p[0] = 10;
    p[1] = 20;
    p[2] = 30;
    printf("%d\n", p[0] + p[2]);
    free(p);
    p = NULL;
    return 0;
}
```

### Kart 3: Boyutu sen seç

`malloc`'un asıl gücü: boyut çalışırken belli olabilir. `malloc` yer bulamazsa `NULL` döndürür; bunu denetlemek iyi bir alışkanlıktır.

*Runnable:*

```c
#include <stdio.h>
#include <stdlib.h>

int main() {
    int n = 5;
    int *kareler = malloc(n * sizeof(int));
    if (kareler == NULL) {
        return 1;
    }
    for (int i = 0; i < n; i++) {
        kareler[i] = i * i;
    }
    for (int i = 0; i < n; i++) {
        printf("%d ", kareler[i]);
    }
    printf("\n");
    free(kareler);
    return 0;
}
```

`n`'i değiştirip tekrar çalıştır.

### Kart 4: İki işaretçi, bir blok

*Predict:* output `9`

Options: `7` · `9` · `0`

```c
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *p = malloc(sizeof(int));
    *p = 7;
    int *q = p;
    *q = 9;
    printf("%d\n", *p);
    free(p);
    return 0;
}
```

*Simpler explanation:* `q = p` yeni bir blok ayırmaz: iki işaretçi aynı kutuyu gösterir.

### Kart 5: Geri verilen bellek

*Quiz:* `malloc` ile ayrılan bellek ne zaman geri verilir?

- ✅ Sen `free` çağırdığında (ya da program bittiğinde) — Evet: stack'teki değişkenlerin aksine kendiliğinden silinmez.
- ◻️ Onu ayıran fonksiyon bitince — Heap'teki blok fonksiyon bitince de yaşar; bu yüzden fonksiyondan döndürülebilir.
- ◻️ Hemen bir sonraki satırda — Hayır; `free` çağırana kadar senindir.

### Kart 6: Verdikten sonra kullanmak

Bu programın son satırında bir sorun var. Hatalı satırı bul.

*Spot the bug:* line 8 — `free(p)`'den sonra blok artık senin değil. `*p` okumak tanımsız davranıştır: bazen çalışır gibi görünür, bazen çöker. Değeri `free`'den önce kullan.

- line 7: `free` doğru; sorun ondan sonra bloğa dokunmak.

```c
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *p = malloc(sizeof(int));
    *p = 5;
    free(p);
    printf("%d\n", *p);
    return 0;
}
```

### Kart 7: malloc'u tamamla

Boşlukları doldur. Doğru olunca program 9 yazar.

*Fill the gap:* answers `sizeof`, `free`

Hints: Bir `int`'in kaç bayt olduğunu söyleyen operatör. · İşin bitince bloğu geri ver.

```c
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *d = malloc(4 * ___(int));
    for (int i = 0; i < 4; i++) {
        d[i] = i * i;
    }
    printf("%d\n", d[3]);
    ___(d);
    return 0;
}
```

### Kart 8: Kendin dene

*Challenge:* Heap'te 4 elemanlık bir dizi ayır, içine 1, 2, 3, 4 yaz ve toplamlarını yazdır. Çıktı 10 olmalı.

Expected output: `10`

```c
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *d = malloc(4 * sizeof(int));
    int toplam = 0;
    for (int i = 0; i < 4; i++) {
        d[i] = i + 1;
        toplam += 1;
    }
    printf("%d\n", toplam);
    free(d);
    return 0;
}
```

### Kart 9: Özet

- `malloc(bayt)` heap'ten yer ayırır ve adresini döndürür; olmazsa `NULL`.
- Boyut için `n * sizeof(tip)` yaz.
- İşin bitince `free(p);`, sonra `p = NULL;`.
- `free`'den sonra bloğa dokunma.

*In your own words (Koda gives feedback):* Stack ile heap arasındaki farkı kendi cümlenle anlat. `malloc`'a ne zaman ihtiyaç duyarsın?

---

## ch5-t5 · C İşaretçi Örnekler — *draft, waiting for review; English and German follow*

### Kart 1: İşaretçilerle düşün

İşaretçilerle çalışırken iki soruyu sor: işaretçi **neyi** gösteriyor ve **ne zaman** ilerliyor? Bu derste ikisini birlikte kullanacaksın.

### Kart 2: Sesli harfler

*Runnable:*

```c
#include <stdio.h>

int main() {
    char s[] = "programlama";
    int sesli = 0;
    for (char *p = s; *p != '\0'; p++) {
        if (*p == 'a' || *p == 'e' || *p == 'i' || *p == 'o' || *p == 'u') {
            sesli++;
        }
    }
    printf("%d\n", sesli);
    return 0;
}
```

`for` döngüsünün değişkeni bir işaretçi: her turda bir harf ilerliyor.

### Kart 3: *p++

`*p++` önce `*p`'yi kullanır, **sonra** `p`'yi ilerletir. Bu program ne yazar?

*Predict:* output `5↵6`

Options: `5↵6` · `6↵6` · `5↵5`

```c
#include <stdio.h>

int main() {
    int a[3] = {5, 6, 7};
    int *p = a;
    printf("%d\n", *p++);
    printf("%d\n", *p);
    return 0;
}
```

### Kart 4: 0'a kadar

Dizide 0 görene kadar sayıları yazan programı kur. Bir satır bu programa ait değil.

*Put the lines in order (indentation counts):* distractors `(*p)++;`

```c
#include <stdio.h>
int main() {
    int a[4] = {3, 6, 9, 0};
    int *p = a;
    while (*p != 0) {
        printf("%d\n", *p);
        p++;
    }
    return 0;
}
```

### Kart 5: İlerlemeyen işaretçi

Bu program "kod" yazmalıydı ama hep aynı harfi yazıyor ve durmuyor. Hatalı satırı bul.

*Spot the bug:* line 7 — `p` hiç ilerlemiyor: hep 'k'yı gösteriyor ve koşul hep doğru. Bu satırdan sonra `p++;` gerekir.

- line 6: Koşul doğru: `'\0'` gelene kadar dön.

```c
#include <stdio.h>

int main() {
    char s[] = "kod";
    char *p = s;
    while (*p != '\0') {
        printf("%c", *p);
    }
    printf("\n");
    return 0;
}
```

### Kart 6: Kendin dene

*Challenge:* `p` ile dizide ilerleyerek en büyük elemanı bul. Çıktı 11 olmalı.

Expected output: `11`

```c
#include <stdio.h>

int main() {
    int a[4] = {4, 11, 7, 2};
    int *p = a;
    int enBuyuk = *p;
    printf("%d\n", enBuyuk);
    return 0;
}
```

### Kart 7: Özet

- Bir `char *` ile metni `'\0'`'a kadar gezebilirsin.
- `*p++`: önce değer, sonra ilerleme. `(*p)++`: değeri artırır, `p` yerinde kalır.
- Döngüde işaretçiyi ilerletmeyi unutma.

*In your own words (Koda gives feedback):* `*p++` ile `(*p)++` arasındaki farkı bir örnekle anlat.

---

## ch6-t1 · C Yapılar — *draft, waiting for review; English and German follow*

### Kart 1: Farklı tipleri bir arada tutmak

Bir [[struct|yapı]], birbiriyle ilgili ama farklı tipteki değerleri tek bir adla toplar:

```c
struct ogrenci {
    char ad[20];
    int yas;
    double ortalama;
};
```

Bu, yeni bir tip tanımlar. Alanlara nokta ile ulaşırsın: `s.yas`.

*Simpler explanation:* Yapı bir kimlik kartı gibidir: ad, yaş ve fotoğraf farklı türde bilgiler ama hepsi aynı kartta durur.

### Kart 2: İlk yapın

*Runnable:*

```c
#include <stdio.h>

struct ogrenci {
    char ad[20];
    int yas;
    double ortalama;
};

int main() {
    struct ogrenci s = {"Deniz", 19, 3.4};
    printf("%s, %d yasinda, ortalama %.1f\n", s.ad, s.yas, s.ortalama);
    return 0;
}
```

### Kart 3: Bellekte bir yapı

Bir yapı değişkeni, alanlarını içinde taşıyan tek bir kutudur.

*Step through (3 steps):*

1. line 9 — main(p={x: 3, y: 4}) · `p` iki alanıyla birlikte oluşturuldu: `x` 3, `y` 4.
2. line 10 — main(p={x: 7, y: 4}) · `p.x = 7`: yalnızca `x` alanı değişti.
3. line 11 — main(p={x: 7, y: 4}) · prints `7 4↵`

```c
#include <stdio.h>

struct nokta {
    int x;
    int y;
};

int main() {
    struct nokta p = {3, 4};
    p.x = 7;
    printf("%d %d\n", p.x, p.y);
    return 0;
}
```

### Kart 4: Alanların yeri

Derleyici her alanı, tipinin sevdiği bir adrese koyar; aralarda **boşluk** (padding) kalabilir. Alanların sırasını değiştir ve `sizeof`'un nasıl değiştiğine bak.

*Struct layout:* `struct kayit { char harf; int yas; char sinif; }`

### Kart 5: Yapı kopyalanır

Bir yapıyı başka bir yapıya atadığında tüm alanları kopyalanır. Bu program ne yazar?

*Predict:* output `5 9`

Options: `5 9` · `9 9` · `5 5`

```c
#include <stdio.h>

struct sayac {
    int n;
};

int main() {
    struct sayac a = {5};
    struct sayac b = a;
    b.n = 9;
    printf("%d %d\n", a.n, b.n);
    return 0;
}
```

### Kart 6: Noktalı virgül

Bu program derlenmiyor. Hatalı satırı bul.

*Spot the bug:* line 5 — Yapı tanımı `};` ile biter: kapanan süslü parantezden sonra noktalı virgül gerekir.

- line 8: Değişken doğru tanımlanmış.

```c
#include <stdio.h>

struct kitap {
    int sayfa;
}

int main() {
    struct kitap k = {320};
    printf("%d\n", k.sayfa);
    return 0;
}
```

### Kart 7: Yapıyı kullan

Boşlukları doldur. Doğru olunca program 320 yazar.

*Fill the gap:* answers `struct`, `sayfa`

Hints: Yapı tipinin adı iki kelimedir. · Hangi alanda 320 var?

```c
#include <stdio.h>

struct kitap {
    int sayfa;
    int yil;
};

int main() {
    ___ kitap k = {320, 2020};
    printf("%d\n", k.___);
    return 0;
}
```

### Kart 8: Kendin dene

*Challenge:* Dikdörtgenin alanını (`en` × `boy`) yazdır. Çıktı 20 olmalı.

Expected output: `20`

```c
#include <stdio.h>

struct dikdortgen {
    int en;
    int boy;
};

int main() {
    struct dikdortgen d = {4, 5};
    printf("%d\n", d.en + d.boy);
    return 0;
}
```

### Kart 9: Özet

- `struct ad { alanlar };` yeni bir tip tanımlar; sonunda `;` var.
- `struct ad degisken = {...};` ve `degisken.alan`.
- Atama tüm alanları kopyalar.
- Alanların arasında boşluk olabilir; `sizeof` toplamdan büyük çıkabilir.

---

## ch6-t2 · C Yapılar ve İşaretçiler — *draft, waiting for review; English and German follow*

### Kart 1: Yapıyı gösteren işaretçi

Bir yapının adresini bir işaretçide tutabilirsin: `struct nokta *p = &a;`

Alanlara işaretçi üzerinden ulaşmak için `->` kullanılır: `p->x`, `(*p).x`'in kısa yazılışıdır.

### Kart 2: Ok ile alan

*Step through (4 steps):*

1. line 9 — main(a={x: 1, y: 2})
2. line 10 — main(a={x: 1, y: 2}, p→a) · `p`, `a`'nın adresini tutuyor.
3. line 11 — main(a={x: 1, y: 10}, p→a) · `p->y = 10`: `p`'nin gösterdiği yapının `y` alanı değişti.
4. line 12 — main(a={x: 1, y: 10}, p→a) · prints `1 10↵`

```c
#include <stdio.h>

struct nokta {
    int x;
    int y;
};

int main() {
    struct nokta a = {1, 2};
    struct nokta *p = &a;
    p->y = 10;
    printf("%d %d\n", a.x, a.y);
    return 0;
}
```

### Kart 3: İki nokta

İki noktanın x ve y farkları, aralarındaki uzaklığın temelidir. Bu program uzaklığın **karesini** hesaplıyor:

*Runnable:*

```c
#include <stdio.h>

struct nokta {
    int x;
    int y;
};

int uzaklikKare(struct nokta *a, struct nokta *b) {
    int dx = b->x - a->x;
    int dy = b->y - a->y;
    return dx * dx + dy * dy;
}

int main() {
    struct nokta p = {1, 1};
    struct nokta q = {7, 9};
    printf("%d\n", uzaklikKare(&p, &q));
    return 0;
}
```

### Kart 4: İki yazılış

*Predict:* output `7`

Options: `7` · `3` · `34`

```c
#include <stdio.h>

struct nokta {
    int x;
    int y;
};

int main() {
    struct nokta a = {3, 4};
    struct nokta *p = &a;
    printf("%d\n", (*p).x + p->y);
    return 0;
}
```

### Kart 5: Parantez neden?

*Quiz:* `*p.x` neden çalışmaz?

- ✅ `.` önce uygulanır: `*(p.x)` olur, ama `p` bir yapı değil, işaretçi. — Evet: `.`'nın önceliği `*`'tan yüksek. Bu yüzden `(*p).x` ya da kısaca `p->x` yazılır.
- ◻️ `*` yapılarla hiç kullanılamaz. — Kullanılır: `(*p).x` geçerlidir.
- ◻️ Çalışır; `p->x` ile aynıdır. — Parantez olmadan anlamı değişir ve derlenmez.

### Kart 6: Heap'te bir yapı

`malloc` ile bir yapı için de yer ayırabilirsin:

*Runnable:*

```c
#include <stdio.h>
#include <stdlib.h>

struct urun {
    int stok;
    double fiyat;
};

int main() {
    struct urun *u = malloc(sizeof(struct urun));
    if (u == NULL) {
        return 1;
    }
    u->stok = 12;
    u->fiyat = 4.5;
    printf("%d adet, toplam %.2f\n", u->stok, u->stok * u->fiyat);
    free(u);
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* `p` üzerinden noktayı x'te 2, y'de 3 kaydır. Çıktı "5 7" olmalı.

Expected output: `5 7`

```c
#include <stdio.h>

struct nokta {
    int x;
    int y;
};

int main() {
    struct nokta a = {3, 4};
    struct nokta *p = &a;
    printf("%d %d\n", a.x, a.y);
    return 0;
}
```

### Kart 8: Özet

- `struct tip *p = &degisken;`
- `p->alan` ile `(*p).alan` aynıdır.
- `*p.alan` yanlıştır: `.` önce uygulanır.
- Heap'te yapı: `malloc(sizeof(struct tip))`, sonra `free`.

---

## ch6-t3 · C Yapılar ve Fonksiyonlar — *draft, waiting for review; English and German follow*

### Kart 1: Kopya ya da adres

Bir yapıyı fonksiyona doğrudan verirsen **kopyası** gider; fonksiyon asıl yapıyı değiştiremez. Adresini verirsen değiştirebilir. Büyük yapılarda adres vermek, kopyalamaktan da hızlıdır.

### Kart 2: İki fonksiyon, iki sonuç

`yatir` kopyaya, `yatirGercek` asıl hesaba para yatırıyor. Adım adım izle.

*Step through (4 steps):*

1. line 16 — main(a={bakiye: 100})
2. line 8 — main(a={bakiye: 100}) › yatir(h={bakiye: 150}) · `h`, `a`'nın kopyası; 50 kopyaya eklendi. `a` hâlâ 100.
3. line 12 — main(a={bakiye: 150}) › yatirGercek(h→a) · Bu kez `h`, `a`'nın adresini tutuyor: 50 asıl hesaba eklendi.
4. line 19 — main(a={bakiye: 150}) · prints `150↵`

```c
#include <stdio.h>

struct hesap {
    int bakiye;
};

void yatir(struct hesap h) {
    h.bakiye += 50;
}

void yatirGercek(struct hesap *h) {
    h->bakiye += 50;
}

int main() {
    struct hesap a = {100};
    yatir(a);
    yatirGercek(&a);
    printf("%d\n", a.bakiye);
    return 0;
}
```

### Kart 3: Yapı döndürmek

Bir fonksiyon bir yapı da döndürebilir:

*Runnable:*

```c
#include <stdio.h>

struct nokta {
    int x;
    int y;
};

struct nokta orta(struct nokta a, struct nokta b) {
    struct nokta m = {(a.x + b.x) / 2, (a.y + b.y) / 2};
    return m;
}

int main() {
    struct nokta p = {0, 0};
    struct nokta q = {8, 6};
    struct nokta m = orta(p, q);
    printf("(%d, %d)\n", m.x, m.y);
    return 0;
}
```

### Kart 4: Hangisi değişti?

*Predict:* output `4 0`

Options: `4 0` · `0 0` · `4 4`

```c
#include <stdio.h>

struct s {
    int n;
};

void f(struct s x) {
    x.n = 0;
}

void g(struct s *x) {
    x->n = 0;
}

int main() {
    struct s a = {4}, b = {4};
    f(a);
    g(&b);
    printf("%d %d\n", a.n, b.n);
    return 0;
}
```

### Kart 5: Noktayı yazdır

Bir noktayı işaretçiyle alıp yazdıran fonksiyonu ve `main`'i kur.

*Put the lines in order (indentation counts):*

```c
#include <stdio.h>
struct nokta {
    int x;
    int y;
};
void yaz(struct nokta *p) {
    printf("(%d, %d)\n", p->x, p->y);
}
int main() {
    struct nokta a = {2, 5};
    yaz(&a);
    return 0;
}
```

### Kart 6: Neden adres?

*Quiz:* 100 alanlı büyük bir yapıyı yalnızca okuyacak bir fonksiyona neden adresini vermek iyi bir fikir?

- ✅ Tüm alanları kopyalamak yerine yalnızca bir adres gider; daha hızlıdır. — Evet. Değiştirmeyecekse `const struct tip *p` yazarak bunu açıkça söyleyebilirsin.
- ◻️ Yapılar fonksiyona başka türlü verilemez. — Verilebilir; kopya olarak gider.
- ◻️ Adres verince yapı küçülür. — Yapı aynı kalır; yalnızca kopyalanmaz.

### Kart 7: Kendin dene

*Challenge:* `buyut` dikdörtgenin enini ve boyunu iki katına çıkarsın. Çıktı "8 10" olmalı.

Expected output: `8 10`

```c
#include <stdio.h>

struct dikdortgen {
    int en;
    int boy;
};

void buyut(struct dikdortgen d) {
    d.en = d.en * 2;
    d.boy = d.boy * 2;
}

int main() {
    struct dikdortgen r = {4, 5};
    buyut(r);
    printf("%d %d\n", r.en, r.boy);
    return 0;
}
```

### Kart 8: Özet

- Yapıyı doğrudan vermek: kopya gider, asıl değişmez.
- Adresini vermek (`&a`, `struct tip *p`): fonksiyon asıl yapıyı değiştirebilir.
- Fonksiyonlar yapı döndürebilir.

---

## ch6-t4 · C Unions — *draft, waiting for review; English and German follow*

### Kart 1: Aynı yeri paylaşan alanlar

`union` bir yapıya benzer ama tüm alanları **aynı belleği** paylaşır. Boyutu en büyük alanınki kadardır ve bir anda yalnızca bir alan anlamlıdır: en son yazdığın.

```c
union kutu {
    int i;
    double d;
};
```

*Simpler explanation:* Tek kişilik bir dolap düşün: içine ya ceket ya da şemsiye koyabilirsin; ikisini birden değil.

### Kart 2: Boyutları karşılaştır

*Runnable:*

```c
#include <stdio.h>

struct s {
    int i;
    double d;
};

union u {
    int i;
    double d;
};

int main() {
    printf("struct: %zu bayt\n", sizeof(struct s));
    printf("union: %zu bayt\n", sizeof(union u));
    return 0;
}
```

`struct` iki alanı yan yana tutar; `union` ise yalnızca en büyüğü kadar yer kaplar.

### Kart 3: Son yazılan kazanır

*Predict:* output `2.5`

Options: `3` · `2.5` · `5.5`

```c
#include <stdio.h>

union kutu {
    int i;
    double d;
};

int main() {
    union kutu k;
    k.i = 3;
    k.d = 2.5;
    printf("%.1f\n", k.d);
    return 0;
}
```

`k.d = 2.5` yazılınca `k.i`'deki 3'ün üzerine yazıldı. Artık `k.i` anlamsız bir değer tutuyor.

### Kart 4: Kaç bayt?

*Quiz:* `union { char c; int i; double d; }` kaç bayt kaplar?

- ✅ En büyük alan kadar: 8 — Evet: alanlar aynı yeri paylaşır; en büyüğü `double` (8 bayt).
- ◻️ Hepsinin toplamı: 13 — Toplam bir `struct` için geçerli olurdu (boşluklarla birlikte daha da büyük).
- ◻️ En küçüğü kadar: 1 — En büyük alan sığmalı.

### Kart 5: Etiketli union

Hangi alanın geçerli olduğunu hatırlamak için union genellikle bir **etiketle** birlikte kullanılır:

*Runnable:*

```c
#include <stdio.h>

struct deger {
    char tur;
    union {
        int i;
        double d;
    } v;
};

void yaz(struct deger x) {
    if (x.tur == 'i') {
        printf("%d\n", x.v.i);
    } else {
        printf("%.2f\n", x.v.d);
    }
}

int main() {
    struct deger a = {'i', {.i = 42}};
    struct deger b = {'d', {.d = 3.75}};
    yaz(a);
    yaz(b);
    return 0;
}
```

### Kart 6: Yanlış alan

Bu program anlamsız bir sayı yazıyor. Hatalı satırı bul.

*Spot the bug:* line 11 — En son `d`'ye yazıldı; `i` aynı baytları bir tam sayı gibi okur ve anlamsız bir değer verir. `printf("%.1f\n", k.d);` olmalı.

- line 10: `d`'ye yazmak doğru; sorun sonra hangi alanın okunduğu.

```c
#include <stdio.h>

union kutu {
    int i;
    double d;
};

int main() {
    union kutu k;
    k.d = 1.5;
    printf("%d\n", k.i);
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* `tur` 'd' iken `d` alanını iki basamakla yazdır. Çıktı 2.50 olmalı.

Expected output: `2.50`

```c
#include <stdio.h>

int main() {
    char tur = 'd';
    union {
        int i;
        double d;
    } v;
    v.d = 2.5;
    if (tur == 'i') {
        printf("%d\n", v.i);
    }
    return 0;
}
```

### Kart 8: Özet

- `union`'ın alanları aynı belleği paylaşır; boyutu en büyük alan kadardır.
- Yalnızca en son yazılan alan anlamlıdır.
- Hangi alanın geçerli olduğunu bir etiketle (`tur`) takip et.

---

## ch6-t5 · C Yapı (Struct) Örnekleri — *draft, waiting for review; English and German follow*

### Kart 1: Yapı dizileri

Bir sınıfın öğrencileri, bir mağazanın ürünleri… Aynı türden birçok kaydı bir **yapı dizisinde** tutarsın: `s[i].puan`, `i`'nci kaydın puanıdır.

### Kart 2: Sınıf ortalaması

*Runnable:*

```c
#include <stdio.h>

struct ogrenci {
    char ad[10];
    int puan;
};

int main() {
    struct ogrenci s[3] = {{"Ece", 70}, {"Can", 90}, {"Ada", 80}};
    int toplam = 0;
    for (int i = 0; i < 3; i++) {
        printf("%s: %d\n", s[i].ad, s[i].puan);
        toplam += s[i].puan;
    }
    printf("Ortalama: %.1f\n", toplam / 3.0);
    return 0;
}
```

### Kart 3: En iyisini bul

Şimdiye kadarki en iyinin **indisini** tutup her kaydı onunla karşılaştırıyoruz.

*Step through (7 steps):*

1. line 10 — main(enIyi=0) · Şimdilik en iyi 0. kayıt: Ece (70).
2. line 11 — main(enIyi=0, i=1)
3. line 12 — main(enIyi=0, i=1) · Can'ın 90'ı > Ece'nin 70'i: doğru.
4. line 13 — main(enIyi=1, i=1)
5. line 11 — main(enIyi=1, i=2)
6. line 12 — main(enIyi=1, i=2) · Ada'nın 80'i > Can'ın 90'ı: yanlış.
7. line 16 — main(enIyi=1) · prints `Can↵`

```c
#include <stdio.h>

struct ogrenci {
    char ad[10];
    int puan;
};

int main() {
    struct ogrenci s[3] = {{"Ece", 70}, {"Can", 90}, {"Ada", 80}};
    int enIyi = 0;
    for (int i = 1; i < 3; i++) {
        if (s[i].puan > s[enIyi].puan) {
            enIyi = i;
        }
    }
    printf("%s\n", s[enIyi].ad);
    return 0;
}
```

### Kart 4: Sırayı düzenle

Bir kayıttaki alanları büyükten küçüğe sıralamak boşluğu azaltır. Dene: `sizeof` kaça kadar iniyor?

*Struct layout:* `struct kayit { char harf; double ortalama; char sinif; int yas; }`

### Kart 5: İlk harf

*Predict:* output `C 70`

Options: `C 70` · `E 90` · `Can 70`

```c
#include <stdio.h>

struct ogrenci {
    char ad[10];
    int puan;
};

int main() {
    struct ogrenci s[2] = {{"Ece", 70}, {"Can", 90}};
    printf("%c %d\n", s[1].ad[0], s[0].puan);
    return 0;
}
```

### Kart 6: Ürünleri yazdır

Bir yapı dizisindeki ürünleri yazdıran programı kur.

*Put the lines in order (indentation counts):*

```c
#include <stdio.h>
struct urun {
    char ad[10];
    int fiyat;
};
int main() {
    struct urun u[2] = {{"Kalem", 5}, {"Defter", 12}};
    for (int i = 0; i < 2; i++) {
        printf("%s: %d\n", u[i].ad, u[i].fiyat);
    }
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* Ürünlerin toplam fiyatını yazdır. Çıktı 17 olmalı.

Expected output: `17`

```c
#include <stdio.h>

struct urun {
    char ad[10];
    int fiyat;
};

int main() {
    struct urun u[2] = {{"Kalem", 5}, {"Defter", 12}};
    int toplam = 0;
    for (int i = 0; i < 2; i++) {
        toplam++;
    }
    printf("%d\n", toplam);
    return 0;
}
```

### Kart 8: Özet

- Yapı dizisi: `struct tip ad[n]`, eleman `ad[i].alan`.
- "En iyi" gibi aramalarda değeri değil, indisi tutmak işe yarar.
- Alanları büyükten küçüğe sıralamak boşluğu azaltır.

---

## ch6-t6 · C Dosya İşleme — *draft, waiting for review; English and German follow*

### Kart 1: Dosyalar

Program bitince değişkenler kaybolur; kalıcı bir şey için [[file|dosyaya]] yazarsın.

- `FILE *f = fopen("ad.txt", "w");` açar. Modlar: `"w"` yaz (siler, yoksa oluşturur), `"r"` oku, `"a"` sona ekle.
- `fprintf(f, ...)` yazar, `fscanf(f, ...)` ya da `fgets` okur.
- `fclose(f);` kapatır.

Açılamazsa `fopen` `NULL` döndürür.

### Kart 2: Yaz, sonra oku

Dosya paneli, program ilerledikçe dosyanın içinde ne olduğunu gösteriyor.

*Step through (8 steps):*

1. line 4 — main(f=notlar.txt (w)) · files: notlar.txt=`` · `"w"`: dosya boş olarak açıldı (yoksa oluşturuldu).
2. line 5 — main(f=notlar.txt (w)) · files: notlar.txt=`Ali 85↵`
3. line 6 — main(f=notlar.txt (w)) · files: notlar.txt=`Ali 85↵Ece 92↵`
4. line 7 — main(f=notlar.txt (w)) · files: notlar.txt=`Ali 85↵Ece 92↵` · `fclose`: yazılanlar kaydedildi.
5. line 8 — main(f=notlar.txt (r)) · files: notlar.txt=`Ali 85↵Ece 92↵` · Şimdi okumak için açıldı; okuma dosyanın başından başlar.
6. line 11 — main(f=notlar.txt (r), ad="Ali", puan=85) · files: notlar.txt=`Ali 85↵Ece 92↵` · `fscanf` bir kelime ve bir sayı okudu: ilk satır.
7. line 12 — main(f=notlar.txt (r), ad="Ali", puan=85) · files: notlar.txt=`Ali 85↵Ece 92↵` · prints `Ali: 85↵`
8. line 13 — main(f=notlar.txt (r), ad="Ali", puan=85) · files: notlar.txt=`Ali 85↵Ece 92↵`

```c
#include <stdio.h>

int main() {
    FILE *f = fopen("notlar.txt", "w");
    fprintf(f, "Ali 85\n");
    fprintf(f, "Ece 92\n");
    fclose(f);
    f = fopen("notlar.txt", "r");
    char ad[10];
    int puan;
    fscanf(f, "%s %d", ad, &puan);
    printf("%s: %d\n", ad, puan);
    fclose(f);
    return 0;
}
```

### Kart 3: Sona ekle

*Runnable:*

```c
#include <stdio.h>

int main() {
    FILE *f = fopen("gunluk.txt", "w");
    fprintf(f, "Pazartesi: 2 saat\n");
    fclose(f);

    f = fopen("gunluk.txt", "a");
    fprintf(f, "Sali: 1 saat\n");
    fclose(f);

    f = fopen("gunluk.txt", "r");
    char satir[50];
    while (fgets(satir, 50, f) != NULL) {
        printf("%s", satir);
    }
    fclose(f);
    return 0;
}
```

`"a"` yerine `"w"` yazıp çalıştır: Pazartesi satırı kaybolur.

### Kart 4: Yeniden w

*Predict:* output `iki`

Options: `bir` · `iki` · `bir↵iki`

```c
#include <stdio.h>

int main() {
    FILE *f = fopen("a.txt", "w");
    fprintf(f, "bir\n");
    fclose(f);
    f = fopen("a.txt", "w");
    fprintf(f, "iki\n");
    fclose(f);
    f = fopen("a.txt", "r");
    char s[10];
    fgets(s, 10, f);
    printf("%s", s);
    fclose(f);
    return 0;
}
```

### Kart 5: Hangi mod?

*Quiz:* Bir kayıt dosyasının sonuna, eskileri silmeden yeni bir satır eklemek istiyorsun. Hangi mod?

- ✅ `"a"` — Evet: "append", yani sona ekle.
- ◻️ `"w"` — `"w"` dosyayı açarken içini siler.
- ◻️ `"r"` — `"r"` yalnızca okur; yazamazsın.

### Kart 6: Olmayan dosya

`yok.txt` diye bir dosya yoksa bu program çöker. Hatalı satırı bul.

*Spot the bug:* line 6 — Dosya açılamazsa `f` `NULL` olur ve `fgets` olmayan bir dosyadan okumaya çalışır. Önce `if (f == NULL) { ... }` ile denetle.

- line 4: `fopen` doğru; ama başarısız olabilir. Sonucu ne zaman denetliyorsun?

```c
#include <stdio.h>

int main() {
    FILE *f = fopen("yok.txt", "r");
    char s[20];
    fgets(s, 20, f);
    printf("%s", s);
    fclose(f);
    return 0;
}
```

### Kart 7: Aç ve kapat

Boşlukları doldur. Doğru olunca program "Yazildi" yazar.

*Fill the gap:* answers `w`, `fclose`

Hints: Yazmak için açıyorsun. · İşin bitince dosyayı kapat.

```c
#include <stdio.h>

int main() {
    FILE *f = fopen("sayilar.txt", "___");
    for (int i = 1; i <= 3; i++) {
        fprintf(f, "%d\n", i);
    }
    ___(f);
    printf("Yazildi\n");
    return 0;
}
```

### Kart 8: Kendin dene

*Challenge:* Dosyaya yazılan üç sayıyı okuyup toplamını yazdır. Çıktı 6 olmalı.

Expected output: `6`

```c
#include <stdio.h>

int main() {
    FILE *f = fopen("s.txt", "w");
    fprintf(f, "1 2 3\n");
    fclose(f);
    f = fopen("s.txt", "r");
    int x, toplam = 0;
    fscanf(f, "%d", &x);
    toplam += x;
    fclose(f);
    printf("%d\n", toplam);
    return 0;
}
```

### Kart 9: Özet

- `fopen(ad, mod)` → `FILE *`; başarısızsa `NULL`.
- `"w"` siler ve yazar, `"a"` sona ekler, `"r"` okur.
- `fprintf` yazar; `fscanf` ve `fgets` okur.
- Her `fopen`'ın bir `fclose`'u olsun.

---

## ch6-t7 · C Dosya Örnekleri — *draft, waiting for review; English and German follow*

### Kart 1: Dosyayı sonuna kadar oku

Bir dosyada kaç satır olduğunu çoğu zaman bilmezsin. İki yaygın kalıp:

- `while (fgets(satir, boyut, f) != NULL)`: satır satır, dosya bitince `NULL`.
- `while (fscanf(f, "%d", &x) == 1)`: `fscanf` okuyabildiği öğe sayısını döndürür; dosya bitince 1 olmaz.

### Kart 2: Ortalamayı bul

*Runnable:*

```c
#include <stdio.h>

int main() {
    FILE *f = fopen("puanlar.txt", "w");
    fprintf(f, "70 85 90 60\n");
    fclose(f);

    f = fopen("puanlar.txt", "r");
    int x, toplam = 0, adet = 0;
    while (fscanf(f, "%d", &x) == 1) {
        toplam += x;
        adet++;
    }
    fclose(f);
    printf("%d puan, ortalama %.2f\n", adet, (double)toplam / adet);
    return 0;
}
```

### Kart 3: Satırları say

`fgets` her turda bir satır okuyor; dosya bitince `NULL` döndürüyor.

*Step through (9 steps):*

1. line 4 — main(f=liste.txt (w)) · files: liste.txt=``
2. line 5 — main(f=liste.txt (w)) · files: liste.txt=`elma↵armut↵`
3. line 7 — main(f=liste.txt (r)) · files: liste.txt=`elma↵armut↵` · Okumak için yeniden açıldı.
4. line 10 — main(f=liste.txt (r), satir="elma", n=0) · files: liste.txt=`elma↵armut↵` · `fgets` ilk satırı okudu (sonundaki satır sonuyla birlikte).
5. line 11 — main(f=liste.txt (r), satir="elma", n=1) · files: liste.txt=`elma↵armut↵`
6. line 10 — main(f=liste.txt (r), satir="armut", n=1) · files: liste.txt=`elma↵armut↵`
7. line 11 — main(f=liste.txt (r), satir="armut", n=2) · files: liste.txt=`elma↵armut↵`
8. line 10 — main(f=liste.txt (r), satir="armut", n=2) · files: liste.txt=`elma↵armut↵` · Okunacak satır kalmadı: `fgets` `NULL` döndürdü, döngü bitti.
9. line 14 — main(f=liste.txt (r), satir="armut", n=2) · files: liste.txt=`elma↵armut↵` · prints `2 satir↵`

```c
#include <stdio.h>

int main() {
    FILE *f = fopen("liste.txt", "w");
    fprintf(f, "elma\narmut\n");
    fclose(f);
    f = fopen("liste.txt", "r");
    char satir[20];
    int n = 0;
    while (fgets(satir, 20, f) != NULL) {
        n++;
    }
    fclose(f);
    printf("%d satir\n", n);
    return 0;
}
```

### Kart 4: w sonra a

*Predict:* output `A↵B`

Options: `A↵B` · `B` · `A`

```c
#include <stdio.h>

int main() {
    FILE *f = fopen("g.txt", "w");
    fprintf(f, "A\n");
    fclose(f);
    f = fopen("g.txt", "a");
    fprintf(f, "B\n");
    fclose(f);
    f = fopen("g.txt", "r");
    char s[5];
    while (fgets(s, 5, f) != NULL) {
        printf("%s", s);
    }
    fclose(f);
    return 0;
}
```

### Kart 5: fscanf ne döndürür?

*Quiz:* `fscanf(f, "%d %d", &a, &b)` dosyanın sonunda çağrılırsa ne döndürür?

- ✅ Okuyabildiği öğe sayısından azını (dosya bitince `EOF`) — Evet: başarılı okumada 2 döndürür. Bu yüzden döngüde `== 2` diye denetlersin.
- ◻️ Her zaman 0 — Başarılı okumada okunan öğe sayısını döndürür.
- ◻️ Okuduğu sayıların toplamını — Sayıları değişkenlere yazar; döndürdüğü şey kaç tane okuduğudur.

### Kart 6: Kayıtları sakla

Yapılar ve dosyalar birlikte: kayıtları dosyaya yaz, sonra geri oku.

*Runnable:*

```c
#include <stdio.h>

struct ogrenci {
    char ad[10];
    int puan;
};

int main() {
    struct ogrenci s[2] = {{"Ece", 70}, {"Can", 90}};
    FILE *f = fopen("sinif.txt", "w");
    for (int i = 0; i < 2; i++) {
        fprintf(f, "%s %d\n", s[i].ad, s[i].puan);
    }
    fclose(f);

    f = fopen("sinif.txt", "r");
    struct ogrenci o;
    while (fscanf(f, "%s %d", o.ad, &o.puan) == 2) {
        printf("%s -> %d\n", o.ad, o.puan);
    }
    fclose(f);
    return 0;
}
```

### Kart 7: Kendin dene

*Challenge:* Dosyadaki sayıların en büyüğünü yazdır. Çıktı 9 olmalı.

Expected output: `9`

```c
#include <stdio.h>

int main() {
    FILE *f = fopen("n.txt", "w");
    fprintf(f, "4 9 2\n");
    fclose(f);
    f = fopen("n.txt", "r");
    int x, enBuyuk = 0;
    while (fscanf(f, "%d", &x) == 1) {
        enBuyuk = x;
    }
    fclose(f);
    printf("%d\n", enBuyuk);
    return 0;
}
```

### Kart 8: Özet

- Satır satır: `while (fgets(...) != NULL)`.
- Değer değer: `while (fscanf(...) == okunacak_sayi)`.
- Yapıları `fprintf` ile satır satır yazıp `fscanf` ile geri okuyabilirsin.

*In your own words (Koda gives feedback):* Bir programın verilerini dosyaya yazması neden önemli? Kendi hayatından bir örnek ver.

---

**Total:** 36 lessons, 297 cards.
