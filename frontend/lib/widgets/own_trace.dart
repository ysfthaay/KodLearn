// Trace your own code (docs/next-steps-plan.md, Phase 6): the editor's
// "Step through" opens the learner's program in the lessons' own step-through
// view, traced by lib/logic/ctrace. Code the tracer can't follow gets a clear
// reason instead of a guessed trace.

import 'package:flutter/material.dart';

import '../data/lessons.dart';
import '../l10n/app_localizations.dart';
import '../l10n/languages.dart';
import '../logic/ctrace/interp.dart';
import '../theme/kod_palette.dart';
import 'lesson_text.dart' show inlineSpans;
import 'lesson_trace.dart';

/// What tracing the learner's code gave: steps to show, or only a message.
sealed class OwnTrace {
  const OwnTrace();
}

class OwnTraceSteps extends OwnTrace {
  final TraceBlock block;

  /// Shown above the trace: which keyboard input it used.
  final String? banner;
  const OwnTraceSteps(this.block, this.banner);
}

class OwnTraceMessage extends OwnTrace {
  final String text;
  const OwnTraceMessage(this.text);
}

const ownTraceMaxSteps = 500;

/// Traces [code] with [input] (what the learner typed in the last run).
OwnTrace traceOwnCode(String code, String input, AppLocalizations l, {int maxSteps = ownTraceMaxSteps}) {
  final TraceResult r;
  try {
    r = traceProgram(code, input: input, maxSteps: maxSteps);
  } on TraceUnsupported catch (e) {
    return OwnTraceMessage(e.syntax ? l.traceCantCompile : l.traceNotSupported(e.what, e.line));
  }
  final steps = [...r.steps];
  String? why;
  var whyLine = 0;
  if (r.ranOutOfInput && !r.hitStepLimit) {
    why = l.traceNeedsInput;
    whyLine = r.error?.line ?? 0;
  } else if (r.error != null) {
    why = l.traceStopped(_why(r.error!, l));
    whyLine = r.error!.line;
  } else if (r.hitStepLimit) {
    why = l.traceStepLimit;
  }
  if (steps.isEmpty && why == null) return OwnTraceMessage(l.traceNothing);
  if (why != null) {
    if (steps.isEmpty) {
      if (r.error == null) return OwnTraceMessage(why);
      steps.add(TraceStep(line: whyLine, frames: const [], note: why));
    } else {
      final last = steps.removeLast();
      final atError = r.error != null && whyLine > 0;
      if (atError) steps.add(last);
      steps.add(TraceStep(
        line: atError ? whyLine : last.line,
        frames: last.frames,
        heap: last.heap,
        files: last.files,
        out: atError ? '' : last.out,
        note: why,
      ));
    }
  }
  final shown = input.trimRight().replaceAll('\n', ' · ');
  final banner = r.readInput && shown.isNotEmpty ? l.traceUsesInput(shown) : null;
  return OwnTraceSteps(TraceBlock(code: code, steps: steps), banner);
}

String _why(TraceRuntimeError e, AppLocalizations l) => switch (e.kind) {
      TraceIssue.uninitialized => l.traceWhyUninitialized(e.subject),
      TraceIssue.outOfBounds => l.traceWhyOutOfBounds(e.subject),
      TraceIssue.afterFree => l.traceWhyAfterFree,
      TraceIssue.gone => l.traceWhyGone(e.subject),
      TraceIssue.nullPointer => l.traceWhyNull,
      TraceIssue.divByZero => l.traceWhyDivZero,
      TraceIssue.tooDeep => l.traceWhyTooDeep,
      TraceIssue.noReturn => l.traceWhyNoReturn(e.subject),
      TraceIssue.noTerminator => l.traceWhyNoTerminator(e.subject),
      TraceIssue.other => l.traceWhyOther(e.what),
    };

/// Opens the step-through view for the learner's [code], or says why it can't.
Future<void> showOwnTrace(BuildContext context, {required String code, required String input}) {
  final l = context.l10n;
  final result = traceOwnCode(code, input, l);
  return showDialog<void>(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: kod.bg,
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 980),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  tooltip: l.close,
                  icon: Icon(Icons.close_rounded, color: kod.inkMuted),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(right: 8),
                  child: switch (result) {
                    OwnTraceMessage(:final text) => Padding(
                        padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
                        child: Text.rich(inlineSpans(text, TextStyle(fontSize: 15, color: kod.ink, height: 1.5))),
                      ),
                    OwnTraceSteps(:final block, :final banner) => Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (banner != null) ...[
                            Text(banner, style: TextStyle(fontSize: 13, color: kod.inkMuted)),
                            const SizedBox(height: 10),
                          ],
                          LessonTrace(block),
                        ],
                      ),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
