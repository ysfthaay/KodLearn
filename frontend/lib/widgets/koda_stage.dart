import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../state/preferences.dart';
import 'koda_avatar.dart';

/// Koda standing at the bottom of the chat panel, alive: breathing, a slight
/// sway and a blink now and then; while [talking], the mouth moves and the
/// bounce picks up. Frames come from tool/koda/koda.py (assets/koda/stage/).
/// With reduced motion Koda stands still. Decorative for screen readers.
class KodaStage extends StatefulWidget {
  final KodaMood mood;
  final bool talking;
  final double size;
  const KodaStage({super.key, this.mood = KodaMood.neutral, this.talking = false, this.size = 140});

  /// The frames that exist for each mood (happy's eyes are closed already;
  /// thinking doesn't talk).
  static const _blinks = {KodaMood.neutral, KodaMood.thinking, KodaMood.hmm};
  static const _talks = {KodaMood.neutral, KodaMood.happy, KodaMood.hmm};

  static String frame(KodaMood mood, {bool blink = false, bool talk = false}) {
    final suffix = talk && _talks.contains(mood)
        ? '-talk'
        : blink && _blinks.contains(mood)
            ? '-blink'
            : '';
    return 'assets/koda/stage/${mood.name}$suffix.png';
  }

  /// Every frame, for precaching.
  static Iterable<String> get frames sync* {
    for (final m in KodaMood.values) {
      yield frame(m);
      if (_blinks.contains(m)) yield frame(m, blink: true);
      if (_talks.contains(m)) yield frame(m, talk: true);
    }
  }

  @override
  State<KodaStage> createState() => _KodaStageState();
}

class _KodaStageState extends State<KodaStage> with SingleTickerProviderStateMixin {
  /// Breathing and sway phases, advanced every frame so a change of pace
  /// (starting to talk) never jumps.
  final _pose = ValueNotifier<(double, double)>((0, 0));
  late final Ticker _ticker = createTicker(_tick);
  Duration _last = Duration.zero;
  final _random = math.Random();
  Timer? _blinkTimer, _mouthTimer;
  var _blink = false, _mouthOpen = false, _precached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_precached) {
      _precached = true;
      for (final f in KodaStage.frames) {
        precacheImage(AssetImage(f), context);
      }
    }
    _sync();
  }

  @override
  void didUpdateWidget(KodaStage old) {
    super.didUpdateWidget(old);
    if (old.talking != widget.talking) _sync();
  }

  bool get _calm => PreferencesScope.reduceMotionOf(context);

  void _sync() {
    if (_calm) {
      if (_ticker.isActive) _ticker.stop();
      _blinkTimer?.cancel();
      _mouthTimer?.cancel();
      _blinkTimer = _mouthTimer = null;
      _blink = _mouthOpen = false;
      return;
    }
    if (!_ticker.isActive) {
      _last = Duration.zero;
      _ticker.start();
    }
    if (_blinkTimer == null) _scheduleBlink();
    if (widget.talking && _mouthTimer == null) {
      _mouthTimer = Timer.periodic(const Duration(milliseconds: 130), (_) {
        if (mounted) setState(() => _mouthOpen = !_mouthOpen && _random.nextDouble() > 0.15);
      });
    } else if (!widget.talking && _mouthTimer != null) {
      _mouthTimer!.cancel();
      _mouthTimer = null;
      _mouthOpen = false;
    }
  }

  /// Every step of a blink runs on [_blinkTimer], so dispose always stops it.
  void _scheduleBlink() {
    // Eyes closed, open; now and then a second quick blink.
    final steps = <(int, bool)>[(2500 + _random.nextInt(3500), true), (140, false)];
    if (_random.nextDouble() < 0.25) steps.addAll([(160, true), (120, false)]);
    void run(int i) {
      if (i == steps.length) {
        if (!_calm) _scheduleBlink();
        return;
      }
      _blinkTimer = Timer(Duration(milliseconds: steps[i].$1), () {
        if (!mounted) return;
        setState(() => _blink = steps[i].$2);
        run(i + 1);
      });
    }

    run(0);
  }

  void _tick(Duration elapsed) {
    final dt = (elapsed - _last).inMicroseconds / 1e6;
    _last = elapsed;
    // Breathing every ~3.5 s (quicker while talking), a sway every ~7 s.
    final breathRate = 2 * math.pi / (widget.talking ? 0.9 : 3.5);
    final (b, s) = _pose.value;
    _pose.value = ((b + dt * breathRate) % (2 * math.pi), (s + dt * 2 * math.pi / 7.2) % (2 * math.pi));
  }

  @override
  void dispose() {
    _blinkTimer?.cancel();
    _mouthTimer?.cancel();
    _ticker.dispose();
    _pose.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final asset = KodaStage.frame(widget.mood, blink: _blink, talk: widget.talking && _mouthOpen);
    final image = Image.asset(
      asset,
      width: widget.size,
      height: widget.size,
      filterQuality: FilterQuality.medium,
      gaplessPlayback: true,
      excludeFromSemantics: true,
    );
    if (_calm) return ExcludeSemantics(child: image);
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _pose,
        builder: (context, child) {
          final breath = math.sin(_pose.value.$1);
          final sway = math.sin(_pose.value.$2);
          final lift = widget.talking ? 2.6 : 1.6;
          return Transform.translate(
            offset: Offset(0, -lift * (breath + 1) / 2),
            child: Transform.rotate(
              angle: sway * 0.018,
              alignment: Alignment.bottomCenter,
              child: Transform.scale(
                scaleX: 1 - 0.008 * breath,
                scaleY: 1 + 0.018 * breath,
                alignment: Alignment.bottomCenter,
                child: child,
              ),
            ),
          );
        },
        child: image,
      ),
    );
  }
}
