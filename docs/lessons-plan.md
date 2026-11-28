# KodLearn Interactive Lessons Plan

**Goal:** turn the 36 topic pages, which are placeholders today ("Konu Açıklaması yakında"), into short, interactive lessons. Learners read a little, touch real code, predict what it does, see it run step by step, and practise straight away. The lessons should stay calm and fully accessible, in Turkish, English and German.

**Status:** Phases 0–2 done; Phase 3 done (Turkish reviewed, English and German written); Phases 4–10 done; Phase 11 done (all 36 lessons in Turkish, English and German); Phase 12 checks done, learner sessions pending (2026-11-28) · **Branch:** `feature/lessons`, based on `feature/i18n`

---

## Principles

1. **Small steps.** A lesson is a sequence of cards, with one idea per card. There is no long scrolling page.
2. **Learn by doing.** Every concept is followed by something to try: run, change, predict, fix or order.
3. **Never block, never punish.** Checks give gentle, specific feedback (amber, never red). The learner can always continue, retry or skip.
4. **The learner sets the pace.** Nothing moves on its own: visualizers step only on Next, nothing is timed, and with reduced motion every animation becomes a static diagram.
5. **Everything has a keyboard path** and a screen-reader label, including drag and drop.
6. **Lessons are data.** They live in `content/` like the problems, so translation, review docs and checks work the same way for all three languages.
7. **Same settings as the rest of the app.** Lessons follow Sakin Mod, Odak Modu, Adım Adım, text size, reading font, read-aloud, dark mode and language.

---

## Lesson model

A lesson belongs to one topic id (`ch1-t3` …) and is a list of **cards**. A card is a list of **blocks**:

| Block | What it does | Phase |
|---|---|---|
| `text` | A short paragraph (Markdown subset: bold, `code`, lists) | 0 |
| `simpler` | An optional plainer version of the card's text ("Simpler explanation" toggle) | 5 |
| `code` | A read-only highlighted example | 0 |
| `runnable` | An editable example with its own Run button and terminal | 1 |
| `challenge` | "Change one thing": a goal plus an output check | 1 |
| `predict` | "What will this print?" as multiple choice or typed, revealed by a real run | 2 |
| `quiz` | Multiple choice, with feedback for each option | 2 |
| `fillGap` | Code with one or two blanks | 2 |
| `spotBug` | Tap the wrong line, with a hint for each wrong tap | 2 |
| `parsons` | Put shuffled lines in order (drag or keyboard) | 9 |
| `trace` | Step-through visualizer: current line, variables, output | 6 |
| `memory` | Boxes, addresses and arrows for arrays, pointers and structs, driven by a trace | 7 |
| `playground` | A topic widget: `printf` bench, loop sliders, if/else flow, struct layout, file pane | 8 |
| `practice` | A link to the matching problem, which opens with its starter template | 5 |

Source files: `content/lessons/tr/<chapter>.json` (Turkish is the source) and `content/lessons/{en,de}/<chapter>.json`. The generator (`content/generate.mjs`) checks them: every topic has a lesson, every block is valid, and every language has the same cards and blocks. It writes the app's data and side-by-side review docs to `docs/translations/lessons-*.md`.

---

## Phases

### Phase 0: Lesson player and format ✅
- A lesson data model in Dart, and an extended generator, with validation and review docs.
- A new topic page: a card player with progress dots, Back/Next (buttons, ←/→ keys and swipe), and a "lesson finished" card that leads to practice.
- `text` and `code` blocks, read-aloud for each card, and the reading settings (font, line spacing, text size).
- Progress per topic saved on `users/{uid}.lessonProgress` (the last card seen). Firestore rules allow only that field, with a size limit.
- Points (decision 1): `POST /lesson/complete` marks the topic finished and awards 2 points once, in a transaction; the "lesson finished" card shows "+2 points" (Sakin Mod: quiet ✓). Backend tests for awarding once only.
- A "lesson finished" mark on the dashboard's topic list and the command palette.
- One sample lesson, `ch1-t1` in Turkish, to prove the format.
- Tests: the format, generator checks, player navigation by keyboard, layout at the usual sizes and in all three languages.
- *Built:*
  - `content/lessons/<lang>/<chapter>.json` is checked by `content/lessons.mjs`, which writes `lib/data/l10n/lessons_*.dart`, `backend/src/data/l10n/lessons.json` and `docs/translations/lessons-*.md`.
  - `LessonPlayer` (`lib/widgets/lesson_player.dart`) shows the cards on the topic page.
  - Progress is saved through `lib/services/lesson_progress.dart`; `POST /api/code/lesson/complete` awards the points.
  - The dashboard shows a check for finished lessons.
  - The C highlighter moved to `lib/widgets/c_syntax.dart`, shared by the editor and lessons.
  - The topic page's top row and hero badge now wrap on phones.
  - Firestore rules: 47 emulator checks, 7 of them new for lessons.
  - The sample lesson `ch1-t1` (6 cards) is written in all three languages.
