# KodLearn Accessibility Plan

**Goal:** make KodLearn comfortable for autistic learners, learners with ADHD and learners with hyperactivity, without making it worse for anyone else.

**Status:** Phases 0–7 done; Phase 8 built, user testing pending (2026-11-26) · **Last updated:** 2026-11-26

---

## Principles

1. **Opt-in settings, never diagnosis labels.** Presets are named for what they do ("Sakin Mod", "Odak Modu", "Adım Adım"), not for a condition. Nobody is asked about a diagnosis.
2. **Every feature is a switch.** Needs differ, even within the same diagnosis. A reward that motivates one learner overwhelms another. Presets are just bundles of switches, and every switch can be changed on its own.
3. **Follow the system first.** If the OS or browser says "reduce motion" or "high contrast", KodLearn obeys before the user touches any setting.
4. **Less and predictable beats more and surprising.**
5. **Test with real learners** before polishing (see Phase 8).

---

## Presets

| Preset | What it turns on |
|---|---|
| **Sakin Mod** (Calm) | No motion, no video/aurora/glow, quiet success instead of confetti, tips don't rotate, softer colors |
| **Odak Modu** (Focus) | Distraction-free editor, single "Sıradaki Adım" dashboard, current-line highlight, optional focus timer |
| **Adım Adım** (Step by step) | Problem checklists, one hint at a time, short and plain Koda replies, expected-output diff |

A learner can pick zero, one or several presets, then fine-tune.

---

## Settings model

Stored on the user doc as `users/{uid}.preferences`, and cached in the browser so the login page (before sign-in) can already respect it.

```jsonc
"preferences": {
  // Calm
  "reduceMotion": "system",      // "system" | "on" | "off"
  "calmVisuals": false,          // no video / aurora / glow, low-saturation palette
  "celebration": "full",         // "full" (confetti) | "quiet" (✓ message) | "off"; confetti stays default (decision 2)
  "rotateTips": false,           // calm default for everyone (decision 1)
  "textScale": 1.0,              // 1.0 | 1.15 | 1.3
  "lineSpacing": "normal",       // "normal" | "relaxed"
  "readingFont": false,

  // Focus
  "editorFocus": false,          // hide chat panel and navbar extras by default
  "simpleDashboard": false,      // single "Sıradaki Adım" card view
  "currentLineHighlight": false,
  "focusTimer": "off",           // "off" | "15-5" | "25-5"
  "movementReminder": false,

  // Clarity & Koda
  "kodaTone": "warm",            // "warm" | "plain"
  "kodaLength": "normal",        // "normal" | "short"
  "progressiveHints": false,     // one hint at a time
  "stepChecklists": false,
  "showToasts": false,           // "Son oturum" toast, non-error snackbars; errors always show (decision 1)

  // Pressure
  "showStreak": true,
  "restDays": false,             // one missed day per week doesn't break the streak
  "showLeaderboard": true,
  "hideMeFromLeaderboard": false,

  // Reading
  "readAloud": false
}
```

---

## Phases

Sizes: **S** = an afternoon, **M** = 1–2 days, **L** = 3+ days.

### Phase 0 — Foundation · M · ✅ done
Everything else plugs into this.

- `lib/state/preferences.dart`: `AppPreferences` (the model above, with defaults and `fromMap`/`toMap`) and a `ChangeNotifier` that listens to the user doc.
- `PreferencesScope` placed in `MaterialApp.router`'s `builder` next to `GlobalShortcuts`, so every page can read it.
- Browser cache with `shared_preferences`, used before sign-in and to avoid a flash of animation on load.
- Read `MediaQuery.disableAnimations` and `highContrast` for the "system" defaults.
- Apply `textScale` globally through `MediaQuery.textScaler` in the same builder.
- **New `/settings` page "Erişilebilirlik"**: preset cards at the top, grouped switches below. Changes apply immediately (no separate preview). Settings whose feature isn't built yet show "Yakında" and are disabled; presets still store them. Reachable from the dashboard header, the profile page and the Cmd+K palette.
- Also done early: `rotateTips` ("Sonraki ipucu" button) and `showToasts` ("Son oturum" toast), the two decision-1 defaults.
- **Firestore rules:** allow `preferences` on create and update and validate that it's a map. Extend the emulator test with preferences cases.
- **Backend:** none.

**Done when:** toggling a setting is saved, survives reload and sign-out/sign-in, and the rules test passes.

### Phase 1 — Sakin Mod (Calm) · M · ✅ done
Biggest effect for the least work. Most of the motion goes through one widget.

