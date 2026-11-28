// C in the browser (docs/next-steps-plan.md, Phase 5): runs wcc-core.js in a
// Web Worker, so compiling and running never freeze the page. The app
// (lib/services/browser_c_web.dart) stops a run that takes too long by
// ending this worker.
//
// From the app:  {type: 'start', code}   {type: 'input', line}
// To the app:    {type: 'started'}  {type: 'output', data}  {type: 'waiting'}
//                {type: 'done', exitCode, error?}  {type: 'fallback', reason}

import { createCompiler, prefersServer } from './wcc-core.js';

let compilerPromise = null;
const compiler = () => (compilerPromise ??= (async () => {
  const [wasm, sysroot] = await Promise.all([
    fetch(new URL('cc.wasm', import.meta.url)).then((r) => r.arrayBuffer()),
    fetch(new URL('sysroot.json', import.meta.url)).then((r) => r.json()),
  ]);
  return createCompiler(wasm, sysroot);
})());

// The run being replayed: its program, the input so far, and how much
// output the learner has already seen.
let current = null;

function replay() {
  const { cc, module } = current;
  const r = cc.run(module, { input: current.input });
  const fresh = r.stdout.slice(current.shown);
  current.shown = r.stdout.length;
  if (fresh) postMessage({ type: 'output', data: fresh });
  if (r.status === 'needsInput') return postMessage({ type: 'waiting' });
  const error = r.status === 'tooMuchOutput' ? 'outputTooLong' : r.status === 'crashed' ? (r.stderr || 'crashed') : r.stderr || null;
  postMessage({ type: 'done', exitCode: r.exitCode, error });
  current = null;
}

onmessage = async ({ data }) => {
  try {
    if (data.type === 'start') {
      current = null;
      if (prefersServer(data.code)) return postMessage({ type: 'fallback', reason: 'server' });
      const cc = await compiler();
      const c = cc.compile(data.code);
      // Compile errors go to the server: gcc's messages come with KodLearn's
      // error help (Phase 1); xcc's are different.
      if (!c.ok) return postMessage({ type: 'fallback', reason: 'compile' });
      current = { cc, module: c.module, input: '', shown: 0 };
      postMessage({ type: 'started' });
      replay();
    } else if (data.type === 'input' && current) {
      current.input += data.line.endsWith('\n') ? data.line : `${data.line}\n`;
      replay();
    }
  } catch (e) {
    postMessage({ type: 'fallback', reason: `failed: ${e && e.message ? e.message : e}` });
  }
};