- *Not yet:* a "finished" mark in the command palette, which doesn't load user data yet. It comes with Phase 5's links.

### Phase 1: Runnable examples ✅
- A `runnable` block: an editable copy of the example, Run (also Ctrl/⌘+Enter), a small terminal, and stdin when the program asks for input. It uses the existing WebSocket runner, so nothing is graded or recorded.
- A `challenge` block ("Make it print 5 to 1"): the output is checked in the app with the same comparison as the editor (`output_diff.dart`), with a gentle line-by-line hint.
- Reset to the original example; edits are kept per card while the lesson is open.
- Tests: the block states (idle, running, output, error), challenge checks in every language.
- *Built:*
  - `runnable` and `challenge` blocks (`lib/widgets/lesson_runnable.dart`), on a new runner client `lib/services/code_runner.dart` that tests swap for a fake.
  - Expected outputs of challenges must be ASCII.
  - A backend test (`test/lesson-code.test.js`) compiles and runs every code block in every language, and fails if a challenge's starting code already prints its expected output.
  - The sample lesson's first program is now runnable, and it has a new challenge card: "print Merhaba KodLearn!" (7 cards).

### Phase 2: Checks ✅
- `predict`: the learner picks or types a guess, then the real run reveals the output beside the guess. It is a reflection, not a test: any answer can continue.
- `quiz`: multiple choice with a short explanation for every option, correct or not.
- `fillGap`: blanks inside code, checked with the grader's leniency (whitespace, case).
- `spotBug`: tap a line or move with the arrow keys and press Enter. Each wrong line has its own hint.
- With "Hints one at a time" on, hints come one by one, as in the editor.
- No points and no streak; answers are private (decision 3).
- Tests: every check type, keyboard-only use, screen-reader labels.
- *Built:*
  - `predict`, `quiz`, `fillGap` and `spotBug` blocks in `lib/widgets/lesson_checks.dart`.
  - Feedback is amber or green, never red, and a "Show the answer" button appears after wrong tries.
  - Fill-the-gap answers are compared ignoring spaces but not case, because C is case-sensitive.
  - Predict and the generator compare line by line, so a line break counts.
  - The generator checks each block (one matching predict option, a correct quiz option, one answer list per blank, a valid bug line) and that every language has the same shape.
  - The backend test checks that predict's stored output is the real one and that fill-the-gap compiles with its answers filled in.
  - The sample lesson now has 10 cards: a quiz on `\n`, a predict, fill the gaps and spot the bug.

### Phase 3: Pilot content: Chapter 1 ✅
- Claude drafts the 7 Chapter 1 lessons in Turkish, using every block type built so far: about 6–10 cards each, short sentences, one idea per card.
- Yusuf reviews them in `docs/translations/lessons-tr.md` (decision 4).
- English and German drafts follow, with the same review flow.
- First user check: two or three learners try Chapter 1 (testing guide updated).
- *Done so far:*
  - Six new Turkish lessons, `ch1-t2` … `ch1-t7`, with 50 cards. Each uses runnable code and at least two kinds of checks, and five of them include a "Kendin dene" challenge.
  - They're marked `pendingTranslation`: the generator allows a Turkish draft without English and German versions, and those languages don't show it until it's translated.
  - The backend test runs every example (79 tests).
  - App tests step through every card on desktop and on a phone with large text.
  - The testing guide has a lesson task (task 7).
- Yusuf reviewed the Turkish (2026-11-28); Claude wrote English and German and removed `pendingTranslation` (see Phase 11).

