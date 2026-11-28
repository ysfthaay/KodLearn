# KodLearn Multi-language Plan

**Goal:** KodLearn in **Turkish, English and German**: the interface, the course content, the server messages and Koda. A learner who picks English or German sees no Turkish.

**Status:** Phases 0–1 done; Phases 2–3 built, content review and live check pending (2026-11-27) · **Branch:** `feature/i18n`, based on `feature/dark-mode`

---

## Decisions (agreed 2026-11-27)

1. **Languages:** Turkish (default and fallback), English, German. The system makes another language a matter of adding files.
2. **Scope:** everything: the interface, problems, course chapters, problem steps, server messages and Koda's replies.
3. **Translations:** Claude drafts them, Yusuf reviews them. The content goes into review documents first, the same way the steps did in Phase 5.
4. **Choosing a language:** it starts in the browser's language, or in Turkish if that language isn't supported. A **Dil** setting sits on the Erişilebilirlik page, and a small language menu sits on the login page.
5. **Program output follows the language.** 14 problems expect words in their output, such as `Cift`, `Gecti` and `Cevre: 22`. Each language gets its own expected output, so it reads `Even` / `Gerade` and `Passed` / `Bestanden`, and the grader is told the learner's language. Output words stay ASCII, as the Turkish ones are today (`Cift`, not `Çift`), so terminal encoding never matters.
6. **Progress carries over.** Problem IDs don't change, so switching language keeps solved problems, drafts, streaks and the leaderboard.

---

## Size

| Where | Turkish texts | Notes |
|---|---:|---|
| Pages (`lib/pages`) | ~220 | login, dashboard, editor, profile, settings, context |
| Widgets (`lib/widgets`) | ~90 | focus, clarity, onboarding, command palette, toasts |
| Content (`lib/data`) | ~215 | 30 problems, course chapters, 110 steps |
| Backend | — | error messages, grader negation words, Koda's prompts |

---

## Phases

### Phase 0: Foundation ✅
- Add `flutter_localizations` and `gen-l10n`, with ARB files `app_tr.arb`, `app_en.arb` and `app_de.arb`, and typed access through `context.l10n`.
- Add a `language` preference: `'system' | 'tr' | 'en' | 'de'`, default `'system'`. It is stored with the other preferences and cached, so the login page uses it too.
- Add `MaterialApp.locale` and `supportedLocales`. The system language resolves to tr, en or de, and falls back to tr.
- Add the Dil setting on the Erişilebilirlik page and the language menu on the login page.
- Tests: the preference, locale resolution, and switching at runtime.

### Phase 1: Interface ✅
- Move about 300 interface texts into the ARB files, including plurals and placeholders (for example "{count} gün seri").
- Draft English and German translations.
- Run the existing layout tests in all three languages. German words are long, so this is where overflows will show up.
- Format dates and numbers with `intl` for each locale (heatmap month names, "78.50").
- *Done:* about 330 texts are in `frontend/lib/l10n/app_*.arb`, with plurals in English and German. Dates (heatmap, last session, resume card) use `intl`. Weekday letters and Koda's quick tips are translated too. Long German labels made two layouts adapt: banner buttons become icon buttons when their label doesn't fit, and a setting's choices move below its text. `test/i18n_layout_test.dart` checks the accessibility and profile pages in English and German at six sizes, and fails if a Turkish-only letter appears.
- *Left for Phase 2 (content):* the chapter names on the profile page, the starter code (`printf("Merhaba Dunya!")`), and problem titles and topics.
- *Left for Phase 3 (server):* the read-aloud voice and its "(kod örneği)" label, and messages and hints that come from the server.

### Phase 2: Content (built, review pending)
- Problems, course chapters and steps move to one file per language (`lib/data/l10n/…`). They share IDs, and the Turkish file stays the source.
- Review documents for Yusuf: `docs/translations/content-en.md` and `content-de.md`. Each one puts the Turkish and the translation side by side for every problem, chapter and step.
- A test checks that every language has every problem, step and chapter.
- *Built:* the translations live in `content/en.json` and `content/de.json`, one file per language that the app and (in Phase 3) the server share. `node content/generate.mjs` checks them and writes `frontend/lib/data/l10n/content_*.dart` and the review docs `docs/translations/content-*.md`. In the app, `kProblems`, `kCourseContent` and `problemSteps()` follow the shown language. The starter code's greeting follows it too.
- *Drafting choices to confirm in review:* German output words are ASCII (`Uebung`, `Saetze`); suggested names are translated (`factorial`/`fakultaet`, `Student`/`Schueler`, `result.txt`/`ergebnis.txt`); `veri.txt` stays because the runner creates it.
- *For Phase 3:* two expected outputs contain their own negation ("Prime" / "Not Prime", "Primzahl" / "Keine Primzahl"), so the grader's negation guard needs `not` and `keine`/`nicht` as well as `degil`.

### Phase 3: Server and Koda (built)
- The app sends the learner's language with every request (`Accept-Language`).
- Server error messages are translated.
- Each language gets its own expected output (decision 5). The grader's "not" words get English and German versions, for example "not passed" and "nicht bestanden".
- Koda's prompts are written per language: Koda answers in the learner's language and keeps the tone, length and hint settings.
- Read-aloud picks the matching voice: tr-TR, en-US or de-DE.
- Tests: the backend grader and Koda prompts for each language.
- *Built:* `backend/src/i18n/index.js` picks the language (`Accept-Language`, or `lang` on WebSocket runs, Turkish as the fallback) and holds about 20 server messages in three languages. `getProblem(id, lang)` reads `backend/src/data/l10n/<lang>.json`, which the generator writes, so task text, expected output and Koda's concepts follow the learner's language, while ids, chapters and unlocks don't change. The grader folds case per language and knows the negators of all three languages (`not`, `keine`, `degil` …). Koda's instructions stay in Turkish with one language rule, written in both Turkish and the target language, and hints use a per-language schema. Read-aloud picks a tr-TR, en-US or de-DE voice, and falls back to any voice of that language.
- *Deploy:* backend and frontend together again: the new app sends `Accept-Language`; an old server simply answers in Turkish.

### Phase 4: Review and polish (in progress)
- Yusuf reviews the drafts, and Claude applies the fixes.
- Check every page in each language in the browser, in light and dark mode, including large text.
- Add English and German notes to the user-testing guide.
- *Done so far:* terms are consistent ("leaderboard"/"Bestenliste" everywhere). The testing guide has an English/German section, with the tasks translated and a "leftover Turkish" line in the note template. The browser check (signed in; German dark, German light with very large text, English profile) found a hard-coded "tamam" in the profile's progress ring and month names cut to two letters in the heatmap; both are fixed, and the leak test now also catches common Turkish words without Turkish-only letters. The "Bald verfügbar"/"Yakında" card is hidden once every setting is ready.
- *Starter templates:* a problem the learner hasn't touched opens with a skeleton in the learner's language: `#include <stdio.h>`, `main`, and the problem's steps as numbered comments, with function and struct steps above `main`. These are comments only, never the solution. Built from the reviewed steps (`starterCodeFor` in `content_translation.dart`), so they need no separate translation. An untouched template, including an old saved hello world, switches language with the app; code the learner has typed is never changed.
- *Waiting for:* Yusuf's review of `docs/translations/content-*.md` and the interface wording.

---

## Not in scope
- Right-to-left languages (Arabic, Hebrew). The structure allows them later, but the layout would need mirroring.
- Translating C itself: keywords and `printf` stay as they are. Only the comments in starter code get translated.
