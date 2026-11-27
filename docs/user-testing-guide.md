# KodLearn Kullanıcı Testi Rehberi (Phase 8)

**Kimin için:** testi yürüten kişi (Yusuf) · **Katılımcı:** 3–5 öğrenci · **Süre:** oturum başına 40–45 dakika
**Plan:** `docs/accessibility-plan.md`, Phase 8 (karar 4)

## Amaç

KodLearn'ün erişilebilirlik özelliklerinin gerçek öğrenciler için işe yarayıp yaramadığını görmek: neyin sakin ve anlaşılır geldiğini, neyin yorduğunu ya da kafa karıştırdığını. Sonuçlara göre varsayılan ayarları değiştireceğiz.

Test edilen **uygulama**, öğrenci değil. Yanlış cevap ya da "başarısız" bir katılımcı yoktur.

---

## 1. Etik ve gizlilik — oturumdan önce

- **Tanı sorma.** Hiçbir katılımcıya otizm, DEHB ya da başka bir tanısı olup olmadığını sorma; kendisi anlatırsa not alma, sadece dinle. Bu test bir tanı testi değil.
- **Gönüllülük.** Katılımcı istediği an, neden söylemeden bırakabilir. Bunu başta açıkça söyle.
- **Kayıt.** Ekran ya da ses kaydı yalnızca açık izinle. İzin yoksa sadece elle not al.
- **Anonim notlar.** Notlarda isim yerine "Katılımcı A, B, C…" kullan. Gerçek isimleri notlarla aynı yerde tutma.
- **18 yaş altı** katılımcılar için ebeveyn/veli izni al.
- **Test hesabı kullan.** Her katılımcıya yeni bir test hesabı aç (gerçek e-postası gerekmez); oturumdan sonra sil. Böylece onboarding turu ve "Nasıl çalışmayı seversin?" sorusu baştan görünür.

## 2. Hazırlık — oturumdan önce (10 dk)

- [ ] Backend güncel kodla çalışıyor (`cd backend && npm start`); `curl -s -o /dev/null -w "%{http_code}" localhost:3000/api/code/problem/5` → **401**.
- [ ] Frontend açık (Chrome, tam ekran; tarayıcı yakınlaştırması %100).
- [ ] Katılımcı için yeni test hesabı; e-posta doğrulaması yapılmış.
- [ ] Bildirimler kapalı (Rahatsız Etmeyin), sessiz ve sakin bir oda.
- [ ] Sesli okuma için: Mac'te oturumun dilinde ses var mı? (`say -v '?' | grep -E 'tr_TR|en_US|de_DE'` → Yelda, Samantha, Anna)
- [ ] Oturumun dili (Türkçe / English / Deutsch): katılımcının en rahat okuduğu dil. Giriş ekranının sağ üstündeki menüden **giriş yapmadan önce** seç.
- [ ] Not şablonu (bölüm 6) her katılımcı için ayrı kopya.

## 3. Açılış — katılımcıya okunacak (2 dk)

> "Merhaba, katıldığın için teşekkürler. Bugün C öğrenmek için yaptığımız KodLearn uygulamasını deneyeceğiz. Test edilen sen değilsin, uygulama; yanlış yapacağın bir şey yok. Takıldığın ya da hoşuna gitmeyen her yer bizim için çok değerli. Lütfen aklından geçenleri sesli söylemeye çalış. İstediğin an ara verebilir ya da bırakabilirsin. Notlarımda adın geçmeyecek."

## 4. Görevler (25–30 dk)

Görevi oku, sonra **sessiz kal ve izle**. Hemen yardım etme; katılımcı 2 dakikadan uzun takılırsa ya da açıkça yardım isterse, önce "Ne bekliyordun?" diye sor, sonra küçük bir ipucu ver.

