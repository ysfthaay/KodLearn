import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../data/problems.dart';
import '../services/api.dart';
import '../state/preferences.dart';
import '../logic/focus_timer.dart';
import '../logic/hint_sequence.dart';
import '../widgets/confetti_burst.dart';
import '../widgets/focus_widgets.dart';
import '../widgets/editor_clarity.dart';
import '../widgets/notify.dart';
import '../widgets/read_aloud.dart';
import '../widgets/staggered_fade_in.dart';
import '../widgets/tap_target.dart';
import '../theme/kod_palette.dart';
import '../l10n/languages.dart';
import '../data/content_translation.dart';

class EditorPage extends StatefulWidget {
  const EditorPage({super.key});

  @override
  State<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends State<EditorPage> {
  // Custom controller paints the same text with token-level colors via
  // `buildTextSpan`. The TextField itself doesn't need to know.
  final _codeController = _CSyntaxController(text: starterCodeFor(null, greeting: 'Merhaba Dunya!'));

  /// Starter greetings per language, to recognise an untouched starter.
  static final Map<String, String> _greetings = {
    for (final (code, _) in kAppLanguages) code: lookupAppLocalizations(Locale(code)).starterGreeting,
  };

  /// Untouched starter code (any language, or plain hello world) becomes this
  /// problem's skeleton in the current language; anything typed stays.
  void _refreshStarter() {
    final id = _problem?['id'] as String?;
    if (isUntouchedStarter(_codeController.text, id, _greetings)) {
      final starter = starterCodeFor(id, greeting: context.l10n.starterGreeting, language: contentLanguage);
      if (_codeController.text != starter) _codeController.text = starter;
    }
  }

  final _chatController = TextEditingController();
  final _chatScrollController = ScrollController();
  final _terminalScrollController = ScrollController();

  // ── Line bands in the code area (current line + compile/hint error) ──
  // Positions come from the text engine itself (RenderEditable), so they
  // stay on the right line regardless of padding, font or scrolling.
  final _codeScrollController = ScrollController();
  final _codeFieldKey = GlobalKey();
  final _codeStackKey = GlobalKey();
  Rect? _cursorBand;
  Rect? _errorBand;
  bool _bandUpdateScheduled = false;
  final _terminalInputController = TextEditingController();
  final _terminalFocusNode = FocusNode();

  String _terminalOutput = '';
  bool _isRunning = false;
  int _accuracy = 0;
  bool _completed = false;
  bool _isChatLoading = false;
  Map<String, dynamic>? _problem;
  // "Adım adım problemler": ticked step indices, saved with the draft
  // (users/{uid}/editorSessions/{problemId}.stepsDone).
  Set<int> _stepsDone = {};
  List<Map<String, String>> _chatHistory = [];

  // ── Clarity (Phase 3): task text, run status, comparison ──
  String? _taskDescription;
  String? _expectedOutput;
  bool _taskLoading = false;
  bool _taskRequested = false;
  RunPhase _phase = RunPhase.idle;
  RunOutcome? _outcome;
  int _bottomTab = 0; // 0 = terminal, 1 = comparison

  // ── Odak Modu (Phase 2) ──
  // Koda's panel can be hidden; the editor opens with it hidden when
  // "Sade editör" is on. A dot on the navbar button marks new messages.
  bool _kodaHidden = false;
  bool _kodaHiddenInitialised = false;
  bool _kodaUnread = false;
  // Focus timer (starts only when the learner presses start) and the
  // movement reminder (counts minutes in which the code changed).
  final _focusTimer = FocusTimer();
  Timer? _focusTick;
  final _activity = ActivityTracker();
  Timer? _activityTimer;
  bool _codeChangedThisMinute = false;
  String _lastCodeText = '';

  // Bumped each time the user completes a problem in this session. Used as
  // the trigger key for the ConfettiBurst — incrementing replays the burst.
  int _confettiTrigger = 0;

  // ── İpucu (hint) state ──
  // `_errorLine` is 1-indexed; 0 means "no line to highlight". When > 0, an
  // overlay band is painted behind the code area at that line.
  bool _isHintLoading = false;
  // "İpuçları teker teker": the current 1 → 2 → 3 sequence.
  final _hints = HintSequence();
  // Whether the hint button currently reads "Sonraki İpucu"; editing the
  // code ends the sequence, so the label is refreshed when this flips.
  bool _hintButtonContinues = false;
  int _errorLine = 0;
  // Must match TextField fontSize * height in the code area. Keep them in
  // lock-step so the highlight band lines up exactly with the row glyphs.
  static const double _kCodeFontSize = 14.0;
  static const double _kCodeLineHeightFactor = 1.6;
  static const double _kCodeLineHeight = _kCodeFontSize * _kCodeLineHeightFactor;
  static const double _kCodePadding = 16.0;

  // Every line the user typed into the terminal during the current run.
  // Replayed as stdin when the run is graded, so programs that use scanf are
  // graded on the same input the user actually gave them.
  final List<String> _stdinLog = [];

  WebSocketChannel? _channel;
  StreamSubscription? _subscription;

  // ── Session persistence ──
  // Per-problem document at users/{uid}/editorSessions/{problemId}.
  // Stores `code` (latest text) + `updatedAt` (server timestamp). On mount we
  // read it back, restore the code, and toast the user with the timestamp.
  DocumentReference<Map<String, dynamic>>? _sessionRef;
  Timer? _autoSaveTimer;
  bool _sessionInitialised = false;

  static Color get bg => kod.bg;
  static Color get accentColor => kod.accent;
  static Color get textColor => kod.ink;
  static Color get subtitleColor => kod.inkMuted;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The problem id lives in the URL (/editor?id=5) so a page refresh or a
    // shared link still opens the right problem.
    final id = GoRouterState.of(context).uri.queryParameters['id'];
    _problem = findProblemById(id)?.toMap();
    _refreshStarter();
    // Kick off the session restore exactly once, after _problem is known.
    if (!_sessionInitialised && _problem != null) {
      _sessionInitialised = true;
      _initSession();
    }
    // "Sade editör": open with Koda's panel hidden (once; then it's the
    // learner's toggle).
    if (!_kodaHiddenInitialised) {
      _kodaHiddenInitialised = true;
      _kodaHidden = PreferencesScope.of(context).editorFocus;
    }
    if (!_taskRequested && _problem != null) {
      _taskRequested = true;
      _loadTask();
    }
  }

  // ───────────────────────────────────────────────────────────────────────────
  // Line bands
  // ───────────────────────────────────────────────────────────────────────────

