const { execFile } = require('child_process');
const { t } = require('../i18n');
const fs = require('fs');
const path = require('path');
const os = require('os');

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
 * Creates a private temp directory holding main.c and the seed files.
 * Each run gets its own directory, so programs that write files (problem 29)
 * never touch the backend's own folder or collide with other runs.
 */
function createWorkspace(code) {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'kodlearn-'));
  fs.writeFileSync(path.join(dir, 'main.c'), code);
  fs.writeFileSync(path.join(dir, '.kodlearn_shim.c'), UNBUFFER_SHIM);
  for (const [name, content] of Object.entries(SEED_FILES)) {
    fs.writeFileSync(path.join(dir, name), content);
  }
  return {
    dir,
    bin: path.join(dir, 'main'),
    cleanup: () => fs.rm(dir, { recursive: true, force: true }, () => {}),
  };
}

/**
 * Compiles main.c (plus the unbuffer shim) in the workspace. Paths are relative to the workspace so
 * errors read `main.c:7:13: error: ...` instead of a long temp path.
 * `-lm` links the math library (problem 28 uses sqrt/pow).
 */
function compile(workspace) {
  return new Promise((resolve) => {
    execFile(
      'gcc',
      ['main.c', '.kodlearn_shim.c', '-o', 'main', '-lm'],
      { cwd: workspace.dir, timeout: COMPILE_TIMEOUT_MS },
      (err, stdout, stderr) => {
        if (!err) return resolve({ ok: true });
        resolve({ ok: false, output: `${stdout}${stderr}` || err.message });
      },
    );
  });
}

const runCode = async (code, stdin = '', lang = 'tr') => {
  const workspace = createWorkspace(code);
  try {
    const compiled = await compile(workspace);
    if (!compiled.ok) {
      return { status: 'COMPILE_ERROR', output: null, error: compiled.output };
    }

    return await new Promise((resolve) => {
      const child = execFile(
        workspace.bin,
        [],
        { cwd: workspace.dir, timeout: RUN_TIMEOUT_MS, maxBuffer: MAX_OUTPUT_BYTES },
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

module.exports = { runCode, createWorkspace, compile, RUN_TIMEOUT_MS };
