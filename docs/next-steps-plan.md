# KodLearn Next Steps Plan

**Goal:** build on what makes KodLearn different (content checked against real gcc, calm and accessible design) with seven new ideas: help with compiler errors, a personal mistakes notebook, card insights, generated practice that is guaranteed correct, running C in the browser, tracing the learner's own code, and a classroom mode.

**Status:** Phases 0–4 done (2026-11-28); Phases 5–7 planned · **Branch:** each phase on its own branch from `main`, once the open branches are merged (Phase 0)

---

## Principles

The lesson principles (`docs/lessons-plan.md`) still hold, plus:

1. **Never wrong.** Anything the app tells a learner about C (an error explanation, a generated exercise, a trace) is checked against gcc or by a test. If the app can't be sure, it says so instead of guessing.
2. **Private by default.** Data about a learner's mistakes belongs to that learner. Anything shared (card insights, a teacher's view) is aggregated and anonymous, and the learner can turn it off.
3. **No new pressure.** No scores, rankings or red marks come with these features. The mistakes notebook has no counters; the teacher view has no grades.
4. **Same in every language.** Every new text goes through `content/` or the ARB files, in Turkish, English and German.

## Order and dependencies

```
Phase 0  Groundwork: merge branches, sandbox the server runner
   │
Phase 1  Compiler error help ──► Phase 2  Mistakes notebook
   │
Phase 3  Card insights (anonymous events) ─────────────► Phase 7  Classroom mode
   │                                                        ▲
Phase 4  Verified practice generator                        │
   │                                                        │
Phase 5  C in the browser (spike first) ────────────────────┘
   │
Phase 6  Trace your own code (independent; can start after Phase 1)
```

- Phases 1–4 are small to medium and each is useful on its own.
- Phases 5–7 are large. Each starts with a short spike that decides whether to go on.
- Phase 7 needs Phase 0 (a sandbox) and Phase 3 (aggregate data) before inviting real classes.

---

## Phases

