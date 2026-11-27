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

### Kart 5: Kendin dene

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

### Kart 6: Kod nasıl çalışır?

Bilgisayar C kodunu doğrudan anlamaz. **Derleyici** denen bir program (örneğin `gcc`) kodunu bilgisayarın anladığı makine koduna çevirir; sonra bu kod çalışır.

KodLearn bunu senin için yapar: editörde **Çalıştır**'a bastığında kodun derlenir ve çalıştırılır. Bir yazım hatası varsa derleyici hangi satırda olduğunu söyler.

### Kart 7: Özet

- C, hızlı ve donanıma yakın bir programlama dilidir.
- Her C programı `main` fonksiyonundan başlar.
- `printf` ekrana yazar, `\n` yeni satıra geçer.
- Derleyici kodu çalıştırılabilir hâle getirir.

Sıradaki adım: ilk problemi çözerek kendi `printf` satırını yaz.

---

**Total:** 1 lessons, 7 cards.