### Phase 4: Koda in lessons ✅
- **Explain this differently** on any card or code line. Koda gets the card's text and code and answers in the learner's tone, length and language.
- **Ask about this example:** a small chat that already has the example in context. It reuses the Koda panel's history handling.
- **Check my answer:** some cards ask for a one-sentence explanation in the learner's own words, and Koda replies with friendly, ungraded feedback.
- Backend: a `/lesson/explain` endpoint with the lesson context, rate-limited like `/chat`.
- Tests: the prompts in each language, the rule that Koda never gives a problem's solution.
- *Built:*
  - `POST /api/code/lesson/koda` (modes `explain`, `ask` and `check`) answers in the learner's language, tone and length.
  - The app sends the card as plain text (code included; quiz answers and gap solutions are left out), and the server caps each field.
  - A per-learner limit allows 20 questions every 10 minutes (`services/rateLimit.js`).
  - Every card has "Explain it differently"; cards with code also have "Ask about this example". Conversations are kept per card while the lesson is open.
  - A new `reflect` block ("In your own words") gets friendly, ungraded feedback; there are three in Chapter 1.
  - Lesson text now renders ```code``` fences, which Koda's replies use.

### Phase 5: Connections and reading help ✅
- **Lessons ↔ problems:**
  - Each lesson ends with "Practice this", which opens the matching problem with its starter template.
  - In the editor, each problem shows "Need a refresher?", which opens the lesson card the problem relies on.
- **Glossary:** about 40 terms (pointer, null terminator, array index …) in three languages. Terms are underlined in the text; tapping one, or pressing Enter, shows a one-line definition. The glossary also has its own page.
- **Simpler explanation** toggle per card (the `simpler` block). With Adım Adım on, it is open by default.
- **Read-aloud highlighting:** the sentence being read is highlighted.
- *Built:*
  - Lessons list their `practice` problems and cards list the problems they `refreshes` (in the Turkish source, checked by the generator).
  - The finished card offers the practice problems, and the editor's task card has "Hatırlatma: <card>", which opens `/context/<topic>?card=<n>`.
  - `simpler` blocks show under a "Daha basit anlat" toggle (open with Adım Adım); four cards have one.
  - The glossary has 43 terms in `content/glossary/<lang>.json`, linked in text as `[[id|text]]`. Tapping a term (or pressing Enter) opens its definition. The `/glossary` page has search, and the glossary is in the command palette and on topic pages. The review doc is `docs/translations/glossary.md`.
  - Read-aloud reads a card part by part and highlights the paragraph or bullet being read; that's per paragraph, not per sentence, so the highlight stays readable.

### Phase 6: Step-through visualizer (done)
- A `trace` block: the code, with the current line highlighted, a variables table (name, type, value, with a gentle mark when a value changes), and the output so far.
- Controls: Back, Next, Restart, and a "jump to step" slider. There is no autoplay (principle 4); an optional Play button follows reduced motion.
- **Traces are written in the content** as a list of steps (line, variables, output). A test compiles and runs every traced example and checks that the trace's final output matches the real output, so a trace can never lie (decision 2).
- Used first for loops, if/else and functions (call stack shown as nested frames).
- *Built:*
  - The `trace` block (`lib/widgets/lesson_trace.dart`) shows the code with the line that just ran highlighted, the variables per function on the call stack (a changed value is marked "değişti"), the output so far and an optional note.
  - Controls: Restart, Back, Next, a "jump to step" slider, and Play, which reduced motion hides.
  - Steps are written as `{line, vars | frames, out, note}`. The generator checks line numbers, and the backend test checks that each trace's output is the real output.
  - Three traces are in the Chapter 1 drafts (variables, `+=`/`++`, integer average).
  - Loops, if/else and functions come with the Chapter 2–3 lessons (Phase 11); a call-stack example is covered by the app tests.
  - *Not checked automatically:* variable values in traces. Only the output is compared with a real run.

### Phase 7: Memory boxes (done)
- A `memory` view inside a trace:
  - **Variables:** labelled boxes with short addresses (`0x10`, `0x14` …).
  - **Arrays:** rows of numbered cells.
  - **Strings:** cells that end in `\0`.
  - **Structs:** grouped boxes.
  - **Pointers:** arrows to the box they point at, with a text alternative ("p points to x") for screen readers and Sakin Mod.