- `StaggeredChild` / `StaggeredFadeIn`: with reduced motion, jump straight to the end state (one change covers 8 files).
- `_fadePage` route transition: zero duration with reduced motion.
- `_LoginVideoBackground`, `_HeaderVideoBackground`: a frozen, softly blurred, darkened frame of the ink video (`assets/images/orange-ink-still.jpg`, 146 KB) when `calmVisuals` or reduced motion is on; the 58 MB video isn't downloaded. The same frame is the poster while the video loads.
- `_AuroraBackground`: paint one still frame.
- Dashboard header glow and other heavy shadows: softer when `calmVisuals` is on.
- `ConfettiBurst`: `celebration: quiet` shows a calm "✓ Doğru!" banner, `off` shows only the accuracy badge.
- Dashboard "Koda'dan İpucu": no rotation timer when `rotateTips` is off; a "sonraki ipucu" (next tip) button instead.
- Low-saturation palette (app-wide colour filter, 60% saturation); Lexend reading font, loaded on demand; relaxed line spacing.
- Also done: the accessibility and profile pages redesigned on the dashboard layout, sharing `widgets/kodlearn_page.dart`.

**Done when:** with Sakin Mod on, nothing on any page moves unless the user causes it.

### Phase 2 — Odak Modu (Focus) · L · ✅ done
- **Editor focus toggle:** hides the chat panel (slides away), accuracy badge and description. Koda stays one click away.
- ✅ **Current-line highlight:** on by default. Its band and the error-line band are both placed from the text engine's caret position, so they stay on the right line when scrolling (the old error band ignored padding and scrolling).
- ✅ **Task card open by default** (`taskCardOpen`), remembered when hidden; part of the Odak Modu preset.
- ✅ Built as planned (opt-in, decision 6): hideable Koda panel with an unread dot (asking for a hint reopens it), the "Sıradaki Adım" card with "Tüm problemleri göster", "Kaldığın yerden devam et" (shown for everyone), the focus timer (starts only on request, counts whole minutes, asks before a break) and the movement reminder (40 active minutes; 5 quiet minutes reset it).
- **"Sıradaki Adım" dashboard:** one large card showing the next unlocked, unsolved problem with a start button, plus a small link to the full list.
- **"Kaldığın yerden devam et"** (pick up where you left off): the most recent `editorSessions` doc (by `updatedAt`) shown on the dashboard. The data already exists.
- **Optional focus timer** (15/5 or 25/5): a small, calm countdown in the editor; the break screen suggests standing up; stopping it has no penalty.
- **Movement reminder** (hyperactivity): a gentle "kısa bir mola?" (short break?) after N minutes of continuous editing; can be dismissed or turned off.

**Done when:** a learner can open the app and start the right problem with one click, and the editor can show nothing but code and terminal.

### Phase 3 — Clarity · M · ✅ done
Benefits every learner, not just neurodivergent ones.

- **Exact expected output** shown in the editor (code block plus one example), not just the one-line summary. Needs the full description in `problems.dart`.
- **Explain the grade:** `/run` also returns the expected output and which grading check matched. The editor shows a line-by-line diff of expected and actual output, with plain wording: "Neredeyse! 2. satırda 1 fark var." (Almost! One difference on line 2.)
- **Predictable notifications:** every toast and snackbar appears in one spot and the same style; `showToasts` mutes non-essential ones. Onboarding never appears unexpectedly after the first visit.
- **No layout shift:** buttons don't move between states (for example, the "Temizle" (clear) button in the terminal header).

**Done when:** a wrong answer always shows *where* it is wrong.

### Phase 4 — Koda settings · M (mostly backend) · ✅ done
- `aiTutor.js`: `getFeedback`, `chat` and `getHint` take a `style` of `{ tone, length }`.
  - **plain:** literal sentences, no emoji or idioms, bullet points, one idea per line.
  - **short:** 2–3 sentences max.
- **Progressive hints:** `/hint` accepts the hints already given and returns the *next* level, from a gentle nudge toward the concrete line. The editor shows a "bir sonraki ipucu" (next hint) button.
- Frontend sends `style` from preferences with every Koda call.

**Done when:** the same buggy code gets visibly different, setting-appropriate replies (checked by hand on 5 sample problems).