  /// Recomputes the band rectangles after the next layout. Cheap; only
  /// rebuilds when a band actually moved.
  void _scheduleBandUpdate() {
    if (_bandUpdateScheduled) return;
    _bandUpdateScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bandUpdateScheduled = false;
      if (!mounted) return;
      final cursorLine = appPreferences.prefs.currentLineHighlight ? _cursorLineNumber() : 0;
      final cursor = _bandFor(cursorLine);
      final error = _bandFor(_errorLine);
      if (cursor != _cursorBand || error != _errorBand) {
        setState(() {
          _cursorBand = cursor;
          _errorBand = error;
        });
      }
    });
  }

  /// 1-based line of the caret, or 0 when there is no caret.
  int _cursorLineNumber() {
    final offset = _codeController.selection.baseOffset;
    if (offset < 0) return 0;
    final text = _codeController.text;
    return '\n'.allMatches(text.substring(0, offset.clamp(0, text.length))).length + 1;
  }

  /// Where 1-based [line] is drawn, in the code-area Stack's coordinates
  /// (already scrolled), or null if there is no such line.
  Rect? _bandFor(int line) {
    if (line <= 0) return null;
    final stack = _codeStackKey.currentContext?.findRenderObject() as RenderBox?;
    final editable = _findEditable(_codeFieldKey.currentContext?.findRenderObject());
    if (stack == null || editable == null || !stack.hasSize || !editable.hasSize) return null;
    final text = _codeController.text;
    var start = 0;
    for (var l = 1; l < line; l++) {
      final next = text.indexOf('\n', start);
      if (next < 0) return null; // line beyond the end of the code
      start = next + 1;
    }
    final caret = editable.getLocalRectForCaret(TextPosition(offset: start));
    final centre = stack.globalToLocal(editable.localToGlobal(caret.center)).dy;
    return Rect.fromLTWH(0, centre - _kCodeLineHeight / 2, stack.size.width, _kCodeLineHeight);
  }

  static RenderEditable? _findEditable(RenderObject? node) {
    if (node == null) return null;
    if (node is RenderEditable) return node;
    RenderEditable? found;
    node.visitChildren((child) => found ??= _findEditable(child));
    return found;
  }

  // ───────────────────────────────────────────────────────────────────────────
  // Step checklist
  // ───────────────────────────────────────────────────────────────────────────

  List<String>? get _steps {
    final id = _problem?['id'] as String?;
    return id == null ? null : problemSteps(id);
  }

  /// The first unticked step — sent to Koda so it helps with that step.
  String? _currentStep() {
    final steps = _steps;
    if (steps == null || !appPreferences.prefs.stepChecklists) return null;
    for (var i = 0; i < steps.length; i++) {
      if (!_stepsDone.contains(i)) return steps[i].replaceAll('`', '');
    }
    return null;
  }

  void _toggleStep(int index) {
    setState(() {
      if (!_stepsDone.remove(index)) _stepsDone.add(index);
    });
    final ref = _sessionRef;
    if (ref == null) return;
    ref.set({'stepsDone': (_stepsDone.toList()..sort())}, SetOptions(merge: true)).catchError(
      (Object e) => debugPrint('Adımlar kaydedilemedi: $e'),
    );
  }

  // ── Keyboard (accessibility Phase 7) ──
  // Ctrl/⌘ + Enter runs; Ctrl/⌘ + Shift + Enter asks Koda for a hint.
  Map<ShortcutActivator, VoidCallback> get _pageShortcuts => {
        const SingleActivator(LogicalKeyboardKey.enter, control: true): _runShortcut,
        const SingleActivator(LogicalKeyboardKey.enter, meta: true): _runShortcut,
        const SingleActivator(LogicalKeyboardKey.enter, control: true, shift: true): _hintShortcut,
        const SingleActivator(LogicalKeyboardKey.enter, meta: true, shift: true): _hintShortcut,
      };

  void _runShortcut() {
    if (!_isRunning) _connectAndRun();
  }

  void _hintShortcut() {
    if (!_isHintLoading) _fetchHint();
  }

  /// "⌘" on Apple devices, "Ctrl" elsewhere — for tooltips and hints.
  String get _shortcutModifier =>
      defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.iOS ? '⌘' : 'Ctrl';

  /// The Görev card, above the code ([side] false) or as its own column.
  Widget _taskCard({required bool side}) {
    return TaskCard(
      side: side,
      description: _taskDescription,
      expectedOutput: _expectedOutput,
      fallbackSummary: _problemDescription(),
      loading: _taskLoading,
      // Remembered as a setting (Odak Modu default: open).
      expanded: PreferencesScope.of(context).taskCardOpen,
      onToggle: () => appPreferences.set('taskCardOpen', !appPreferences.prefs.taskCardOpen),
      steps: PreferencesScope.of(context).stepChecklists ? _steps : null,
      stepsDone: _stepsDone,
      onToggleStep: _toggleStep,
      // On top: about a quarter of the window at most; the rest scrolls.
      maxBodyHeight: (MediaQuery.sizeOf(context).height * 0.26).clamp(96.0, 260.0),
    );
  }

  // Full task text + exact expected output from the backend catalog.
  Future<void> _loadTask() async {
    setState(() => _taskLoading = true);
    try {
      final response = await http.get(apiUri('/problem/${_problem!['id']}'), headers: await authHeaders());
      if (response.statusCode != 200) throw 'HTTP ${response.statusCode}';
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      if (!mounted) return;
      setState(() {
        _taskDescription = data['description'] as String?;
        _expectedOutput = data['expectedOutput'] as String?;
      });
    } catch (e) {
      debugPrint('Görev yüklenemedi: $e');
    } finally {
      if (mounted) setState(() => _taskLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    _codeController.addListener(_scheduleBandUpdate);
    _codeScrollController.addListener(_scheduleBandUpdate);

    _lastCodeText = _codeController.text;
    _codeController.addListener(_noteCodeChange);
    _focusTimer.addListener(_onFocusTimerChanged);
    _focusTick = Timer.periodic(const Duration(seconds: 15), (_) => _tickFocusTimer());
    _activityTimer = Timer.periodic(const Duration(minutes: 1), (_) => _tickActivity());
  }

  // ───────────────────────────────────────────────────────────────────────────
  // Odak Modu: Koda panel, focus timer, movement reminder
  // ───────────────────────────────────────────────────────────────────────────

  void _setKodaHidden(bool hidden) {
    setState(() {
      _kodaHidden = hidden;
      if (!hidden) _kodaUnread = false;
    });
  }

  void _noteCodeChange() {
    if (_codeController.text != _lastCodeText) {
      _lastCodeText = _codeController.text;
      _codeChangedThisMinute = true;
      _refreshHintButton();
    }
  }

  void _refreshHintButton() {
    final continues = appPreferences.prefs.progressiveHints && _hints.canContinue(_codeController.text);
    if (continues != _hintButtonContinues && mounted) {
      setState(() => _hintButtonContinues = continues);
    }
  }

  void _onFocusTimerChanged() {
    if (mounted) setState(() {});
  }

  void _tickFocusTimer() {
    final phase = _focusTimer.phase;
    if (phase == FocusPhase.idle || phase == FocusPhase.workDone) return;
    final finished = _focusTimer.tick();
    if (!mounted) return;
    if (finished == FocusPhase.work) {
      _showBreakDialog();
    } else if (finished == FocusPhase.rest) {
      showMessage(context, context.l10n.breakOver, kind: MessageKind.success);
    }
  }

  void _tickActivity() {
    final changed = _codeChangedThisMinute;
    _codeChangedThisMinute = false;
    // Off, or the focus timer is already pacing breaks: nothing to do.
    if (!appPreferences.prefs.movementReminder || _focusTimer.phase != FocusPhase.idle) {
      _activity.reset();
      return;
    }
    if (_activity.minute(wasActive: changed) && mounted) {
      // The learner turned this reminder on, so it shows even when info
      // messages are muted.
      showMessage(
        context,
        context.l10n.movementReminder(_activity.remindAfterMinutes),
        kind: MessageKind.success,
      );
    }
  }

  void _onFocusTimerAction(String action) {
    switch (action) {
      case 'start':
        _focusTimer.configure(appPreferences.prefs.focusTimer);
        _focusTimer.startWork();
      case 'pause':
        _focusTimer.pause();
      case 'resume':
        _focusTimer.resume();
      case 'rest':
        _focusTimer.startRest();
      case 'stop':
        _focusTimer.stop();
    }
  }

  Future<void> _showBreakDialog() async {
    final takeBreak = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: kod.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        icon: Icon(Icons.self_improvement_rounded, color: accentColor, size: 36),
        title: Text(context.l10n.timerBreakTime),
        content: Text(
          context.l10n.breakDialogBody(_focusTimer.workMinutes, _focusTimer.restMinutes),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(context.l10n.notNow)),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: accentColor),
            child: Text(context.l10n.startBreak),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (takeBreak == true) {
      _focusTimer.startRest();
    } else if (takeBreak == false) {
      _focusTimer.stop();
    }
    // Dismissed without choosing: stays at "Mola zamanı" in the chip.
  }

  @override
  void dispose() {
    _focusTick?.cancel();
    _activityTimer?.cancel();
    _focusTimer.dispose();
    _codeController.removeListener(_noteCodeChange);
    _codeController.removeListener(_scheduleBandUpdate);
    _codeScrollController.dispose();
    _autoSaveTimer?.cancel();
    // Best-effort final save when leaving the page. Fire-and-forget; we don't
    // await because dispose is sync. The Firestore client batches and ships.
    _saveSession();
    _subscription?.cancel();
    _channel?.sink.close();
    _terminalFocusNode.dispose();
    super.dispose();
  }

  // ───────────────────────────────────────────────────────────────────────────
  // Session persistence
  // ───────────────────────────────────────────────────────────────────────────

  Future<void> _initSession() async {
    final user = FirebaseAuth.instance.currentUser;
    final pid = _problem?['id'] as String?;
    if (user == null || pid == null) return;

    _sessionRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('editorSessions')
        .doc(pid);

    try {
      final snap = await _sessionRef!.get();
      if (snap.exists && mounted) {
        final data = snap.data();
        final savedCode = data?['code'] as String?;
        final savedSteps = data?['stepsDone'];
        if (savedSteps is List) {
          setState(() => _stepsDone = savedSteps.whereType<num>().map((n) => n.toInt()).toSet());
        }
        final ts = data?['updatedAt'] as Timestamp?;

        // Restore code only if there is meaningful saved content.
        if (savedCode != null && savedCode.trim().isNotEmpty) {
          _codeController.text = savedCode;
          // A saved but untouched starter (e.g. hello world from before the
          // templates, or another language's) becomes today's template.
          _refreshStarter();
        }

        // "Son oturum" toast: only if the learner wants info messages
        // (off by default — a surprise pop-up on every open).
        if (ts != null && appPreferences.prefs.showToasts) {
          // Schedule the snackbar for after the first frame so the Scaffold
          // is mounted and ScaffoldMessenger can find it.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _showWelcomeBack(ts.toDate());
          });
        }
      }
    } catch (e) {
      debugPrint('Session restore failed: $e');
    }

    // Autosave every 30s while the editor is open.
    _autoSaveTimer?.cancel();
    _autoSaveTimer =
        Timer.periodic(const Duration(seconds: 30), (_) => _saveSession());
  }

  Future<void> _saveSession() async {
    final ref = _sessionRef;
    if (ref == null) return;
    try {
      await ref.set({
        'code': _codeController.text,
        'updatedAt': FieldValue.serverTimestamp(),
        'problemTitle': _problem?['title'],
      }, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Session save failed: $e');
    }
  }

  // "26 Kas 2026 14:30" / "Nov 26, 2026 14:30", in the app's language.
  String _formatDate(DateTime d) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    return '${DateFormat.yMMMd(locale).format(d)}, ${DateFormat.Hm(locale).format(d)}';
  }

  void _showWelcomeBack(DateTime when) {
    showMessage(context, context.l10n.sessionRestored(_formatDate(when)));
  }

  String _problemDescription() => (_problem?['summary'] as String?) ?? '';

  Future<void> _connectAndRun() async {
    _subscription?.cancel();
    _channel?.sink.close();

    // Snapshot the code at run-time so the user's progress is persisted even
    // if they close the tab before the autosave timer fires.
    _saveSession();

    setState(() {
      _terminalOutput = '';
      _isRunning = true;
      _accuracy = 0;
      _completed = false;
      _errorLine = 0; // stale highlight from previous hint no longer relevant
      _phase = RunPhase.running;
      _outcome = null;
    });
    _stdinLog.clear();

    _channel = WebSocketChannel.connect(kRunSocketUri);

    _subscription = _channel!.stream.listen(
      (message) {
        final data = jsonDecode(message);
        final type = data['type'];

        if (type == 'output') {
          setState(() {
            _terminalOutput += data['data'];
          });
          _scrollTerminalToBottom();
          // Çıktı geldiğinde terminale odaklan ki kullanıcı hemen yazabilsin
          _terminalFocusNode.requestFocus();
        } else if (type == 'error') {
          final chunk = data['data'] as String;
          setState(() {
            _terminalOutput += chunk;
            // Compile errors look like `.../foo.c:7:13: error: ...`. Pull the
            // first :LINE:COL: triple we see and pin _errorLine. Now that the
            // backend's setvbuf shim stays on one line, this number matches
            // the editor's line numbers directly.
            if (_errorLine == 0) {
              final m = RegExp(r':(\d+):\d+:').firstMatch(_terminalOutput);
              final parsed = m == null ? 0 : int.tryParse(m.group(1)!) ?? 0;
              if (parsed > 0) _errorLine = parsed;
            }
          });
          _scrollTerminalToBottom();
        } else if (type == 'started') {
          setState(() => _terminalOutput = '');
        } else if (type == 'done') {
          setState(() {
            _isRunning = false;
            _phase = RunPhase.grading;
          });
          _scrollTerminalToBottom();
          // Always grade — "your program printed nothing" is an answer too.
          _getAiFeedback();
        }
      },
      onError: (e) {
        setState(() {
          _terminalOutput += '\n${context.l10n.connectionErrorDetail('$e')}';
          _isRunning = false;
          _phase = RunPhase.gradeFailed;
        });
      },
      onDone: () {
        setState(() => _isRunning = false);
      },
    );

    final token = await FirebaseAuth.instance.currentUser?.getIdToken();
    _channel?.sink.add(jsonEncode({
      'type': 'run',
      'code': _codeController.text,
      'token': token,
      'lang': contentLanguage,
    }));
  }

  void _sendTerminalInput(String input) {
    if (_channel != null && _isRunning) {
      setState(() {
        // Kullanıcının yazdığını terminale kendimiz ekliyoruz ki ekranda kalsın
        _terminalOutput += '$input\n';
      });
      _stdinLog.add('$input\n');
      _channel!.sink.add(jsonEncode({
        'type': 'input',
        'data': '$input\n', // Backend genelde enter (\n) karakterini bekler
      }));
      _terminalInputController.clear();
      _scrollTerminalToBottom();
      
      // Tekrar focus istiyoruz ki arka arkaya input girebilsin
      _terminalFocusNode.requestFocus();
    }
  }

  Future<void> _getAiFeedback() async {
    try {
      final response = await http.post(
        apiUri('/run'),
        headers: await authHeaders(),
        body: jsonEncode({
          'code': _codeController.text,
          'problemId': _problem?['id'],
          'stdin': _stdinLog.join(),
          'step': _currentStep(),
          'style': appPreferences.prefs.kodaStyle,
        }),
      );
      if (response.statusCode != 200) {
        throw 'HTTP ${response.statusCode}';
      }
      final data = jsonDecode(response.body);
      final feedback = (data['feedback'] as String?) ?? '';
      final accuracy = (data['accuracy'] as num?)?.toInt() ?? 0;
      if (!mounted) return;

      final wasCompleted = _completed;
      setState(() {
        _accuracy = accuracy;
        _completed = accuracy >= 90;
        _outcome = RunOutcome.fromResponse(data as Map<String, dynamic>);
        _expectedOutput ??= _outcome!.expectedOutput;
        _phase = RunPhase.graded;
        if (!wasCompleted && _completed) {
          // Flipped to "completed" — fire the celebration.
          _confettiTrigger++;
        }
        if (feedback.isNotEmpty) {
          _chatHistory.add({'role': 'assistant', 'content': feedback});
          if (_kodaHidden) _kodaUnread = true;
        }
      });
      _scrollChatToBottom();
    } catch (e) {
      debugPrint('AI feedback hatası: $e');
      if (!mounted) return;
      setState(() {
        _phase = RunPhase.gradeFailed;
        _chatHistory.add({
          'role': 'assistant',
          'content': context.l10n.statusGradeFailed,
        });
      });
      _scrollChatToBottom();
    }
  }

  // ── İpucu Al (Get Hint) — Gemini structured-output call ──
  // Hits /api/code/hint, expects {success, errorLine, hint}. The hint is
  // pushed into the chat panel with a `hint` role so it renders distinctly,
  // and `errorLine` is parked in state so the editor paints the band.
  Future<void> _fetchHint() async {
    if (_isHintLoading) return;
    // The hint appears in Koda's panel, so asking for one opens it.
    if (_kodaHidden) _setKodaHidden(false);
    setState(() {
      _isHintLoading = true;
    });
    final code = _codeController.text;
    final progressive = appPreferences.prefs.progressiveHints;
    final level = progressive ? _hints.nextLevel(code) : null;
    try {
      final response = await http.post(
        apiUri('/hint'),
        headers: await authHeaders(),
        body: jsonEncode({
          'code': code,
          'problemId': _problem?['id'],
          'style': appPreferences.prefs.kodaStyle,
          if (level != null) 'level': level,
          if (level != null) 'previousHints': _hints.previousFor(level),
          'step': _currentStep(),
        }),
      );
      if (response.statusCode != 200) {
        throw 'HTTP ${response.statusCode}';
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final success = (data['success'] as bool?) ?? false;
      final errorLine = (data['errorLine'] as num?)?.toInt() ?? 0;
      final hint = (data['hint'] as String?) ?? '';

      final hasMore = data['hasMore'] == true;

      if (!mounted) return;
      setState(() {
        _errorLine = errorLine;
        if (hint.isNotEmpty) {
          if (level != null) _hints.record(code: code, level: level, hint: hint, hasMore: hasMore);
          _chatHistory.add({
            'role': 'hint',
            'content': success ? '✅ $hint' : hint,
            if (level != null) 'level': '$level',
          });
        }
      });
      _refreshHintButton();
      _scrollChatToBottom();
    } catch (e) {
      debugPrint('Hint hatası: $e');
      if (!mounted) return;
      showMessage(context, context.l10n.hintFailed, kind: MessageKind.error);
    } finally {
      if (mounted) setState(() => _isHintLoading = false);
    }
  }

  Future<void> _sendMessage() async {
    final message = _chatController.text.trim();
    if (message.isEmpty || _isChatLoading) return;

    // History sent to Koda is everything *before* this message.
    final history = List<Map<String, String>>.of(_chatHistory);
    setState(() {
      _chatHistory.add({'role': 'user', 'content': message});
      _chatController.clear();
      _isChatLoading = true;
    });
    _scrollChatToBottom();

    try {
      final response = await http.post(
        apiUri('/chat'),
        headers: await authHeaders(),
        body: jsonEncode({
          'message': message,
          'problemId': _problem?['id'],
          'chatHistory': history,
          'step': _currentStep(),
          'style': appPreferences.prefs.kodaStyle,
        }),
      );
      if (response.statusCode != 200) {
        throw 'HTTP ${response.statusCode}';
      }
      final data = jsonDecode(response.body);
      if (!mounted) return;
      setState(() {
        _chatHistory.add({'role': 'assistant', 'content': data['response'] ?? ''});
      });
      _scrollChatToBottom();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _chatHistory.add({'role': 'assistant', 'content': context.l10n.connectionErrorDetail('$e')});
      });
    } finally {
      if (mounted) setState(() => _isChatLoading = false);
    }
  }

  void _scrollTerminalToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_terminalScrollController.hasClients) {
        _terminalScrollController.animateTo(
          _terminalScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _scrollChatToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_chatScrollController.hasClients) {
        _chatScrollController.animateTo(
          _chatScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Color _accuracyColor() {
    if (_accuracy >= 90) return const Color(0xFF10B981);
    if (_accuracy >= 50) return accentColor;
    // A low score is a normal step, not an alarm: neutral grey, not red.
    return const Color(0xFF6B7280);
  }

  @override
  Widget build(BuildContext context) {
    // Error line, highlight setting or layout may have changed: re-place
    // the line bands after this frame (no-op if nothing moved).
    _scheduleBandUpdate();
    // Wide screens: the task gets its own column between the code and Koda,
    // so the code and terminal keep the full height.
    final sideTask = _problem != null && MediaQuery.sizeOf(context).width >= 1100;
    return CallbackShortcuts(
      bindings: _pageShortcuts,
      child: Focus(
        autofocus: true,
        child: Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          Column(
        children: [
          // Navbar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            decoration: BoxDecoration(
              color: kod.surface.withValues(alpha: 0.7),
              border: Border(bottom: BorderSide(color: accentColor.withOpacity(0.12), width: 1.5)),
              boxShadow: [BoxShadow(color: accentColor.withOpacity(0.06), blurRadius: 20, offset: const Offset(0, 4))],
            ),
            // Navbar items cascade in on a fast interval so they're settled
            // by the time the main code/chat area finishes its own stagger.
            child: StaggeredGroup(
              interval: const Duration(milliseconds: 55),
              itemDuration: const Duration(milliseconds: 420),
              slideOffset: 10,
              child: Row(
              children: [
                StaggeredChild(
                  index: 0,
                  child: KodTapTarget(
                  label: context.l10n.backToDashboard,
                  onTap: () {
                    _channel?.sink.add(jsonEncode({'type': 'kill'}));
                    context.go('/dashboard');
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: accentColor.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: accentColor.withOpacity(0.2)),
                    ),
                    child: Icon(Icons.arrow_back_rounded, color: accentColor, size: 18),
                  ),
                ),
                ),
                const SizedBox(width: 14),
                StaggeredChild(
                  index: 1,
                  child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.black, Color.fromARGB(255, 175, 76, 0), Colors.white],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.code_rounded, color: Colors.white, size: 16),
                ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StaggeredChild(
                    index: 2,
                    child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_problem?['title'] ?? context.l10n.codeEditorTitle,
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: textColor)),
                      if (_problemDescription().isNotEmpty)
                        Text(_problemDescription(),
                            style: TextStyle(fontSize: 11, color: subtitleColor),
                            overflow: TextOverflow.ellipsis),
                    ],
                  ),
                  ),
                ),
                if (_accuracy > 0) ...[
                  StaggeredChild(
                    index: 3,
                    child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _accuracyColor().withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: _accuracyColor().withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        if (_completed) const Icon(Icons.check_circle_rounded, size: 14, color: Color(0xFF10B981)),
                        if (_completed) const SizedBox(width: 4),
                        Text(context.l10n.percent(_accuracy),
                            style: TextStyle(color: _accuracyColor(), fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                  ),
                  ),
                  const SizedBox(width: 10),
                ],
                // Odak Modu: focus timer (when chosen in settings) and the
                // way back to Koda while its panel is hidden.
                if (PreferencesScope.of(context).focusTimer != 'off') ...[
                  FocusTimerChip(
                    timer: FocusTimerView(
                      phase: _focusTimer.phase.name,
                      paused: _focusTimer.paused,
                      minutesLeft: _focusTimer.minutesLeft,
                      workMinutes: _focusTimer.phase == FocusPhase.idle
                          ? int.parse(PreferencesScope.of(context).focusTimer.split('-').first)
                          : _focusTimer.workMinutes,
                      restMinutes: _focusTimer.restMinutes,
                    ),
                    onAction: _onFocusTimerAction,
                  ),
                  const SizedBox(width: 10),
                ],
                if (_kodaHidden) ...[
                  KodaToggleButton(unread: _kodaUnread, onTap: () => _setKodaHidden(false)),
                  const SizedBox(width: 10),
                ],
                // Secondary action — Get Hint. Distinct from "Çalıştır"
                // visually (outlined accent, lightbulb icon).
                StaggeredChild(
                  index: 4,
                  child: Tooltip(
                  message: context.l10n.hintTooltip(_shortcutModifier),
                  child: KodTapTarget(
                  onTap: _isHintLoading ? null : _fetchHint,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: accentColor.withOpacity(_isHintLoading ? 0.06 : 0.10),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: accentColor.withOpacity(_isHintLoading ? 0.25 : 0.5),
                        width: 1.4,
                      ),
                    ),
                    child: Row(
                      children: [
                        _isHintLoading
                            ? SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                    color: accentColor, strokeWidth: 2),
                              )
                            : Icon(Icons.lightbulb_rounded,
                                color: accentColor, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          // Continuing a sequence says so, with the level.
                          _hintButtonContinues
                              ? context.l10n.nextHintButton(_hints.level + 1, HintSequence.maxLevel)
                              : context.l10n.getHint,
                          style: TextStyle(
                            color: accentColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                )),
                ),
                const SizedBox(width: 10),
                StaggeredChild(
                  index: 5,
                  child: Tooltip(
                  message: context.l10n.runTooltip(_shortcutModifier),
                  child: KodTapTarget(
                  onTap: _isRunning ? null : _connectAndRun,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: _isRunning
                          ? null
                          : const LinearGradient(
                              colors: [Colors.black, Color.fromARGB(255, 175, 76, 0),Colors.white],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                      color: _isRunning ? Colors.grey.withOpacity(0.3) : null,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: _isRunning
                          ? []
                          : [BoxShadow(color: accentColor.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))],
                    ),
                    child: Row(
                      children: [
                        _isRunning
                            ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                            : const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 16),
                        const SizedBox(width: 6),
                        Text(_isRunning ? context.l10n.running : context.l10n.run,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
                      ],
                    ),
                  ),
                )),
                ),
              ],
            ),
            ),
          ),

          // Always present (never appears/disappears, so nothing below it
          // moves): what just happened, in one sentence.
          RunStatusBar(
            phase: _phase,
            outcome: _outcome,
            hasProblem: _problem != null,
            errorLine: _errorLine,
            onShowComparison: () => setState(() => _bottomTab = 1),
            onShowTerminal: () => setState(() => _bottomTab = 0),
          ),

          Expanded(
            // Main row staggers in slightly behind the navbar — first the
            // code editor (the eye lands there), then the chat panel.
            child: StaggeredGroup(
              startDelay: const Duration(milliseconds: 260),
              interval: const Duration(milliseconds: 110),
              slideOffset: 18,
              child: Row(
              children: [
                // Code editor + terminal
                Expanded(
                  flex: 2,
                  child: StaggeredChild(
                    index: 0,
                    child: Column(
                    children: [
                    // Narrower screens: the task card sits above the code.
                    if (_problem != null && !sideTask)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                        child: _taskCard(side: false),
                      ),
                    Expanded(
                    child: Container(
                    margin: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.08), width: 1.5),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 30, offset: const Offset(0, 10))],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      // The terminal takes ~30% of the editor box (120–300 px):
                      // enough for typical output, and the code always keeps
                      // the rest — instead of a fixed 200 px that could leave
                      // the code no room at all.
                      child: LayoutBuilder(builder: (context, editorBox) {
                        final terminalHeight = (editorBox.maxHeight * 0.30).clamp(120.0, 300.0);
                        return Column(
                        children: [
                          // macOS header
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.04),
                              border: const Border(bottom: BorderSide(color: Color(0xFF2A2A2A))),
                            ),
                            child: Row(
                              children: [
                                Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xFFFF5F57), shape: BoxShape.circle)),
                                const SizedBox(width: 6),
                                Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xFFFFBD2E), shape: BoxShape.circle)),
                                const SizedBox(width: 6),
                                Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xFF28C840), shape: BoxShape.circle)),
                                const SizedBox(width: 14),
                                Text('main.c', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12, fontFamily: 'monospace')),
                              ],
                            ),
                          ),

                          // Code area
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: const EdgeInsets.all(_kCodePadding),
                              // Stack lets us paint a horizontal band UNDER
                              // the TextField at the offending line. We need
                              // a stable, predictable line height — that's
                              // why _kCodeLineHeight is derived from the same
                              // fontSize × height used by the TextField.
                              child: Stack(
                                key: _codeStackKey,
                                children: [
                                  // Current line: a soft band + thin accent
                                  // edge (Odak Modu, on by default).
                                  if (_cursorBand != null && PreferencesScope.of(context).currentLineHighlight)
                                    Positioned.fromRect(
                                      rect: _cursorBand!,
                                      child: IgnorePointer(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white.withValues(alpha: 0.06),
                                            border: Border(
                                              left: BorderSide(color: accentColor.withValues(alpha: 0.8), width: 2),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  if (_errorBand != null)
                                    Positioned.fromRect(
                                      rect: _errorBand!,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFEF4444).withOpacity(0.18),
                                          border: const Border(
                                            left: BorderSide(
                                              color: Color(0xFFEF4444),
                                              width: 3,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  Semantics(
                                    label: context.l10n.codeEditorLabel,
                                    hint: context.l10n.codeEditorHint(_shortcutModifier),
                                    child: CallbackShortcuts(
                                    bindings: {
                                      ..._pageShortcuts,
                                      // Tab indents, so Esc is the way out of the
                                      // editor (no keyboard trap): focus moves on.
                                      const SingleActivator(LogicalKeyboardKey.escape): () =>
                                          FocusScope.of(context).nextFocus(),
                                      const SingleActivator(LogicalKeyboardKey.tab): () {
                                        final text = _codeController.text;
                                        final selection = _codeController.selection;
                                        final newText = text.replaceRange(selection.start, selection.end, '    ');
                                        _codeController.value = TextEditingValue(
                                          text: newText,
                                          selection: TextSelection.collapsed(offset: selection.start + 4),
                                        );
                                      },
                                    },
                                    child: TextField(
                                      key: _codeFieldKey,
                                      controller: _codeController,
                                      scrollController: _codeScrollController,
                                      maxLines: null,
                                      expands: true,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontFamily: 'monospace',
                                        fontSize: _kCodeFontSize,
                                        height: _kCodeLineHeightFactor,
                                      ),
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: context.l10n.codeEditorPlaceholder,
                                        hintStyle: TextStyle(color: Color(0xFF555555)),
                                      ),
                                    ),
                                  )),
                                ],
                              ),
                            ),
                          ),

                          // Terminal
                          Container(
                            height: terminalHeight,
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              border: const Border(top: BorderSide(color: Color(0xFF2A2A2A))),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Terminal header
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                  decoration: const BoxDecoration(
                                    border: Border(bottom: BorderSide(color: Color(0xFF2A2A2A))),
                                  ),
                                  child: Row(
                                    children: [
                                      PanelTab(
                                        icon: Icons.terminal_rounded,
                                        label: context.l10n.tabTerminal,
                                        selected: _bottomTab == 0,
                                        onTap: () => setState(() => _bottomTab = 0),
                                      ),
                                      const SizedBox(width: 4),
                                      PanelTab(
                                        icon: Icons.compare_arrows_rounded,
                                        label: context.l10n.tabCompare,
                                        selected: _bottomTab == 1,
                                        attention: _bottomTab != 1 &&
                                            _outcome != null &&
                                            !_outcome!.passed &&
                                            (_outcome!.diff?.hasDifferences ?? false),
                                        onTap: () => setState(() => _bottomTab = 1),
                                      ),
                                      const Spacer(),
                                      // Secondary "Çalıştır" — same action as
                                      // the navbar button, placed here so the
                                      // user doesn't have to scroll back up
                                      // after editing the code.
                                      _TerminalRunButton(
                                        isRunning: _isRunning,
                                        onTap: _isRunning ? null : _connectAndRun,
                                      ),
                                      const SizedBox(width: 10),
                                      // Always keeps its space so the run
                                      // button beside it never jumps.
                                      Visibility(
                                        visible: _bottomTab == 0 && !_isRunning && _terminalOutput.isNotEmpty,
                                        maintainSize: true,
                                        maintainAnimation: true,
                                        maintainState: true,
                                        child: TextButton(
                                          onPressed: () => setState(() => _terminalOutput = ''),
                                          style: TextButton.styleFrom(
                                            foregroundColor: const Color(0xFF888888),
                                            visualDensity: VisualDensity.compact,
                                            padding: const EdgeInsets.symmetric(horizontal: 6),
                                            minimumSize: Size.zero,
                                          ),
                                          child: Text(context.l10n.clear, style: TextStyle(fontSize: 11)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Terminal Output & Inline Input Area, or
                                // the comparison tab.
                                Expanded(
                                  child: _bottomTab == 1
                                      ? ComparisonView(expectedOutput: _expectedOutput, outcome: _outcome)
                                      : GestureDetector(
                                    // Terminal alanina tiklanirsa TextField'a odaklan
                                    onTap: () {
                                      if (_isRunning) _terminalFocusNode.requestFocus();
                                    },
                                    child: Container(
                                      color: Colors.transparent, // Tıklamaları yakalaması için
                                      width: double.infinity,
                                      child: SingleChildScrollView(
                                        controller: _terminalScrollController,
                                        padding: const EdgeInsets.all(16),
                                        child: _terminalOutput.isEmpty && !_isRunning
                                            ? RichText(
                                                text: TextSpan(
                                                  style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
                                                  children: [
                                                    TextSpan(text: '➜  ', style: TextStyle(color: const Color(0xFF10B981).withOpacity(0.7))),
                                                    TextSpan(text: context.l10n.terminalIdle, style: TextStyle(color: Color(0xFF555555))),
                                                  ],
                                                ),
                                              )
                                            : Builder(
                                                builder: (context) {
                                                  // Çıktıyı satırlara böl
                                                  List<String> lines = _terminalOutput.split('\n');
                                                  String lastLine = lines.isNotEmpty ? lines.last : '';
                                                  String prevLines = lines.length > 1 
                                                      ? lines.sublist(0, lines.length - 1).join('\n') + '\n' 
                                                      : '';

                                                  return Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      // Önceki satırların tümü normal Text olarak
                                                      if (prevLines.isNotEmpty)
                                                        Text(prevLines, style: const TextStyle(color: Colors.white, fontFamily: 'monospace', fontSize: 13, height: 1.5)),
                                                      
                                                      // En son satır (prompt kısmı) ve yanına TextField
                                                      if (_isRunning)
                                                        Row(
                                                          crossAxisAlignment: CrossAxisAlignment.center,
                                                          children: [
                                                            Text(lastLine, style: const TextStyle(color: Colors.white, fontFamily: 'monospace', fontSize: 13, height: 1.5)),
                                                            Expanded(
                                                              child: TextField(
                                                                controller: _terminalInputController,
                                                                focusNode: _terminalFocusNode,
                                                                style: const TextStyle(color: Colors.white, fontFamily: 'monospace', fontSize: 13, height: 1.5),
                                                                cursorColor: Colors.white,
                                                                cursorWidth: 2,
                                                                decoration: const InputDecoration(
                                                                  border: InputBorder.none,
                                                                  isDense: true,
                                                                  contentPadding: EdgeInsets.zero,
                                                                ),
                                                                onSubmitted: (val) {
                                                                  if (val.isNotEmpty) {
                                                                    _sendTerminalInput(val);
                                                                  }
                                                                },
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      else if (lastLine.isNotEmpty)
                                                        Text(lastLine, style: const TextStyle(color: Colors.white, fontFamily: 'monospace', fontSize: 13, height: 1.5)),
                                                    ],
                                                  );
                                                },
                                              ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                      }),
                    ),
                  ),
                    ),
                    ],
                    ),
                  ),
                ),

                // Task column (wide screens). Hidden, it's a slim tab.
                if (sideTask)
                  Padding(
                    padding: const EdgeInsets.only(top: 12, bottom: 12, right: 12),
                    child: SizedBox(
                      width: PreferencesScope.of(context).taskCardOpen ? 340 : 56,
                      child: _taskCard(side: true),
                    ),
                  ),

                // Chat panel — hidden in "Sade editör" until asked for.
                if (!_kodaHidden)
                StaggeredChild(
                  index: 1,
                  child: Container(
                  width: 320,
                  margin: const EdgeInsets.only(top: 12, right: 12, bottom: 12),
                  decoration: BoxDecoration(
                    color: kod.surface.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: accentColor.withOpacity(0.15), width: 1.5),
                    boxShadow: [BoxShadow(color: accentColor.withOpacity(0.08), blurRadius: 24, offset: const Offset(0, 8))],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: kod.surface.withValues(alpha: 0.8),
                            border: Border(bottom: BorderSide(color: accentColor.withOpacity(0.12))),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Colors.black, Color.fromARGB(255, 175, 76, 0),Colors.white],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Center(
                                  child: Text('K', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Koda', style: TextStyle(fontWeight: FontWeight.bold, color: textColor, fontSize: 14)),
                                  Text(context.l10n.kodaSubtitle, style: TextStyle(color: subtitleColor, fontSize: 11)),
                                ],
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF10B981).withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(context.l10n.online,
                                    style: TextStyle(color: Color(0xFF10B981), fontSize: 10, fontWeight: FontWeight.w600)),
                              ),
                              IconButton(
                                tooltip: context.l10n.kodaHide,
                                onPressed: () => _setKodaHidden(true),
                                icon: const Icon(Icons.keyboard_double_arrow_right_rounded, size: 20),
                                color: subtitleColor,
                                visualDensity: VisualDensity.compact,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: _chatHistory.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(color: accentColor.withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
                                        child: Icon(Icons.chat_bubble_outline_rounded, color: accentColor, size: 22),
                                      ),
                                      const SizedBox(height: 12),
                                      Text(context.l10n.kodaEmpty,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(color: subtitleColor, fontSize: 13)),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  controller: _chatScrollController,
                                  padding: const EdgeInsets.all(12),
                                  itemCount: _chatHistory.length + (_isChatLoading ? 1 : 0),
                                  itemBuilder: (context, index) {
                                    if (index == _chatHistory.length) {
                                      return Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Row(
                                          children: [
                                            Container(width: 6, height: 6, decoration: BoxDecoration(color: accentColor, shape: BoxShape.circle)),
                                            const SizedBox(width: 6),
                                            Text(context.l10n.kodaThinking, style: TextStyle(color: subtitleColor, fontSize: 12)),
                                          ],
                                        ),
                                      );
                                    }
                                    final msg = _chatHistory[index];
                                    final role = msg['role'];
                                    final isUser = role == 'user';
                                    final isHint = role == 'hint';
                                    final hintLevel = msg['level'];
                                    final showNextHint = isHint &&
                                        hintLevel != null &&
                                        index == _chatHistory.lastIndexWhere((m) => m['role'] == 'hint') &&
                                        _hints.canContinue(_codeController.text);
                                    return Align(
                                      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                        margin: EdgeInsets.only(bottom: 10),
                                        padding: EdgeInsets.all(12),
                                        constraints: BoxConstraints(maxWidth: 240),
                                        decoration: BoxDecoration(
                                          color: isUser
                                              ? accentColor
                                              : (isHint
                                                  ? kod.surfaceTint // warm hint cream
                                                  : kod.surface),
                                          borderRadius: BorderRadius.circular(14).copyWith(
                                            bottomRight: isUser ? Radius.circular(4) : null,
                                            bottomLeft: !isUser ? Radius.circular(4) : null,
                                          ),
                                          border: isUser
                                              ? null
                                              : Border.all(
                                                  color: accentColor
                                                      .withOpacity(isHint ? 0.45 : 0.15),
                                                  width: isHint ? 1.2 : 1.0,
                                                ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: kod.ink.withValues(alpha: 0.05),
                                              blurRadius: 8,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: isHint
                                            ? Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                    Icons.lightbulb_rounded,
                                                    color: accentColor,
                                                    size: 15,
                                                  ),
                                                  SizedBox(width: 8),
                                                  Flexible(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        if (hintLevel != null)
                                                          Padding(
                                                            padding: EdgeInsets.only(bottom: 4),
                                                            child: Text(
                                                              context.l10n.hintLevel(int.tryParse(hintLevel) ?? 0, HintSequence.maxLevel),
                                                              style: TextStyle(
                                                                color: accentColor,
                                                                fontSize: 11,
                                                                fontWeight: FontWeight.w700,
                                                              ),
                                                            ),
                                                          ),
                                                        Text(
                                                          msg['content'] ?? '',
                                                          style: TextStyle(
                                                            color: textColor,
                                                            fontSize: 13,
                                                            height: PreferencesScope.readingHeight(context, 1.5),
                                                          ),
                                                        ),
                                                        if (showNextHint)
                                                          Padding(
                                                            padding: const EdgeInsets.only(top: 6),
                                                            child: TextButton.icon(
                                                              onPressed: _isHintLoading ? null : _fetchHint,
                                                              icon: const Icon(Icons.lightbulb_outline_rounded, size: 16),
                                                              label: Text(context.l10n.nextHint),
                                                              style: TextButton.styleFrom(
                                                                foregroundColor: accentColor,
                                                                visualDensity: VisualDensity.compact,
                                                                padding: const EdgeInsets.symmetric(horizontal: 6),
                                                              ),
                                                            ),
                                                          ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              )
                                            : Text(
                                                msg['content'] ?? '',
                                                style: TextStyle(
                                                  color: isUser ? Colors.white : textColor,
                                                  fontSize: 13,
                                                  height: PreferencesScope.readingHeight(context, 1.5),
                                                ),
                                              ),
                                      ),
                                          if (!isUser)
                                            Padding(
                                              padding: const EdgeInsets.only(bottom: 6),
                                              child: ReadAloudButton(
                                                id: 'chat-$index',
                                                text: msg['content'] ?? '',
                                              ),
                                            ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: kod.surface.withValues(alpha: 0.8),
                            border: Border(top: BorderSide(color: accentColor.withOpacity(0.12))),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _chatController,
                                  style: TextStyle(fontSize: 13, color: textColor),
                                  decoration: InputDecoration(
                                    hintText: context.l10n.kodaInputHint,
                                    hintStyle: TextStyle(color: subtitleColor, fontSize: 13),
                                    filled: true,
                                    fillColor: bg,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(color: accentColor.withOpacity(0.2)),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(color: accentColor.withOpacity(0.2)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(color: accentColor, width: 1.5),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                  ),
                                  onSubmitted: (_) => _sendMessage(),
                                ),
                              ),
                              const SizedBox(width: 8),
                              KodTapTarget(
                                label: context.l10n.send,
                                onTap: _isChatLoading ? null : _sendMessage,
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [Colors.black, Color.fromARGB(255, 175, 76, 0),Colors.white],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(Icons.send_rounded, color: Colors.white, size: 16),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ),
              ],
            ),
            ),
          ),
        ],
      ),
          // Confetti overlay — fires on every transition into _completed.
          // Lives in its own Positioned.fill above the column so the burst
          // can spray across the entire viewport, including the chat panel.
          if (_confettiTrigger > 0 && PreferencesScope.celebrationOf(context) == 'full')
            Positioned.fill(
              child: ConfettiBurst(
                key: const ValueKey('confetti-overlay'),
                trigger: _confettiTrigger,
              ),
            ),
        ],
      ),
    ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Secondary "Çalıştır" pill that lives in the terminal header so the user