| # | Görev (katılımcıya okunur) | Neye bakıyoruz |
|:-:|---|---|
| 1 | "Hesabına giriş yap ve sana gösterilen tanıtımı tamamla." | Tur anlaşılıyor mu? Son adımdaki "Nasıl çalışmayı seversin?" sorusu nasıl karşılanıyor — rahatsız edici mi, yararlı mı? Bir mod seçiyor mu? |
| 2 | "Erişilebilirlik sayfasını bul ve sana en rahat gelecek şekilde ayarla." | Sayfayı buluyor mu (ana ekran simgesi, profil, Ctrl/⌘+K)? Hangi ayarları açıyor, neden? Açıklamalar anlaşılıyor mu? |
| 3 | "Ana ekrandan sıradaki problemi aç ve çözmeye çalış." | Görev kartı ve adımlar yardımcı oluyor mu? Kod alanı yeterince büyük mü? Odak sayacı / hareket molası fark ediliyor mu? |
| 4 | "Kodunu çalıştır. Yanlışsa, nerede yanlış olduğunu bulmaya çalış." | Durum satırı ("Neredeyse! 1. satırda fark var…") ve Karşılaştırma sekmesi anlaşılıyor mu? Hata rengi/ifadesi stres yaratıyor mu? |
| 5 | "Koda'dan yardım iste: önce bir ipucu, sonra bir soru sor." | İpuçları 1→2→3 doğru tempoda mı? Koda'nın üslubu (Sıcak / Sade) ve uzunluğu nasıl geliyor? |
| 6 | (İsteğe bağlı) "Sesli okumayı açıp görevi dinle." | Türkçe ses anlaşılır mı? Düğme bulunuyor mu? |
| 7 | "Ana ekrandaki C Programlama menüsünden 'Değişkenler ve Sabitler' konusunu aç ve dersi bitir." | Kartlar arasında geçiş (düğme, ← →, kaydırma) anlaşılıyor mu? Kod çalıştırma, tahmin, boşluk doldurma ve hata bulma kartlarında takılıyor mu? Geri bildirimler cesaret kırıcı mı? "+2 puan" fark ediliyor mu? Ders uzun mu geldi? |

### Klavye ve ekran okuyucu turu (Phase 7'den kalan, 10 dk)

Bu bölümü klavye ya da ekran okuyucu kullanan bir katılımcıyla, yoksa kendin yap:

1. **Yalnızca klavye:** fareye dokunmadan giriş yap → ana ekran → bir problemi aç → kod yaz → **Esc** ile editörden çık → **Ctrl/⌘ + Enter** ile çalıştır → Koda'ya soru sor. Her adımda odak halkası (mavi çerçeve) görünüyor mu? Takılınan bir yer var mı?
2. **VoiceOver (Mac):** **⌘ + F5** ile aç. Aynı akışı dene. Düğmeler ad ve "düğme" olarak okunuyor mu? Kilitli problemler "devre dışı" mı okunuyor? Durum satırı değişince okunuyor mu? Kod editörü "Kod editörü — Girinti için Tab, editörden çıkmak için Esc" diye okunuyor mu?

### İngilizce ya da Almanca oturumlar (Çoklu dil, Phase 4)

Katılımcı İngilizce ya da Almanca kullanıyorsa görevler aynı; görev metnini o dilde oku (aşağıdaki kısa çeviriler). Ek olarak şunlara bak:

| Neye bakıyoruz | Nasıl |
|---|---|
| Hiç Türkçe kalmış mı? | Gördüğü her Türkçe kelimeyi not al (sayfa + yer). |
| Terimler anlaşılıyor mu? | "Problem / Aufgabe", "Step / Schritt", "Hint / Tipp", Koda'nın adı. Takıldığı kelimeyi yaz. |
| Beklenen çıktı doğal mı? | Ör. `Even`, `Gerade`, `Uebung` (Almanca çıktılar ASCII). Garip gelen var mı? |
| Koda o dilde mi konuşuyor? | Bir soru sor; cevap tamamen o dilde mi? İpucu (1→2→3) da öyle mi? |
| Uzun Almanca kelimeler | Kesilen, taşan ya da üst üste binen yazı var mı? (Özellikle büyük yazı boyutunda.) |

