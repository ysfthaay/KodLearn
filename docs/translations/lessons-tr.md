# Lessons — Türkçe (review)

**Status:** draft by Claude, waiting for Yusuf's review · **Plan:** `docs/lessons-plan.md` (decision 4)

Source: `content/lessons/tr/*.json`, generated into this file by `node content/generate.mjs`. Write notes straight into this file or tell Claude; Claude carries them into the JSON.

---

## ch1-t1 · C Dilini Tanıyalım

### Kart 1: C nedir?

C bir programlama dilidir. 1972'de Bell Labs'te **Dennis Ritchie** tarafından geliştirildi.

C hızlıdır ve bilgisayarın donanımına yakındır. Bu yüzden işletim sistemleri (örneğin Linux), oyun motorları ve çamaşır makinesi gibi cihazlardaki küçük bilgisayarlar çoğunlukla C ile yazılır.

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

Bilgisayar C kodunu doğrudan anlamaz. **Derleyici** denen bir program (örneğin `gcc`) kodunu bilgisayarın anladığı makine koduna çevirir; sonra bu kod çalışır.

KodLearn bunu senin için yapar: editörde **Çalıştır**'a bastığında kodun derlenir ve çalıştırılır. Bir yazım hatası varsa derleyici hangi satırda olduğunu söyler.

### Kart 10: Özet

- C, hızlı ve donanıma yakın bir programlama dilidir.
- Her C programı `main` fonksiyonundan başlar.
- `printf` ekrana yazar, `\n` yeni satıra geçer.
- Derleyici kodu çalıştırılabilir hâle getirir.

Sıradaki adım: ilk problemi çözerek kendi `printf` satırını yaz.

---

**Total:** 1 lessons, 10 cards.