- It covers the Arrays, Pointers and Structs chapters: `&`, `*`, `ptr++`, swap, and `malloc`/`free` shown as a separate heap area.
- *Built:*
  - A trace step can show memory boxes instead of plain variables (`lib/widgets/lesson_memory.dart`). They're written as `boxes` per frame (or per step for `main` alone), plus a step-level `heap`.
  - Each box has a name, a short address, and an optional type and size. It holds exactly one of these:
    - `value`: a variable.
    - `points`: a pointer, written `x`, `a[2]`, `o.yas`, `main:x` or `NULL`.
    - `cells`: an array, with every cell's own address shown.
    - `chars`: a string, drawn with its `\0`.
    - `fields`: a struct.
  - Heap blocks can be `freed`. They fade, and a pointer still pointing at one turns amber ("serbest bırakılmış bir bloğu gösteriyor").
  - Pointers show the target's address and "→ x". Arrows arc to the target, except in Sakin Mod, where the words alone stay. Screen readers hear "p şunu gösteriyor: x".
  - Changed boxes, and changed array cells, are marked "değişti". With memory boxes, the variables panel steps aside, and the memory panel sits full width under the code.
  - `content/memory.mjs` checks the boxes:
    - one kind per box
    - addresses that look like `0x10` and aren't shared
    - names that don't repeat within an area
    - only heap blocks freed
    - every pointer resolves: its own frame first, then the others, then the heap
  - Chapter 1 drafts: "Değişken nedir?" (a box with an address) and "Kaç bayt?" (`char`/`int`/`double` side by side with their sizes).
  - Pointers, arrays, structs and the heap are covered by the app tests. Their lessons come with Chapters 4–6 (Phase 11).
  - *Not checked automatically:* box values and addresses. As with Phase 6, only the output is compared with a real run.

### Phase 8: Topic playgrounds (done)
Small widgets placed inside lessons:
- **printf bench:** pick a format (`%d`, `%5d`, `%.2f`, `%s`, `%c` …) and a value, and the output appears live, formatted in the app with no server round trip. "Check with a real run" uses the runner.
- **Loop sliders:** start, end, step and condition, listing every iteration and the final value.
- **if / else flow:** a small flowchart that lights up the path a value takes.
- **Operator precedence:** an expression shown as a tree, evaluated step by step.
- **Struct layout:** fields as boxes, with sizes and `sizeof`.
- **File pane:** a simulated `veri.txt` / `result.txt` that changes as `fopen`/`fprintf`/`fscanf` lines run.

All of them work by keyboard, and none of them move on their own.
- *Built:*
  - Five playground blocks (`lib/widgets/lesson_playgrounds.dart`), checked by `content/playgrounds.mjs`:
    - `printfBench`: pick a format and type a value. The output shows cell by cell, with spaces as `·`, plus what the format means ("en az 5 karakter, sağa yaslı") and "Check with a real run". The app's formatter (`lib/logic/c_format.dart`) matches 86 real gcc outputs, including round-half-even.
    - `loopSlider`: start, end, step and condition steppers. It lists every round and the value after the loop, and says when a loop never runs or doesn't end (capped at 50 rounds).
    - `ifFlow`: a value stepper and slider light up the chain of conditions, plus the matching line of the `if / else if / else` code. Conditions look like `>= 90` or `% 2 == 0`.
    - `precedence`: lesson expressions or the learner's own, evaluated one operation at a time with the reason (parentheses, `* / %` before `+ -`, left to right), plus a tree. Division by zero is explained.
    - `structLayout`: fields as coloured bytes, with padding as `·` and `sizeof`. Fields move up and down to show how the order changes the padding, and "Check with a real run" compiles it.
  - The file pane: trace steps can carry `files` (name → text), shown under the output with changes marked.
  - A backend test checks the struct layout rule and the expression evaluator against gcc, for samples and every lesson block.
  - Playgrounds are for exploring, so they don't count toward finishing a lesson.
  - In Chapter 1, "Biçimle oyna" (ch1-t5) has the printf bench, and "İşlem önceliği" (ch1-t6) has the precedence playground. Loops, if/else, structs and files get theirs with Chapters 2 and 6 (Phase 11).
  - *Not checked automatically:* a trace's file contents. The runner's folder is deleted after each run.

