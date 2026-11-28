# KVKK review: card insights (and what it shows about the whole app)

**Date:** 2026-11-28 · **Scope:** Phase 3 of `docs/next-steps-plan.md` (anonymous card counts), with a short list of app-wide points it turned up.

**This is not legal advice.** It's a technical check of what the code does against the main KVKK (Law 6698) duties, written so a lawyer can confirm it quickly. Points marked *to confirm* couldn't be checked against primary sources.

---

## What card insights actually does

| Step | What | Personal data? |
|---|---|---|
| In the app | Counts events per card only after the learner's yes (`shareInsights = yes`) | — |
| Sent | `{topicId, card, event, n}` in a batch to `POST /lesson/events` with the learner's Firebase ID token (holds uid and e-mail) and, unavoidably, their IP address | **Yes, in transit:** token and IP identify the learner. The Board treats an IP address as personal data (decision 2023/1645). |
| On the server | Verifies the token; keeps the uid in memory for up to 10 minutes for the rate limit; logs nothing on success | Yes, briefly, in memory |
| Stored | `insights/{day}/cards/{topic_card}`: event counts and opens per language. No uid, e-mail, IP or time of day. In Firestore, `europe-west1` (Belgium) | **Probably not, but see risk 1** |
| Report | `backend/scripts/insights.js` sums and ranks cards | Only the stored counts |

## Findings

### 1. Are the stored counts really anonymous? Mostly, but not while there are few learners
- Data that can't be linked back to a person stops being personal data. That's the anonymisation idea in KVKK Article 7 and the Board's guidance on deletion and anonymisation, which covers k-anonymity. *To confirm against the official text.*
- **The risk is small numbers.** With few learners, a daily count like "1 German learner opened ch5-t3 #4 on 28 Nov" can be matched by you, the data controller, against data you also hold: each user doc has `dailyActivity` per day, `completedLessons` and the language preference. That would make the counts *identifiable*, which means personal data.
- **Fix (code, small):**
  - store per ISO week instead of per day;
  - drop the per-language breakdown, or keep it only in weekly totals;
  - have the report hide cards opened fewer than ~10 times in the period.

  This is the "fewer, coarser groups" approach from the anonymisation guidance.

### 2. Consent (açık rıza): mostly in place
- **Specific and freely given:** it is asked once, says what it's for, and no is a fine answer with nothing lost ✓.
- **Can be withdrawn:** Settings → Share / Don't share / Ask me later ✓. Counts already sent can't be deleted per person, but if they're truly anonymous (finding 1), they don't need to be. The notice should say so.
- **Not quite informed enough:** consent must rest on information, and the question doesn't name the data controller or the learner's rights. See finding 3.
- *To confirm:* Board practice wants the consent text and the information notice to be **separate texts**, not one dialog.

### 3. Information notice (aydınlatma, Article 10): missing, for the whole app
- At the time data is collected, the learner must be told:
  - who the data controller is;
  - the purpose;
  - who data is passed to;
  - how it's collected and on what legal basis;
  - their rights under Article 11.
- **The app has no information notice anywhere:** not at sign-up, not in Settings, not in the insights question.
- **Fix:**
  - an "Aydınlatma Metni" page (three languages);
  - a link to it from sign-up, Settings and the insights question;
  - you need to supply the controller's name, contact address and the legal bases. I can build the page with placeholders.

### 4. Transfers abroad (Article 9, as changed by Law 7499 in 2024)
- **Insights:** the stored counts go to Firestore in Belgium. If they're anonymous (finding 1), this isn't a transfer of personal data. The token and IP only reach your backend, which isn't deployed yet; **where it's hosted** decides whether that's a transfer.
- **The rest of the app already transfers personal data abroad:**
  - Firebase Auth and Firestore: names, e-mails, progress, the mistakes notebook, run history (Belgium; Auth is a Google global service).
  - Gemini: Koda sends learners' code and questions to Google.
- **Under the 2024 rules:**
  - Explicit consent is no longer the general basis for regular, ongoing transfers.
  - The usual route is a **standard contract** with each foreign provider, **notified to the Board within 5 business days** of signing. *To confirm:* whether Google offers a KVKK standard contract or another route.

### 5. Children
- Classroom mode (Phase 7) and high-school learners mean under-18 users.
- KVKK sets no consent age. Capacity follows the Civil Code, so a legal guardian's consent is the cautious choice for minors. *To confirm with a lawyer.*
- The plan already says universities first.

### 6. Keeping data only as long as needed
- The insights docs are never deleted.
- **Fix:** delete periods older than, say, 12 months (a small script or a scheduled function), and state the period in the information notice.

