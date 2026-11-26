import 'package:flutter/foundation.dart';

/// Where the focus timer is. Nothing starts on its own: the learner
/// presses start, and after a work block chooses whether to take the break.
enum FocusPhase {
  /// Not running.
  idle,

  /// Work block running (or paused).
  work,

  /// Work block finished; waiting for the learner to start the break.
  workDone,

  /// Break running.
  rest,
}

/// Pomodoro-style timer for the editor (Odak Modu, docs/accessibility-plan.md).
/// Shows whole minutes only, so the display changes once a minute instead
/// of ticking every second. Stopping has no penalty.
class FocusTimer extends ChangeNotifier {
  FocusTimer({DateTime Function()? clock}) : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;

  FocusPhase _phase = FocusPhase.idle;
  FocusPhase get phase => _phase;

  DateTime? _endsAt;
  Duration? _pausedRemaining;
  bool get paused => _pausedRemaining != null;

  int workMinutes = 25;
  int restMinutes = 5;

  /// Applies the "focusTimer" setting: "15-5" or "25-5".
  void configure(String setting) {
    final parts = setting.split('-');
    if (parts.length != 2) return;
    workMinutes = int.tryParse(parts[0]) ?? workMinutes;
    restMinutes = int.tryParse(parts[1]) ?? restMinutes;
  }

  Duration get remaining {
    if (_pausedRemaining != null) return _pausedRemaining!;
    final end = _endsAt;
    if (end == null) return Duration.zero;
    final left = end.difference(_clock());
    return left.isNegative ? Duration.zero : left;
  }

  /// Whole minutes left, rounded up ("1 dk" until the very end).
  int get minutesLeft => (remaining.inSeconds / 60).ceil();

  void startWork() => _start(FocusPhase.work, workMinutes);

  void startRest() => _start(FocusPhase.rest, restMinutes);

  void _start(FocusPhase phase, int minutes) {
    _phase = phase;
    _pausedRemaining = null;
    _endsAt = _clock().add(Duration(minutes: minutes));
    notifyListeners();
  }

  void pause() {
    if (_phase != FocusPhase.work || paused) return;
    _pausedRemaining = remaining;
    notifyListeners();
  }

  void resume() {
    if (!paused) return;
    _endsAt = _clock().add(_pausedRemaining!);
    _pausedRemaining = null;
    notifyListeners();
  }

  /// Ends whatever is running. No penalty, nothing recorded.
  void stop() {
    _phase = FocusPhase.idle;
    _endsAt = null;
    _pausedRemaining = null;
    notifyListeners();
  }

  /// Call regularly (e.g. every 15 s). Moves on when a block has ended:
  /// work → workDone (waits for the learner), rest → idle. Returns the phase
  /// that just finished, or null.
  FocusPhase? tick() {
    if (paused || _endsAt == null || remaining > Duration.zero) {
      notifyListeners(); // minutes left may have changed
      return null;
    }
    final finished = _phase;
    _endsAt = null;
    _phase = finished == FocusPhase.work ? FocusPhase.workDone : FocusPhase.idle;
    notifyListeners();
    return finished;
  }
}

/// Notices long stretches of continuous coding for the movement reminder.
/// Each minute, [minute] is told whether the code changed in that minute.
/// Five quiet minutes count as a break and reset the count.
class ActivityTracker {
  ActivityTracker({this.remindAfterMinutes = 40, this.breakMinutes = 5});

  final int remindAfterMinutes;
  final int breakMinutes;

  int _activeMinutes = 0;
  int _quietMinutes = 0;

  int get activeMinutes => _activeMinutes;

  /// Returns true when it's time to suggest a short break.
  bool minute({required bool wasActive}) {
    if (wasActive) {
      _quietMinutes = 0;
      _activeMinutes++;
    } else if (++_quietMinutes >= breakMinutes) {
      _activeMinutes = 0;
    }
    if (_activeMinutes >= remindAfterMinutes) {
      _activeMinutes = 0;
      return true;
    }
    return false;
  }

  void reset() {
    _activeMinutes = 0;
    _quietMinutes = 0;
  }
}