### Phase 9: Put the lines in order (Parsons problems) (done)
- A `parsons` block: shuffled lines, sometimes with one distractor line. Lines can be dragged, or moved with the keyboard (select with Space, move with the arrow keys).
- Indentation counts for nested blocks. A check runs the assembled program, with hints such as "line 3 should come before line 5".
- *Built:*
  - The `parsons` block (`lib/widgets/lesson_parsons.dart`): `lines` in the right order with 4-space indentation, optional `distractors`, and `indent: true` to make the indentation count. Lines start flat when it counts.
  - The lines start shuffled the same way every time, and never in the answer's order.
  - Lines move by dragging, with up/down buttons, or by keyboard: Space (or a tap) picks a line up, ↑ ↓ move it, Space puts it down, ← → indent. Distractors can be set aside and put back.
  - "Check the order" gives one hint at a time: a missing line, a line that doesn't belong, "`a` should come before `b`", or a wrong indentation. "Run" runs the program as it stands. Koda gets the lines sorted, so the order isn't given away.
  - Parsons problems count toward finishing a lesson. The backend test runs each solution.
  - In Chapter 1, "Satır satır kur" (ch1-t7) has one, with a distractor. More come with Chapters 2–6 (Phase 11).

### Phase 10: Review deck (done)
- An optional "Review" card on the dashboard ("3 cards to review"), made from quiz, predict and fillGap blocks of finished lessons.
- Simple spaced repetition: a card comes back after 1, 3, 7 and then 14 days; getting it right moves it along.
- On by default (decision 5), with a switch under "Lower the pressure" to turn it off. There are no counters, overdue warnings or red; skipping is always fine.
- *Built:*
  - `lib/logic/review_deck.dart`: quiz, predict and fill-the-gap blocks of finished lessons (in the content language). A right answer moves a card to 1, 3, 7 and then 14 days; a wrong one brings it back tomorrow. At most 5 cards per sitting: seen cards that are due (earliest first), then new ones.
  - When a lesson is finished, its cards join the deck, due tomorrow. Lessons finished before this feature have their cards due straight away.
  - Stored as `reviewDeck` on the learner's own user doc: `{"<topic>_<card>_<block>": {"s": streak, "d": "YYYY-MM-DD"}}` (decision 3). The Firestore rules allow this map, up to 400 entries. **Deploy the rules** (`cd frontend && firebase deploy --only firestore:rules`), or saving reviews fails quietly.
  - `/review` (`lib/pages/review_page.dart`) shows one card at a time, using the lesson's own check widgets, which now report right or wrong. The first answer counts; Skip saves nothing. It ends with "Bugünlük bu kadar", with no score. Each card links to its lesson.
  - The dashboard shows a "Tekrar · N kart tekrar için hazır" row only when something is due and the switch is on. The switch is "Tekrar kartları" under Pressure, on by default.