// can re-run after editing without scrolling back to the navbar. Same action
// as the primary run button; renders compact and shows running state.
// ─────────────────────────────────────────────────────────────────────────────
class _TerminalRunButton extends StatefulWidget {
  final bool isRunning;
  final VoidCallback? onTap;

  const _TerminalRunButton({required this.isRunning, required this.onTap});

  @override
  State<_TerminalRunButton> createState() => _TerminalRunButtonState();
}

class _TerminalRunButtonState extends State<_TerminalRunButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    const accent = Color(0xFFAF4C00);
    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) { if (enabled) setState(() => _hovered = true); },
      onExit: (_) => setState(() => _hovered = false),
      child: KodTapTarget(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            gradient: widget.isRunning
                ? null
                : const LinearGradient(
                    colors: [accent, Color(0xFFD65C00)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
            color: widget.isRunning ? const Color(0xFF333333) : null,
            borderRadius: BorderRadius.circular(8),
            boxShadow: widget.isRunning || !_hovered
                ? const []
                : [BoxShadow(color: accent.withOpacity(0.45), blurRadius: 10, offset: const Offset(0, 3))],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              widget.isRunning
                  ? const SizedBox(
                      width: 10,
                      height: 10,
                      child: CircularProgressIndicator(strokeWidth: 1.4, color: Colors.white),
                    )
                  : const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 13),
              const SizedBox(width: 5),
              Text(
                widget.isRunning ? context.l10n.runningShort : context.l10n.run,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// C syntax-highlighting controller.
//
// Overrides `buildTextSpan` so the same text the user types is rendered as a
// styled TextSpan tree — keywords, types, strings, comments, numbers, the
// preprocessor and function-call identifiers each get their own color. The
// TextField is otherwise untouched: cursor, selection, and editing all
// continue to work as they would with a plain TextEditingController.
// ─────────────────────────────────────────────────────────────────────────────
class _CSyntaxController extends TextEditingController {
  _CSyntaxController({super.text});

  // One Dark-ish palette, picked to read well on the editor's #1A1A1A bg.
  static const _kComment      = Color(0xFF6B7280); // gray, italic
  static const _kString       = Color(0xFF98C379); // green
  static const _kPreprocessor = Color(0xFFC678DD); // purple
  static const _kNumber       = Color(0xFFD19A66); // amber
  static const _kKeyword      = Color(0xFFE5C07B); // soft yellow-orange
  static const _kType         = Color(0xFF56B6C2); // cyan
  static const _kFunction     = Color(0xFF61AFEF); // blue

  // Single regex with named groups, alternation tried left-to-right. The
  // order matters: comments and strings come first so their contents (which
  // might look like keywords) are not re-highlighted.
  static final RegExp _regex = RegExp(
    r'(?<comment>//[^\n]*|/\*[\s\S]*?\*/)'
    r'|(?<string>"(?:\\.|[^"\\])*"' r"|'(?:\\.|[^'\\])*')"
    r'|(?<preprocessor>^\s*#\s*\w+)'
    r'|(?<number>\b\d+(?:\.\d+)?[fFlLuU]?\b)'
    r'|(?<keyword>\b(?:if|else|for|while|do|switch|case|break|continue|return|goto|default|sizeof|typedef|struct|union|enum|const|static|extern|volatile|register|inline|auto)\b)'
    r'|(?<type>\b(?:int|char|float|double|long|short|void|signed|unsigned|bool|_Bool|FILE|size_t|ssize_t)\b)'
    r'|(?<function>\b[a-zA-Z_]\w*(?=\s*\())',
    multiLine: true,
  );

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final base = style ?? const TextStyle();
    final src = text;
    if (src.isEmpty) {
      return TextSpan(text: '', style: base);
    }

    final children = <TextSpan>[];
    int cursor = 0;
    for (final m in _regex.allMatches(src)) {
      if (m.start > cursor) {
        children.add(TextSpan(text: src.substring(cursor, m.start), style: base));
      }
      Color? color;
      FontStyle? fontStyle;
      if (m.namedGroup('comment') != null) {
        color = _kComment;
        fontStyle = FontStyle.italic;
      } else if (m.namedGroup('string') != null) {
        color = _kString;
      } else if (m.namedGroup('preprocessor') != null) {
        color = _kPreprocessor;
      } else if (m.namedGroup('number') != null) {
        color = _kNumber;
      } else if (m.namedGroup('keyword') != null) {
        color = _kKeyword;
      } else if (m.namedGroup('type') != null) {
        color = _kType;
      } else if (m.namedGroup('function') != null) {
        color = _kFunction;
      }
      children.add(TextSpan(
        text: m[0],
        style: base.copyWith(color: color, fontStyle: fontStyle),
      ));
      cursor = m.end;
    }
    if (cursor < src.length) {
      children.add(TextSpan(text: src.substring(cursor), style: base));
    }
    return TextSpan(style: base, children: children);
  }
}