Checked with real Gemini replies on problem 5: warm/normal stays encouraging (exclamations, emoji); plain/short gives two literal sentences; hints go 1 (no line, a question about the formula) → 2 (points at line 4) → 3 (says what's wrong on line 4, no code). Editing the code restarts a hint sequence at level 1.

### Phase 5 — Adım Adım problems · L (mostly content) · ✅ done
- Add `steps` (3–5 short steps) to each of the 30 problems in `problems.dart`, e.g. ① değişkenleri tanımla (declare the variables) → ② hesapla (calculate) → ③ "Cevre: 22" formatında yazdır (print in the "Cevre: 22" format).
- Checklist panel in the editor; the learner ticks steps (saved in `editorSessions/{problemId}.stepsDone`, already allowed by the rules).
- Progress bar inside the problem.
- Koda knows the current step and focuses hints on it.

**Content:** Claude drafts all steps in Turkish; Yusuf reviews them before they ship (decision 3).

Built: 110 reviewed steps in `docs/problem-steps.md` (the source; `frontend/tool/generate_problem_steps.dart` turns it into `lib/data/problem_steps.dart`). The checklist sits in the Görev card (CheckboxListTile, code in monospace, current step bold, "n/m adım" progress, badge in the collapsed header). Ticks are saved in the editor draft. The first unticked step goes to Koda with run feedback, chat and hints.

### Phase 6 — Lower the pressure · M · ✅ done
- `showStreak` / `showLeaderboard`: hide the cards (dashboard and profile).
- **Rest days:** `/streak` keeps the streak if exactly one day was missed and no rest day was used this week (`restDayWeekStart` on the user doc).
- **Hide me from the leaderboard:** the backend skips those users (over-fetch and filter).
- Kinder wording for wrong answers everywhere; no red "failure" styling for a normal wrong try.

**Done when:** a learner can use KodLearn with no streaks, rankings or countdowns visible.

Built: streak logic moved to `backend/src/services/streak.js` (tested); a rest day shows as a moon in the week row and is read from the saved setting on the server. Leaderboard opt-out in `services/leaderboard.js` (over-fetch, then filter). Compile/runtime setbacks, the comparison rows and low accuracy badges use amber/grey instead of red, with gentler wording ("Kod henüz derlenmiyor").

### Phase 7 — Input and reading · L · ✅ done
- **Screen readers:** wrap the 20 custom `GestureDetector` buttons in `Semantics` (or move to `FocusableActionDetector`) with Turkish labels; check heading order.
- **Keyboard:** every action reachable with Tab/Enter; visible focus ring; shortcuts for run (Cmd+Enter) and hint.
- **Bigger targets** (min 44×44) when `textScale` > 1.
- **Read aloud:** problem text and Koda replies through the browser's built-in speech synthesis with a `tr-TR` voice. Free and private. If the device has no Turkish voice, the button is hidden (decision 5).

**Done when:** the full loop (log in → pick problem → write code → run → read feedback) works with keyboard only and with a screen reader.

Built: `widgets/tap_target.dart` (KodTapTarget) replaces the 17 custom GestureDetector buttons — Tab-reachable, Enter/Space, a blue keyboard-only focus ring, button semantics with labels for icon-only buttons. In the code editor Esc moves focus on (Tab indents, so this removes the keyboard trap); Ctrl/⌘+Enter runs, Ctrl/⌘+Shift+Enter asks for a hint, shown in tooltips. Read aloud uses the browser's speech API through `services/speech*.dart` (JS interop, no package, a stub for tests); the speaker button sits on the task text and under Koda's messages and is hidden without a Turkish voice (macOS: Yelda). Not done: a full screen-reader walkthrough with VoiceOver — part of Phase 8 testing.

### Phase 8 — Onboarding question + user testing · S + ongoing · 🟡 built, testing pending
- Add a last onboarding step, "Nasıl çalışmayı seversin?" (How do you like to work?), with the three presets as optional chips and "Şimdilik geç" (skip for now). It must never feel like a diagnosis question.
- **User testing:** 3–5 learners from Yusuf's own contacts (decision 4). Short tasks, observe, ask what felt calm or stressful. Adjust defaults from what we learn.


Built: the welcome tour's fifth step, "Nasıl çalışmayı seversin?", offers the three presets as optional checkboxes that apply immediately (and undo on a second tap); it says plainly that these are not a diagnosis or label, and the skip button reads "Şimdilik geç". The tour's buttons wrap instead of overflowing at large text sizes. The session guide is `docs/user-testing-guide.md` (Turkish): ethics and privacy (never ask about a diagnosis, consent for recording, anonymous notes, test accounts), setup checklist, six tasks, the keyboard and VoiceOver walkthrough left from Phase 7, closing questions, a note template, and how to bring findings back.
---

## Order and dependencies

```
Phase 0 ─┬─> Phase 1 (Calm) ──> Phase 8 (onboarding + testing)
         ├─> Phase 2 (Focus)
         ├─> Phase 3 (Clarity) ──> Phase 5 (Steps)
         ├─> Phase 4 (Koda)    ──┘
         ├─> Phase 6 (Pressure)
         └─> Phase 7 (Input & reading)
```

Recommended order: **0 → 1 → 3 → 2 → 4 → 6 → 5 → 7 → 8**. Phase 8's user testing can start right after Phase 1 with a test build.

---

## Decisions (2026-11-26)

1. **Defaults:** motion follows the system setting. For everyone, tips don't rotate and non-essential toasts are off. Video, aurora and confetti stay on until the learner switches them off.
2. **Celebration:** confetti stays the default. "Quiet" and "off" are one switch away, and Sakin Mod sets "quiet".
3. **Step content:** Claude drafts the steps for all 30 problems; Yusuf reviews them.
4. **User testing:** Yusuf has contacts for 3–5 testers. Testing can start after Phase 1.
5. **Read aloud:** the browser's built-in voice; hide the button where no Turkish voice exists.
6. **Focus defaults (2026-11-26):** current-line highlight and the open task card are on for everyone. The single-card dashboard and the distraction-free editor stay opt-in (hiding Koda by default could stop new learners from finding it).