### Phase 0: Groundwork ✅
- **Merge the open branches.** `feature/lessons` sits on `feature/i18n`, which sits on earlier branches. Merge them into `main` in order (PRs #2–#4, then lessons) so new phases start from one base.
- **Sandbox the server runner.** Even with Phase 5, the server must still run code: points are awarded by the server, so it has to check solutions itself. Run each compile and run in a container or nsjail with no network, a separate user, a read-only file system apart from the workspace, and limits on memory, processes and CPU time.
  - Since 2026-11-28 programs no longer inherit the server's environment (`programEnv` in `backend/src/services/codeRunner.js`), but they can still read files such as `backend/firebase-key.json`.
- *Done when:* a test program that tries to read `firebase-key.json`, open a socket, fork 1000 processes or allocate 4 GB fails cleanly, and all lesson code still passes.
- *Size:* M.
- *Done (2026-11-28):*
  - **Merge:** all branches merged into `main` (`3e853bb`).
  - **Sandbox:** `backend/src/services/sandbox.js` sends both gcc and learner programs through a sandbox:
    - *Linux / Docker:* `backend/sandbox/kodlearn-jail.c`, a setuid launcher. It runs the command as the `kodlearn-run` user with limits on memory (256 MB for a run), processes (128 in all), CPU time (10 s), file size (8 MB) and open files. no_new_privs and seccomp block sockets, io_uring, ptrace, bpf, namespaces and leaving the process group. The launcher collects and kills everything a run forked.
    - *macOS:* `sandbox-exec`, so local development is protected too.
    - *Neither available:* production refuses to run code.
  - **Secrets:** they reach the image as environment variables (`FIREBASE_SERVICE_ACCOUNT`), which only the server's own user can read.
  - **Tests:** `backend/test/sandbox.test.js` tries to read a private file, `#include` it, open a socket, write outside the folder, fork 1000 processes, take 4 GB and write a huge file. In the Docker image (Linux, real GCC) 623 tests pass and 1 macOS-only check is skipped; on macOS 621 pass and the 3 Linux-only limit checks are skipped.
  - *Not covered:*
    - A program can still write elsewhere in the container's `/tmp`; a size-limited tmpfs mount on the host would close that.
    - The "no sandbox" message is in English only.
    - The hosting platform must allow setuid binaries and seccomp. Docker does by default; check this on the chosen host.

### Phase 1: Compiler error help ✅
- When a run fails to compile, the editor and lesson runners show, under gcc's message, a short plain-language explanation and a link to the lesson card that teaches the fix ("You probably forgot a `;` at the end of line 4 → *What is C?*, card 8: Something is missing").
- **How:**
  - `content/errors.mjs` holds about 15–20 error kinds, each with a pattern for gcc's message, an explanation in three languages and the card that covers it. For example: missing `;`, undeclared name, missing `&` in `scanf`, `int` vs `int *`, missing `#include`, missing `return`, wrong format specifier (`-Wformat`), assignment in `if`.
  - The backend adds `errorKind` and the line number to `COMPILE_ERROR` results; the app looks up the text and card. Unknown errors show gcc's message as today.
  - Add `-Wall` to the compile so common mistakes (`if (x = 5)`, `%d` with a `double`) show up as warnings with the same help.
- **Checks:**
  - A test file of broken programs, one or more per error kind, compiled with real gcc; each must get the right kind and line.
  - Each kind's card must exist (the generator checks it, like refreshers).
  - The spot-the-bug lessons already contain many of these mistakes, so they double as test cases.
- *Size:* S.
- *Done (2026-11-28):*
  - **Kinds:** `content/errors.mjs` lists 18 kinds, each with gcc and clang patterns and a lesson card. The texts in three languages are in `content/errors/<lang>.json`, for review in `docs/translations/errors.md`.
  - **Generator:** checks every card link and placeholder, then writes `backend/src/data/error-help.json` and `frontend/lib/data/l10n/error_help_<lang>.dart`.
  - **Server:** `backend/src/services/errorHelp.js` classifies the compiler output into at most three items, `{kind, line, name?, header?, warning?}`:
    - It moves a missing `;` back to the line it belongs to.
    - It tells a missing `#include` (it knows which header) from a misspelled function.
    - It tells a missing `&` in `scanf` from a `printf` type mismatch.
    - When the code doesn't compile, it ignores side-effect warnings.
  - **Warnings:** compiling adds `-Wformat -Wparentheses -Wuninitialized -Wreturn-type` (not `-Wall`, so lesson examples stay quiet).
  - **Delivery:** results carry `help` and `warnings`; the WebSocket sends `warning` and `help` messages, which older apps ignore.
  - **App:** `ErrorHelpPanel` shows under the output in runnable lesson code and in the editor's terminal: the line, a short title, the explanation and "Open the lesson". The editor's error band uses the help's line.
  - **Checks:**
    - `backend/test/error-help.test.js` compiles 24 broken programs with the real compiler and checks the kind and line. Every lesson example compiles without warnings. Both pass with Apple clang on macOS and GCC 12 in the Docker image.
    - App tests cover the texts in every language, the card links, the panel on a phone with large text, the link, and the lesson runner.
    - In the browser, a lesson example with a removed `;` showed the right help, and its link opened the right card. That check turned up a bug: a link into the lesson already open (`?card=` changing) didn't move it. It's fixed with `LessonPlayer.linkedCard`.
  - *Not checked in the browser:* the editor. Running there records a session on the learner's account; it shares the panel and WebSocket handling with the lesson runner, which was checked.

### Phase 2: Mistakes notebook ("Hata defteri") ✅
- A private page listing the learner's own mistakes: wrong first answers to predictions and quizzes, challenges that took several tries, and the error kinds from Phase 1 they hit more than once. Each entry links to the card that helps.
- Mistakes feed the review deck: a card answered wrongly comes back sooner (it already does), and an error kind hit three times adds its lesson card to the deck.
- **How:**
  - A `mistakes` map on the learner's own user doc, with an entry for each mistake and when it happened, capped like `reviewDeck`.
  - Firestore rules allow only the owner to read or write it.
  - "Clear notebook" deletes it.
- **Calm by design:** no counts on the dashboard, no "you made 12 mistakes"; the page is reachable from the review page and the profile.
- *Size:* S–M.
- *Done (2026-11-28):*
  - **Data:** `frontend/lib/logic/mistakes.dart` (entries, ids, room for at most 250, the deck items) and `services/mistake_store.dart` (Firestore store, `MistakeRecorder`, `MistakeStoreScope`). Entries:
    - `card:<topic>_<card>_<block>`: a wrong first answer (quiz, predict, fill the gap, spot the bug) or a challenge after three runs that don't pass.
    - `err:<kind>`: a Phase 1 error kind, counted, with the last name and header.
  - **Recording:** the lesson player notes wrong first answers, challenge struggles and compiler help kinds; the editor notes its compiler help kinds. Nothing is noted with the setting "Hata defteri" (Lower the pressure) off; it's on by default.
  - **Page:** `/mistakes` lists "In your code" and "Tricky questions", newest first, with the day, a link to the card, "Got it" and "Clear the notebook" (asks first). It has no counts. Reachable from the review page and the profile.
  - **Review deck:** the notebook's questions come first: wrong answers (even in unfinished lessons) and, once an error kind comes up three times, the questions on its card.
    - 8 of the 18 kinds have such a card: unclosed quote or `{`, missing `#include` or `main`, int to pointer, format mismatch, `=` in a condition, uninitialized.
    - The other 10 link to cards with only spot-the-bug or text; the notebook lists them but adds nothing to the deck.
    - The dashboard's "cards ready" count includes the notebook.
  - **Rules:** `firestore.rules` allows `mistakes` (owner only, at most 260 entries); deployed 2026-11-28.
  - **Checks:**
    - `test/mistakes_test.dart`: entries, room, deck items, the recorder, recording in a real lesson player (wrong first answer only, nothing when off, a challenge after three misses, help kinds), the page (sections, no counts, the day only, Got it, clear with confirm, off note), and all three languages on a phone with large text.
    - In the browser: a wrong quiz answer and a missing `;` were saved and listed; clearing emptied it again.

### Phase 3: Card insights ✅
- Find the cards that confuse people, from anonymous aggregate data.
- **Events:** card opened, time on card (bucketed), first answer right or wrong, skipped, "explain differently" pressed, hint used. Sent in batches to `POST /events` with no user id, only the topic, card, block, language and app version.
- **Storage:** daily counters per card (`insights/{date}/{topicId_card}`), never raw events with identities.
- **Report:** `node content/insights.mjs` prints the 20 cards with the most wrong first answers, skips and "explain differently" presses. It's for Yusuf, not shown in the app.
- **Privacy:**
  - A switch under Settings → Privacy, on by default only if the consent decision (below) allows it.
  - The privacy text says exactly what is counted.
  - Check KVKK (Turkish data protection law) requirements before turning it on.
- *Size:* M.
- *Done (2026-11-28):*
  - **Consent:** decided: ask once.
    - `shareInsights` is `ask` / `yes` / `no`. Nothing is counted or sent before a yes.
    - The question (`widgets/insights_consent.dart`) comes after the first finished lesson and can't be dismissed by tapping outside. It says what is counted and what isn't.
    - Settings → Lower the pressure has "Anonymous counts for lesson cards" (Share / Don't share / Ask me later).
  - **App:** `services/insights.dart`.
    - The lesson player counts `opened`, the first answer (`right` / `wrong`), `skipped` (leaving forward with exercises not tried) and time on the card in buckets (`t10`, `t30`, `t120`, `tlong`), never the exact time.
    - "Explain it differently", "ask about this example" and fill-the-gap hints count through a per-card `CardInsights` scope.
    - Counts are sent as one batch after 20 seconds or when the lesson closes; a failed send is dropped.
  - **Server:** `POST /lesson/events` needs a signed-in learner, but the uid is only used for the rate limit (30 batches per 10 minutes) and never stored.
    - `services/insights.js` keeps only real lessons, cards and events, caps each count at 50, and adds them to `insights/{YYYY-Www}/cards/{topic_card}`: per ISO week, with no day or language, so groups stay large (`docs/kvkk-review.md`).
    - The Firestore rules don't open this collection to clients.
  - **Report:** `cd backend && node scripts/insights.js [weeks] [top]` prints the cards ranked by wrong first answers, skips, "explain differently" and hints (`services/insightsReport.js`). Cards opened fewer than 10 times are left out.
  - **Retention:** `node scripts/insights-cleanup.js --delete` deletes weeks older than 12 months; run it monthly.
  - **KVKK:** reviewed in `docs/kvkk-review.md`. It led to the weekly counts, the retention script, the information notice (`/privacy`, linked from sign-up, Settings and the question) and full account deletion.
  - **Checks:**
    - Backend tests: what's kept, the per-card writes with no user in them, the report ranking.
    - App tests: batching, buckets, a real lesson player counting the right events (and nothing while `ask` or `no`), the question saving yes or no, and the question in three languages on a phone with large text.
    - Live, the route refuses requests without a valid sign-in.
  - *Not checked:*
    - The setting and the question weren't viewed in the browser; the dev servers running at the time had older code. The layout tests cover them.
    - Nothing has been sent from a real browser yet: that needs a learner's yes.
    - KVKK: the notice still needs the controller's details, and a lawyer should check the transfers abroad, under-18 learners and VERBİS (`docs/kvkk-review.md`).

### Phase 4: Verified practice generator ✅
- More practice without wrong answers: Koda (Gemini) writes variations of predict, spot-the-bug and fill-the-gap blocks, and only the ones gcc confirms are kept.
- **How (offline first):**
  - `node content/generate-practice.mjs ch2-t2` asks Gemini for, say, 20 variations of a lesson's blocks.
  - For each variation, the script compiles it and runs it in the sandbox. It keeps the variation only if:
    - the stored answer matches the real output;
    - exactly one option matches;
    - a spot-the-bug program fails to compile or misbehaves, and works once its bug line is fixed;
    - the generator's shape checks pass.
  - Survivors go to `content/practice/<lang>/` with `generated: true` and appear in `docs/translations/practice-*.md` for a spot-check.
- **In the app:** "Bir tane daha" ("One more") after a block offers a generated variation; the review deck can use them so a card doesn't repeat word for word.
- **Later:** live generation, only after Phase 0, with the same gcc check before anything is shown.
- *Size:* M.
- *Done (2026-11-28), offline (decision 2):*
  - **Generating:** `cd backend && node scripts/generate-practice.js <topic> [--lang tr] [--ask 8] [--keep 4]`.
    - Gemini 2.5 Flash drafts variations of a lesson's predict, fill-the-gap and spot-the-bug exercises (`services/practicePrompt.js`), with a fixed JSON answer shape and one retry.
    - `services/practiceCheck.js` keeps only what gcc confirms, in the sandbox:
      - a prediction's stored output is the real one, and exactly one option matches it;
      - every fill-the-gap answer compiles and runs;
      - a bug fails or changes the output, and its `fix` works (keeping the line's `{`);
      - no input, a `main`, at most 30 lines, and not a copy.
    - The kept ones go to `content/practice/<lang>/<topic>.json`.
  - **Pipeline:** `content/practice.mjs` (in `node content/generate.mjs`) checks each against its source exercise and writes `practice_<lang>.dart` and `docs/translations/practice-<lang>.md` for review. `backend/test/practice.test.js` re-runs every saved variation through the gcc check.
  - **App:**
    - **"One more"** ("Bir tane daha") appears under an exercise once it's tried and shows a different variation each time. It isn't needed to finish the lesson.
    - **Review deck:** shows the original first, then rotates through the variations by due day (`reviewVariant`).
  - **First run (Turkish):**
    - **ch1-t6:** 12 of 18 drafts kept. The 6 drafts for the precedence card all had no option matching the real output.
    - **ch2-t1:** 6 kept, 3 predictions and 3 spot-the-bug.
    - **All 18 verified twice:** with Apple clang and with GCC 12 in the Docker image.
  - **What gcc can't check:** wording and explanations. An early draft said "always true" for `if (x = 0)`, which is always false; the prompt now asks for explanations that fit the new code. That's why every variation goes through `practice-<lang>.md` review. ASCII-only printed text can also read oddly ("Besin katidir" for "Beşin katıdır").
  - *2026-11-30 run (Turkish), and what it taught the generator:*
    - **Gemini's free tier allows only about 20 requests a day for gemini-2.5-flash.** That is about 5–8 lessons a day, so 30 lessons take about a week, unless paid or moved to a model with more free requests. Koda shares the same quota.
    - **Limits are told apart by Gemini's retry delay** (`classifyGeminiError` in `practicePrompt.js`), not by the quota names in the message:
      - a short "retry in 40s" (per minute) and 503 "high demand" are waited out and retried;
      - "retry in 60952s" (the daily quota, until midnight Pacific) stops the run.
    - **`--all` now fills exercises, not lessons:** an exercise a failed call left out is asked for again. One where Gemini answered but nothing passed is recorded in `noneKept` and isn't asked again.
    - **Fill the gap:**
      - a hint that contains the answer is dropped (`a hint gives the answer away`), and the prompt now says so;
      - equivalent answers the compiler confirms with the same output (`float`/`double`, `i++`/`++i`/`i += 1`…) are added (`widenAnswers`).
    - **`--recheck`** runs saved practice against today's rules without Gemini; it dropped 7 fill-the-gap variations whose hints gave the answer.
    - **`--verbose`** prints why each draft was dropped, with the compiler's first error line.
  - *2026-12-02 run (Turkish): every lesson done.*
    - **One run covered the 31 lessons left** (the quota allowed more than the ~20 requests seen before). ch2-t3 worked this time.
    - **10 exercises failed 8 of 8, and the checker was the cause, not Gemini.** It now accepts:
      - **typed predictions:** a lesson prediction without options gets variations without options (`TYPED_PREDICT`, `practiceSchema(..., {typedAnswer})`);
      - **a fix on another line (`fixLine`):** for example dropping the `const` from a declaration when the bug shows on the assignment;
      - **a fix of several lines:** for example a missing `p++;` or base case, replacing the bug line;
      - **fill-the-gaps that read input with `scanf`** like their lesson: they're checked with `FILL_INPUT` typed in. Predict and spot-the-bug still can't read input.
    - **Prompt:** says that the fix alone must make the program correct (ch1-t2's drafts used a keyword as a name on two lines).
    - **Now:** all 36 Turkish lessons have practice, 274 variations, none in `noneKept`.
  - *2026-12-10 run (English and German): every lesson done.*
    - **Now:** practice for all 36 lessons in every language: 274 Turkish, 283 English, 289 German (846 variations).
    - **A dropped connection ("fetch failed") is retried** like a busy answer (`offline` in `classifyGeminiError`). It stops the run if it lasts about 5 minutes, instead of failing every lesson left; the first English run lost 33 lessons that way.
    - **Spot-the-bug may read input like its lesson**, like fill-the-gap (ch1-t5's missing `&` in `scanf`).
    - **The prompt shows what a fix looks like** when the bug line itself is right: the declaration without `const`, or a missing `NULL` check before the line. Gemini kept returning the bug line unchanged.
  - *Not yet:*
    - Yusuf's review of `docs/translations/practice-{tr,en,de}.md`.

### Phase 5: C in the browser ✅
- Compile and run learners' code on their own device: no server cost or 10-second limit for practice runs, and it works offline. The server keeps checking submissions for points (Phase 0).
- **Spike (decides go or no-go):**
  - Try TCC compiled to WebAssembly (small, fast, less complete) and clang/wasi-sdk in the browser (complete, large download).
  - Measure download size, compile time on a mid-range phone, and whether `printf`, `scanf`, `malloc`, files and `-lm` all work.
  - Interactive input while a program runs needs either Asyncify or `SharedArrayBuffer`. `SharedArrayBuffer` needs COOP/COEP headers on hosting; check that Firebase Auth popups still work with them.
- **Build:**
  - A `WasmCodeRunner implements CodeRunner`, swapped in through `CodeRunnerScope`, so the editor and lessons don't change.
  - Seed files (`veri.txt`) go in a virtual file system, and stdout is unbuffered.
  - The server runner stays as the fallback for old browsers and slow devices.
- **Checks:**
  - Every lesson block and problem solution must give the same output in the browser runner as with gcc (a test using a headless browser).
  - Any difference is listed, and the block falls back to the server.
- *Size:* L.
- *Spike (2026-11-28): **go, with xcc**, under the conditions below.*
  - **Candidates:**
    - Clang in the browser is 30–100 MB, too heavy for phones.
    - TCC only runs under an x86 emulator.
    - **xcc** (github.com/tyfkda/xcc, MIT, commit `761375d`) is a small C compiler that itself runs as WebAssembly and outputs WebAssembly.
  - **Build:**
    - `make wcc && make wcc-gen2` in a Debian container (it needs `llvm-ar`, which macOS lacks).
    - Result: `cc.wasm` is 351 KB (123 KB gzipped); its C library and headers add about 51 KB gzipped, so **about 175 KB in all**.
  - **Correctness:** all 570 lesson programs (three languages) plus the practice predictions, compiled with `cc.wasm` under Node's WASI and compared with gcc:
    - **564 print exactly the same.**
    - 3 differ only in `%p` addresses (they change on every run anyway).
    - 3 don't compile: the `goto` example jumps backward, and xcc supports only forward jumps out of blocks ("only escape goto supported").
  - **Speed** (M2, including Node startup): compile median 54 ms, max 132 ms; run median 28 ms. A mid-range phone is probably a few times slower, still well under a second.
  - **Conditions found:**
    1. **32-bit:** pointers and `long` are 4 bytes, not 8. No lesson output depends on it, but a learner printing `sizeof(int *)` would see 4 while the memory boxes and struct layout teach 8. Say so in the runner, or send programs that use `sizeof` with pointers or `long` to the server.
    2. **Error messages differ from gcc's,** so Phase 1's help wouldn't recognise them. When `cc.wasm` fails to compile, ask the server for gcc's diagnostics and help (only failing compiles reach the server).
    3. **Unsupported code** (backward `goto`) falls back to the server runner.
    4. **Interactive input:** blocking `scanf` needs a Web Worker with `SharedArrayBuffer`, which requires cross-origin isolation (COOP/COEP headers). The app only uses e-mail/password sign-in (no pop-ups), but Flutter loads CanvasKit from a CDN, so it would need self-hosting or COEP `credentialless`. **Simpler first step: replay.** Run the program until it asks for input; when the learner enters a line, run it again from the start with all input so far and show only the new output. Lesson programs are deterministic and take about 30 ms.
    5. **Grading stays on the server** (points), sandboxed as in Phase 0.
  - **Suggested build order:**
    1. A WASI shim and the replay runner in a Web Worker.
    2. `WasmCodeRunner` behind `CodeRunnerScope` for lesson and practice runs, with the server as fallback.
    3. A headless-browser test comparing every lesson program with gcc.
    4. Then the editor.
- *Built (2026-11-28): lesson and practice runs use the browser compiler, with the server as fallback.*
  - **Compiler:** `tool/build-wcc.sh` builds xcc (pinned commit) in a Debian container and writes `frontend/web/wcc/cc.wasm`, `sysroot.json` and `LICENSE-xcc`. The rebuilt `cc.wasm` isn't byte-for-byte identical to the spike build, but it is the same size and gives the same results.
  - **Runner:** `web/wcc/wcc-core.js` holds a small in-memory WASI layer, and stdout is unbuffered by a shim compiled alongside `main.c`. `web/wcc/wcc-worker.js` runs it in a module Web Worker with replay input.
  - **App:** `HybridCodeRunner` (`lib/services/browser_c*.dart`) is the default in `CodeRunnerScope`. It sends a run to the server on a compile error, on `sizeof`, `long` or `goto`, and in browsers without Workers or WebAssembly. It has a 10-second limit (paused while waiting for input) and its own messages for timeouts and endless output.
  - **Checks:**
    - `backend/test/wcc.test.js`: every lesson and practice program the browser runs prints the same as gcc (542 pass, 33 left to the server), plus input replay, files, endless output and compile errors.
    - `frontend/test/browser_c_test.dart`: 5 tests.
    - In the app: the `scanf` lesson ran in the worker with no server connection, and a missing `;` fell back to gcc's error and the help panel.
  - **Editor (2026-11-28):** the editor now uses `CodeRunnerScope` too, so it runs in the browser with the same fallbacks. Grading still sends the code and the typed input to the server (`/run`), as before. Checked in the app: a program that compiles ran without contacting the server, and a missing `;` fell back to gcc's error, the error line and the help panel.

### Phase 6: Trace your own code ✅
- The step-through visualizer and memory boxes, for the learner's own small programs: "Adım adım izle" (step through) in the editor.
- **How:**
  - A C-subset interpreter (TypeScript or Dart) that produces the same `TraceStep` / `MemBox` data the lessons use, so `LessonTrace` and `LessonMemory` are reused unchanged.
  - Supported at first: `int`, `char`, `double`, arrays, strings, pointers, structs, functions and recursion, `if`/loops/`switch`, `printf`/`scanf`, `malloc`/`free`.
  - Anything else gets a clear "Tracing doesn't support X yet; you can still run it", never a guessed trace.
  - A step limit (for example 500) stops endless loops with a calm message.
- **Checks:**
  - Every hand-written trace in `content/lessons` becomes a test: the interpreter must reproduce its steps and output.
  - Every lesson and problem program the interpreter accepts must print exactly what gcc prints.
- *Size:* L.
- *Spike (2026-11-28): **go.***
  - **What was built:** a C-subset interpreter in Dart, `frontend/lib/logic/ctrace/` (lexer, parser, interpreter, printf). It outputs the lessons' own `TraceStep`/`TraceFrame`/`MemBox`, so `LessonTrace` and `LessonMemory` can draw it unchanged.
    - **Memory model:** boxes of scalar slots, not bytes. A pointer knows its box and slot, so it is drawn as an arrow (`a[2]`, `o.yas`, `#1`, `main:x`).
    - **Covered:** sizes as with 64-bit gcc; `printf` rounded on exact values like glibc; `scanf`/`getchar`; `malloc`/`calloc`/`free`; strings and `ctype`/`math`; files in memory (`veri.txt` seeded, as on the server).
    - **Stops with a clear reason instead of guessing:** reading memory as another type, running off an array, using memory after `free`, reading a variable before it has a value, dividing by zero.
  - **Step conventions** (taken from the hand-written traces):
    - the state after each statement and after each loop or `if` condition;
    - one step before a line calls the program's own function, and one when the call starts, with its parameters;
    - `return` shows its frame before it goes.
    - Plain variables when the program has no pointers, arrays or structs; memory boxes otherwise.
  - **Results** (harness `frontend/test/ctrace_spike_test.dart`, against a fixture of all lesson programs with gcc's output):
    - **Coverage:** of the 423 different lesson programs (three languages), **405 are traced, and all 405 print exactly what gcc prints**. The other 18 are `union` (12) and `goto` (6), which give a clear "not supported yet".
    - **Hand-written traces:** **31 of 32 appear step for step inside the automatic trace**, 5 of them exactly. The authors chose a subset of the steps, and in one trace hid an array to keep the focus.
    - The 32nd is a mistake in the content: `ch6-t7`'s trace shows `fgets` reading `"elma"`, but the array really holds `"elma\n"`.
    - **Memory boxes:** all 4,968 steps pass the content's own checks (`content/memory.mjs` `checkMemory`): unique addresses, and every pointer points at a box. A pointer one past an array's end is shown as an address.
    - **Size:** median 7 steps per program, at most 300.
    - **Speed:** all 405 programs together take about 0.2 s on the Dart VM.
  - **Before building:**
    1. The interpreter's messages ("used before it gets a value", "outside the array a"…) need tr/en/de texts.
    2. Input: tracing a program that reads input needs the input first. Use the lines the learner typed in the last run, or ask before tracing.
    3. Globals are traced but not shown yet (no lesson uses them); decide how to draw them.
    4. Turn the harness into a real test with a checked-in fixture (or the backend's gcc), plus unit tests for printf rounding and the runtime errors.
    5. Fix `ch6-t7`'s trace (`"elma\n"`).
- *Built (2026-11-28):* **"Step through" in the editor** (beside Run). It opens the learner's program in the lessons' step-through view (`lib/widgets/own_trace.dart`).
  - **Input:** it uses what the learner typed in the last run, and says so above the trace.
  - **When the trace ends early,** its last step explains why, in the app's language: a variable used before it got a value, going outside an array, using memory after `free`, a NULL pointer, dividing by zero, endless recursion, a loop that never ends (500 steps), or input running out.
  - **No trace at all,** only a message: code that doesn't compile (press Run to see gcc's error), or code using something not supported yet (named as C, e.g. `union`, `goto`).
  - **Tests:** `frontend/test/ctrace_test.dart`.
    - Every lesson program prints what gcc prints. The fixture is `test/fixtures/ctrace_gcc.json`, written by `backend/scripts/ctrace-fixture.js`, and a test fails if a lesson program is missing from it.
    - Every hand-written trace appears in the automatic one, and the memory rules hold.
    - Plus printf rounding, the step conventions, every stop reason, and the editor's messages.
    - The tracer's own tests also run in Chrome (`flutter test --platform chrome test/ctrace_test.dart`). On the web 5.0 is an int, so the tracer reads numbers by their declared C type; this was found in the app check and fixed.
  - **Content fix:** `ch6-t7`'s trace now shows `"elma\n"` (tr/en/de).
  - **Not yet:** globals aren't drawn; `union` and backward `goto` aren't supported.

### Phase 7: Classroom mode ✅ (pilot next)
- A teacher creates a class, shares a code, and assigns lessons and problems. The teacher sees, per card and per problem, how the class is doing (struggling, skipped, done), without grades or rankings, and can see who has finished an assignment.
- **How:**
  - A `classes/{classId}` collection with the teacher's uid, a join code and assignments; learners join with the code, and can leave.
  - The teacher's view is built from Phase 3-style counters scoped to the class.
  - Firestore rules: only the teacher reads the class aggregates. Learners see only their own progress, and other learners' names are never shown to classmates.
- **Before real classes:**
  - Phase 0 (sandbox) is done.
  - The privacy text covers teachers.
  - Classes with under-18 learners (high schools) follow the consent decision below.
- **Pilot:** one teacher and one class, using the testing guide.
- *Size:* L.
- *Built (2026-11-28):*
  - **Decisions:**
    - Only accounts marked as teachers create classes: `cd backend && node scripts/teacher.js add <email>` (also `remove`, `list`).
    - It's on for everyone, with a draft "Classes" section in the privacy notice (tr/en/de). The points for the lawyer are in `docs/kvkk-review.md`.
  - **Server only:** `backend/src/services/classes.js` and `routes/classes.js` (`/api/code/classes`).
    - The Firestore rules don't open `teachers` or `classes` to clients (default deny), so there's nothing new to deploy, and no client can read a classmate's name.
    - Data: `teachers/{uid}`, `classes/{id}` (teacher, name, 6-letter code without 0/O/1/I/L, assignments) with `members/{uid}` (name, joined), and `users/{uid}.classIds`.
    - Limits: 10 classes joined, 20 taught, 200 learners, 40 assignments. Joining is rate-limited (10 per 10 minutes) against guessing codes.
  - **What the teacher sees:** it is all built from what the server already records, so learners' clients write nothing new.
    - Per assignment: who finished it (`completedLessons` / `completedProblems`).
    - Per lesson card: how many learners reached it (`lessonProgress`).
    - Per problem: how many are working on it (an editor draft exists).
    - No points, answers, code or mistakes.
    - Learners whose account is gone are dropped from the class, name included.
  - **App:** `/classes` (Profile → "My classes"): join with a code, see each class's teacher and assignments (done or not, opening the lesson or problem), and leave (asks first). A note says what the teacher sees.
    - Teachers also see "Classes you teach", create a class, and open `/classes/<id>`, which shows:
      - the code (with Copy) and "Edit assignments" (lessons by chapter, problems);
      - each assignment with its finishers, a bar per lesson card and the problem counts;
      - the learners (remove asks first) and "Delete the class" (asks first).
  - **Checks:**
    - `backend/test/classes.test.js` (in-memory Firestore): only teachers create; joining by code with any case or spaces, once; never one's own class; a learner sees the teacher and their own progress but no classmates; assignments must exist; the report; leaving, removal, deleted accounts and deleting the class.
    - `frontend/test/classes_test.dart`: joining (wrong code message), leaving, the teacher's list, the report, picking assignments, remove and delete confirmations, both pages in three languages on a phone with large text.
    - **In the app with the live server:** the page loaded this account's classes (none, not a teacher), and a made-up code got "No class has this code." Nothing was written: creating a class needs a teacher mark in the real Firestore, so that path is covered by the tests only.
  - **Not yet:**
    - Per-card "struggling" and "skipped" counts for a class (Phase 3's events don't carry the learner's class).
    - Renaming a class in the app (the server supports it).
    - A pilot with a real teacher.

---

## Decisions to make

For each question, my recommendation comes first.

1. **Card insights consent:** off until the learner agrees (one calm question after the first lesson), or on with an easy opt-out? → **Decided 2026-11-28: ask once; respect the answer.**
2. **Generated practice:** offline with a spot-check only, or live later? → *Recommended: offline first; live only after Phase 0 and if the offline pass rate is high.*
3. **Browser compiler:** decided by the Phase 5 spike, by download size and phone compile time.
4. **Teacher view detail:** per-learner progress (who finished) or class aggregates only? → *Recommended: who finished an assignment, plus aggregates per card; no per-learner answers.*
5. **Under-18 learners:** start classroom mode with universities only, or plan parental consent for high schools? → *Recommended: universities first.*
6. **Leaderboard names:** it shows real names today. Show first names or nicknames, or let learners hide themselves?

## Not in scope (for now)
- Grading or ranking learners in classroom mode.
- Tracing full C (preprocessor macros, unions in traces, variadic functions, threads).
- A native mobile app.
- Chat between learners.