Görevlerin kısa çevirileri:

| # | English | Deutsch |
|:-:|---|---|
| 1 | "Sign in and finish the tour you're shown." | „Melde dich an und schließ die Einführung ab.“ |
| 2 | "Find the Accessibility page and set it up the way that's most comfortable for you." | „Finde die Seite Barrierefreiheit und stell sie so ein, wie es für dich am angenehmsten ist.“ |
| 3 | "Open your next problem from the home screen and try to solve it." | „Öffne deine nächste Aufgabe von der Startseite und versuch, sie zu lösen.“ |
| 4 | "Run your code. If it's wrong, try to find where." | „Führ deinen Code aus. Wenn er falsch ist, versuch herauszufinden, wo.“ |
| 5 | "Ask Koda for help: first a hint, then a question." | „Bitte Koda um Hilfe: erst um einen Tipp, dann stell eine Frage.“ |
| 6 | (Optional) "Turn on Read aloud and listen to the task." | (Optional) „Schalte Vorlesen ein und hör dir die Aufgabe an.“ |
| 7 | "Open 'Getting to Know C' from the C Programming menu and finish the lesson." *(Only this lesson is translated so far.)* | „Öffne ‚C kennenlernen‘ im Menü C-Programmierung und schließ die Lektion ab.“ *(Bisher ist nur diese Lektion übersetzt.)* |

## 5. Kapanış soruları (8–10 dk)

Açık uçlu sor; "evet/hayır" sorularından kaçın.

1. "En çok neyi sevdin? En çok ne yordu ya da sinirini bozdu?"
2. "Ekranda dikkatini dağıtan bir şey oldu mu? (hareket, renkler, sesler, açılan kutular)"
3. "Bir hata yaptığında uygulama sana nasıl hissettirdi?"
4. "Koda'nın konuşma şekli sana uygun muydu? Neyi değiştirirdin?"
5. "Seri, puan ya da sıralama gibi şeyler seni motive mi ediyor, baskı mı yapıyor?"
6. "Sıfırdan bir arkadaşına önerseydin, ilk hangi ayarı açmasını söylerdin?"
7. "Eklememizi istediğin bir şey var mı?"

Sonra teşekkür et ve test hesabını sil (ya da sileceğini söyle).

## 6. Not şablonu (her katılımcı için bir kopya)

```
Katılımcı: __   Tarih: ____   Cihaz/tarayıcı: ________   Dil: TR / EN / DE   Kayıt izni: E / H

Tanıtımda seçtiği modlar:          [ ] Sakin  [ ] Odak  [ ] Adım Adım  [ ] Hiçbiri
Erişilebilirlik'te açtığı ayarlar: ______________________________________

Görev | Tamamladı mı (E/K/Yardımla) | Süre | Takıldığı yer / söyledikleri
  1   |                            |      |
  2   |                            |      |
  3   |                            |      |
  4   |                            |      |
  5   |                            |      |
  6   |                            |      |
  7   |                            |      |

Kalan Türkçe ya da garip çeviri (sayfa, yer, metin):
Stres / rahatsızlık işaretleri (ne zaman, neyle):
Olumlu tepkiler (ne zaman, neyle):
Kapanış cevapları (1–7):
En önemli 3 bulgu:
```

## 7. Oturumlardan sonra

- Tüm notları yan yana koy; **en az iki katılımcıda** görülen sorunları işaretle.
- Her bulguyu üç gruba ayır: **hemen düzelt** (hata, kafa karışıklığı), **varsayılanı değiştir** (ör. bir ayar herkes için açık olmalı), **sonra düşün**.
- Bulguları Claude'a getir: varsayılanları ve gerekli düzeltmeleri birlikte planlarız. `docs/accessibility-plan.md` içindeki kararları buna göre güncelleriz.