### 7. VERBİS registration
- *To confirm:* whether KodLearn is exempt. The exemptions depend on employee count, annual balance sheet and the kind of data processed.

## App-wide points this turned up (outside Phase 3)
- **Leaderboard:** shows learners' real names to other learners by default; "hide me" is off by default. Showing one person's data to others needs a legal basis and a mention in the notice. Consider nicknames or first names, or hiding by default (decision 6 in the plan).
- **No notice at sign-up:** see finding 3.
- **Koda / Gemini:** learners' code and questions go to Google; see finding 4.
- **Account deletion:** already exists ✓ (`users/{uid}` and its subcollections can be deleted by the owner).

## Code changes (done 2026-11-28)
1. **Coarser insights** (finding 1):
   - counts are stored per ISO week (`insights/{YYYY-Www}/cards/…`), with no day and no language;
   - the report leaves out cards opened fewer than 10 times in the period.
2. **Retention** (finding 6): run this monthly (cron or a scheduled job). On its own it lists the weeks older than 12 months; with `--delete` it deletes them.

   ```bash
   cd backend && node scripts/insights-cleanup.js --delete
   ```
3. **Information notice** (finding 3):
   - `/privacy` ("Aydınlatma metni", in TR/EN/DE) can be opened without signing in. It's linked from the sign-up form, the Settings banner and the insights question.
   - The question stays a short, separate consent text.
   - The text is in `frontend/lib/data/privacy_notice.dart`, with the controller's details filled in (2026-11-28). Have it checked before real learners; the address is only a city, and a full postal address may be needed for written applications under Article 13 *(to confirm)*.
4. **Account deletion now erases everything:** deleting a Firestore doc leaves its subcollections, so the run history (with code) and editor drafts stayed behind after "delete my account". The profile page now deletes `sessions` and `editorSessions` first.

## For you or a lawyer
- Controller details for the notice: name or company, address, contact.
- Standard contracts with Google (Firebase, Gemini) and notifying the Board; where the backend will be hosted.
- Consent for under-18 learners.
- VERBİS.
- **Classroom mode (Phase 7, built 2026-11-28, on for everyone by decision):**
  - The notice has a draft "Classes" section (tr/en/de). It lists what a teacher sees (name, which assignments were finished, how far each lesson got, whether a problem was opened) and what they don't, gives Art. 5/2-c as the basis (joining is the learner's choice), and explains leaving.
  - To check:
    - Is 5/2-c right when a school asks pupils to join, or is consent or the school's own basis needed?
    - Who is the controller for class data: KodLearn, or the school, with KodLearn as processor? A processor agreement with schools may be needed.
    - Minors in high-school classes: guardian consent.
  - Only accounts marked by `backend/scripts/teacher.js` can create classes, so who becomes a teacher stays under your control.

## Sources
- [KVKK, Madde ve gerekçesi ile Kanun ve terimler sözlüğü](https://www.kvkk.gov.tr/Icerik/5388/Madde-ve-Gerekcesi-ile-Kisisel-Verilerin-Korunmasi-Kanunu-Bilgi-Notu-ve-Kisisel-Verilerin-Korunmasina-Iliskin-Terimler-Sozlugu)
- [KVKK, 100 Soruda Kişisel Verilerin Korunması Kanunu](https://www.kvkk.gov.tr/Icerik/4239/100-Soruda-Kisisel-Verilerin-Korunmasi-Kanunu)
- [Kurul kararı 2023/1645 (IP and e-mail as personal data)](https://kvkk.gov.tr/Icerik/7765/2023-1645)
- [Law 7499 and the new Article 9 (Güzeloğlu)](https://www.guzeloglu.legal/tr/haber-makale/kisisel-verilerin-yurt-disina-aktarilmasi-7499-sayili-kanun-ile-degisen-kvkk-madde-9-ve-yeni-aktarim-rejimi-4485.html)
- [Yurt dışına aktarım rehberi (MC Legal)](https://www.mclegal.com.tr/wp-content/uploads/2025/01/KISISEL-VERILERIN-YURT-DISINA-AKTARILMASI-REHBERI.pdf)
- [Standart sözleşme ve 5 iş günü bildirimi (Lexidata)](https://www.lexidata.io/blog/yurt-disina-veri-aktarimi-standart-sozlesme-kvkk)
- [KVKK'nın "Doğru Bilinen Yanlışlar" rehberi, özet (anonymous data)](https://www.alomaliye.com/2025/03/26/kvkknin-dogru-bilinen-yanlislar-rehberi-ozeti/)
