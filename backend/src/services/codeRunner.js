const { execFile } = require('child_process');
const { t } = require('../i18n');
const fs = require('fs');
const path = require('path');
const sandbox = require('./sandbox');
const { errorHelp } = require('./errorHelp');

// Shared by the batch runner below (POST /run) and the interactive WebSocket
// runner in server.js, so both compile and run user code the same way.

const RUN_TIMEOUT_MS = 10000;
const COMPILE_TIMEOUT_MS = 15000;
const MAX_OUTPUT_BYTES = 1024 * 1024;

// Files placed in every run's working directory. Problem 30 reads veri.txt;
// without it the problem could never be solved.
const SEED_FILES = {
  'veri.txt': 'KodLearn\n',
};

// --- KODLEARN HİLESİ: çıktı tamponlamayı kapat ---
// Compiled next to the user's main.c. The constructor runs before main(), so
// printf("Sayı giriniz: ") prompts appear before scanf blocks. Keeping it in
// its own file means the user's code is compiled exactly as written: compiler
// line numbers match the editor, and programs without #include <stdio.h> or
// with an unusual main() signature aren't broken by injected code.
const UNBUFFER_SHIM = `#include <stdio.h>
__attribute__((constructor)) static void kodlearn_unbuffer(void) {
  setvbuf(stdout, NULL, _IONBF, 0);
}
`;

/**
 * The environment gcc and the user's program get: only what compiling and
 * running need. Never the server's own process.env, which holds secrets
 * (the Gemini key from .env), so `getenv("GEMINI_API_KEY")` in a learner's
 * program finds nothing. HOME and TMPDIR point into the run's workspace.
 * On top of this, gcc and the program run in a sandbox (./sandbox.js).
 */
function programEnv(workspace) {
  const env = {
    PATH: process.env.PATH || '/usr/local/bin:/usr/bin:/bin',
    HOME: workspace.dir,
    TMPDIR: workspace.dir,
    LANG: 'C.UTF-8',
  };
  // macOS: lets gcc (clang via xcrun) find the SDK; not secret.
  for (const key of ['DEVELOPER_DIR', 'SDKROOT']) {
    if (process.env[key]) env[key] = process.env[key];
  }
  return env;
}

/**
 * Creates a private temp directory holding main.c and the seed files.
 * Each run gets its own directory, so programs that write files (problem 29)
 * never touch the backend's own folder or collide with other runs.
 */
function createWorkspace(code) {
  const dir = sandbox.makeWorkspaceDir();
  const files = { 'main.c': code, '.kodlearn_shim.c': UNBUFFER_SHIM, ...SEED_FILES };
  for (const [name, content] of Object.entries(files)) {
    fs.writeFileSync(path.join(dir, name), content);
    sandbox.shareFile(path.join(dir, name));
  }
  return {
    dir,
    code,
    bin: path.join(dir, 'main'),
    cleanup: () => fs.rm(dir, { recursive: true, force: true }, () => {}),
  };
}

/**
 * Compiles main.c (plus the unbuffer shim) in the workspace. Paths are relative to the workspace so
 * errors read `main.c:7:13: error: ...` instead of a long temp path.
 * `-lm` links the math library (problem 28 uses sqrt/pow).
 * The warnings catch mistakes that compile but go wrong: a printf/scanf
 * type that doesn't match (or a missing & in scanf), `=` in a condition, a
 * variable used before it has a value, a function that may not return one.
 * `help` explains the errors and warnings (./errorHelp.js, Phase 1).
 */
const WARNINGS = ['-Wformat', '-Wparentheses', '-Wuninitialized', '-Wreturn-type'];

function compile(workspace) {
  return new Promise((resolve) => {
    const refused = sandbox.unavailableReason();
    if (refused) return resolve({ ok: false, output: refused, help: [] });
    const cc = sandbox.compilerCommand([...WARNINGS, 'main.c', '.kodlearn_shim.c', '-o', 'main', '-lm']);
    const cmd = sandbox.wrap('compile', cc.file, cc.args, workspace.dir);
    execFile(
      cmd.file,
      cmd.args,
      { cwd: workspace.dir, timeout: COMPILE_TIMEOUT_MS, env: programEnv(workspace) },
      (err, stdout, stderr) => {
        const output = `${stdout}${stderr}`;
        const help = errorHelp(output, workspace.code, !err);
        if (!err) return resolve({ ok: true, warnings: output.trim() ? output : null, help });
        resolve({ ok: false, output: output || err.message, help });
      },
    );
  });
}

/** The sandboxed command that runs the compiled program (also used by the WebSocket runner). */
function runCommand(workspace) {
  return sandbox.wrap('run', workspace.bin, [], workspace.dir);
}

const runCode = async (code, stdin = '', lang = 'tr') => {
  const workspace = createWorkspace(code);
  try {
    const compiled = await compile(workspace);
    if (!compiled.ok) {
      return { status: 'COMPILE_ERROR', output: null, error: compiled.output, help: compiled.help };
    }

    // Warnings and their help go with every result: a warning often
    // explains a wrong output or a crash.
    const extra = { warnings: compiled.warnings, help: compiled.help };
    return await new Promise((finish) => {
      const resolve = (result) => finish({ ...result, ...extra });
      const cmd = runCommand(workspace);
      const child = execFile(
        cmd.file,
        cmd.args,
        { cwd: workspace.dir, timeout: RUN_TIMEOUT_MS, maxBuffer: MAX_OUTPUT_BYTES, env: programEnv(workspace) },
        (runErr, stdout, stderr) => {
          if (runErr && runErr.code === 'ERR_CHILD_PROCESS_STDIO_MAXBUFFER') {
            return resolve({ status: 'RUNTIME_ERROR', output: null, error: t(lang, 'outputTooLong') });
          }
          if (runErr && runErr.killed) {
            return resolve({ status: 'RUNTIME_ERROR', output: null, error: t(lang, 'timeout') });
          }
          if (runErr && !stdout) {
            return resolve({ status: 'RUNTIME_ERROR', output: null, error: stderr || runErr.message });
          }
          resolve({ status: 'SUCCESS', output: stdout, error: stderr || null });
        },
      );
      // The program may exit without reading stdin; ignore the EPIPE.
      child.stdin.on('error', () => {});
      child.stdin.end(stdin);
    });
  } finally {
    workspace.cleanup();
  }
};

module.exports = { runCode, createWorkspace, compile, programEnv, runCommand, RUN_TIMEOUT_MS };