### Phase 11: Content for Chapters 2–6 ✅
- Drafted chapter by chapter, in parallel with Phases 6–10, using the new blocks as they arrive. Traces and memory boxes go to Arrays and Pointers, and playgrounds to their topics.
- Same review flow as Phase 3: Turkish review first, then English and German.
- About 29 lessons and roughly 230 cards in total.
- *Progress (Turkish drafts, `pendingTranslation`; full size, about 8 cards each, decided 2026-11-28):*
  - Chapter 2 (Akış Kontrolü, ch2-t1…t7): if/else (trace, if/else flow), for (trace, loop sliders, Parsons with indentation), while/do…while (trace), break/continue (trace), switch (trace, fall-through), goto, and combined examples (trace, FizzBuzz flow, Parsons with a distractor). Links to problems 6–10.
  - Chapter 3 (Fonksiyonlar, ch3-t1…t6): calls with a call-stack trace, parameters as copies (trace), the four kinds of function (power trace), recursion (a five-deep call stack), storage classes (`static` trace, scope bug), and examples (`asalMi` trace, Parsons). Refreshers teach the technique without giving away problems 11–15.
  - Chapter 4 (Diziler, ch4-t1…t4), with memory boxes: array cells with their addresses, a 2D array laid out row by row, an array parameter pointing back into `main`, a swap through a temporary box, and a string with its `\0`. Also an off-by-one bug, nested-loop Parsons, a small board, and a missing `\0` bug. Links to problems 16–20.
  - Chapter 5 (İşaretçiler, ch5-t1…t5), with memory boxes and arrows: `&` and `*` (a pointer arrow), `p++` moving along an array, a swap whose arrows reach from `degistir` into `main`, and `malloc`/`free` with a heap block that fades and a pointer left dangling, then `NULL`. Also NULL and use-after-free bugs, `*p++` vs `(*p)++`, and Parsons problems with precedence distractors. Refreshers avoid giving away problems 21–25.
  - Chapter 6 (Yapılar ve Dosyalar, ch6-t1…t7): struct memory boxes, two struct layout playgrounds (checked against gcc), `->` through a pointer arrow, a struct passed by copy vs. by address in one trace, unions (sizes, last write wins, a tagged union), arrays of structs, and file traces with the file pane (write then read, line counting). Also missing-`;`, NULL file and wrong-union-field bugs. Links to problems 26–30.
  - All 36 topics now have a lesson. Every code block, prediction, challenge, trace output, Parsons solution and struct layout is checked against gcc by the backend tests.
  - *English and German (2026-11-28):* after Yusuf's Turkish review, every lesson was translated with the same cards and blocks. Code was translated too: names (`sayi` → `number` / `zahl`) and printed text, kept ASCII so outputs can be compared. The gcc tests run every language's code, so translated outputs, traces and predictions are checked like the Turkish ones. App tests open every card of every lesson in all three languages, on desktop and on a phone with large text, and check that no Turkish is left in English or German. To review: `docs/translations/lessons-en.md` and `lessons-de.md`.

### Phase 12: User testing and polish (checks done; learner sessions pending)
- Sessions with 3–5 learners, using the testing guide plus lesson tasks: finish a lesson, use the visualizer, ask Koda to explain, then practise.
- Adjust defaults and fix what comes up, then do a final check in every language, in light and dark mode, and with large text.
- *Done so far (2026-11-28):*
  - `docs/user-testing-guide.md` has lesson tasks L1–L8 for the learner sessions: finishing a lesson, the visualizer, memory boxes, a playground, a Parsons problem, Koda, the review deck, and practice. They come with things to watch for and rows in the notes template.
  - An automated final check (`test/lesson_languages_test.dart`) shows every Phase 6–10 widget in English and German, on a desktop and on a phone with large text. It checks that no Turkish is left in the labels and nothing overflows. The layout tests open every card of every Turkish lesson on a desktop and on a phone with large text.
  - A browser check in light and dark mode: traces, memory boxes (an arrow to a whole array now lands on its first cell), playgrounds, Parsons and the review deck.
- *Left for Yusuf:*
  - The learner sessions themselves (3–5 learners, using the guide).
  - The review of the Turkish drafts (`docs/translations/lessons-tr.md`), then English and German for ch1-t2…ch6-t7.
  - Deploying the Firestore rules (`reviewDeck`) along with the backend and frontend.

---

## Decisions (agreed 2026-11-27)

1. **Small points for lessons.** Finishing a lesson awards **2 points**, once per topic; a problem gives 10. Lessons don't unlock anything, so problems stay the gate. The server awards the points (`POST /lesson/complete`, in a transaction like problem completion), so a client can't give itself points; the Firestore rules for the score stay closed. "Finished" means every exercise was tried at least once: a run, a revealed prediction, an answer, a checked gap, a tapped line, a trace stepped to its end. Answers don't have to be right, and moving between cards stays free (principle 3). Until then, the end of the lesson lists what's left, with a way back to each (changed 2026-11-28; before that, clicking through to the last card was enough). The check runs in the app; the server can't verify it.
2. **Visualizer traces are written in the content** and verified by a test that compiles and runs the code, so a trace's final output always matches the real program.
3. **Stored answers:** only what the review deck needs (which cards, when they're next due), on the learner's own document, never shown to others.
4. **Claude drafts, Yusuf reviews:** Chapter 1 first, the same way as the steps, then English and German.
5. **The review deck is on by default.** It stays pressure-free, with no counters, overdue warnings or red, and it can be turned off under "Lower the pressure".
6. **The lesson player replaces the old topic page** at the same URL (`/context/:topicId`), so links keep working.

## Not in scope (for now)
- Video lessons or recorded audio (read-aloud covers listening).
- Learner-written lessons or comments.
- Grading lesson answers for points.
