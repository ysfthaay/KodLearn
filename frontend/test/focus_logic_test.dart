import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/problems.dart';
import 'package:frontend/logic/focus_timer.dart';
import 'package:frontend/logic/next_step.dart';

void main() {
  group('nextProblem', () {
    // Only Kolay problems unlocked (nothing solved beyond them yet).
    bool onlyEasy(CourseProblem p) => p.difficulty == 'Kolay';

    test('first unlocked, unsolved problem in course order', () {
      expect(nextProblem(isUnlocked: onlyEasy, completed: {})?.id, '1');
      expect(nextProblem(isUnlocked: onlyEasy, completed: {'1'})?.id, '2');
      // Chapter 1 Orta is locked, so the next step moves to chapter 2's Kolay.
      expect(nextProblem(isUnlocked: onlyEasy, completed: {'1', '2'})?.id, '6');
    });

    test('null when everything reachable is solved', () {
      final all = {for (final p in kProblems) p.id};
      expect(nextProblem(isUnlocked: (_) => true, completed: all), isNull);
    });
  });

  group('FocusTimer', () {
    late DateTime now;
    late FocusTimer timer;
    setUp(() {
      now = DateTime(2026, 11, 26, 10);
      timer = FocusTimer(clock: () => now)..configure('15-5');
    });

    test('nothing runs until started', () {
      expect(timer.phase, FocusPhase.idle);
      expect(timer.tick(), isNull);
    });

    test('counts whole minutes, rounding up', () {
      timer.startWork();
      expect(timer.minutesLeft, 15);
      now = now.add(const Duration(minutes: 14, seconds: 1));
      expect(timer.minutesLeft, 1);
    });

    test('work ends in workDone and waits for the learner', () {
      timer.startWork();
      now = now.add(const Duration(minutes: 15));
      expect(timer.tick(), FocusPhase.work);
      expect(timer.phase, FocusPhase.workDone);
      expect(timer.tick(), isNull); // stays there; no break starts by itself
      timer.startRest();
      now = now.add(const Duration(minutes: 5));
      expect(timer.tick(), FocusPhase.rest);
      expect(timer.phase, FocusPhase.idle);
    });

    test('pause freezes the remaining time', () {
      timer.startWork();
      now = now.add(const Duration(minutes: 5));
      timer.pause();
      now = now.add(const Duration(hours: 1));
      expect(timer.minutesLeft, 10);
      expect(timer.tick(), isNull);
      timer.resume();
      now = now.add(const Duration(minutes: 10));
      expect(timer.tick(), FocusPhase.work);
    });

    test('stop has no penalty and resets', () {
      timer.startWork();
      timer.stop();
      expect(timer.phase, FocusPhase.idle);
      expect(timer.remaining, Duration.zero);
    });
  });

  group('ActivityTracker', () {
    test('reminds after 40 active minutes', () {
      final t = ActivityTracker();
      for (var i = 0; i < 39; i++) {
        expect(t.minute(wasActive: true), isFalse);
      }
      expect(t.minute(wasActive: true), isTrue);
      expect(t.activeMinutes, 0);
    });

    test('five quiet minutes count as a break', () {
      final t = ActivityTracker();
      for (var i = 0; i < 30; i++) {
        t.minute(wasActive: true);
      }
      for (var i = 0; i < 5; i++) {
        t.minute(wasActive: false);
      }
      expect(t.activeMinutes, 0);
    });

    test('a short pause does not reset the count', () {
      final t = ActivityTracker();
      for (var i = 0; i < 30; i++) {
        t.minute(wasActive: true);
      }
      t.minute(wasActive: false);
      t.minute(wasActive: false);
      expect(t.activeMinutes, 30);
    });
  });
}
