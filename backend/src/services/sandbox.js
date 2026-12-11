// Runs gcc and learners' programs inside a sandbox (docs/next-steps-plan.md,
// Phase 0). Both are untrusted: a program can try to read secrets, open
// sockets or fork forever, and gcc itself would print a secret file's lines
// in its error if a learner wrote `#include "/app/firebase-key.json"`.
//
// Modes (KODLEARN_SANDBOX, default "auto"):
//   jail   Linux (the Docker image): sandbox/kodlearn-jail, a small setuid
//          launcher, runs the command as the unprivileged `kodlearn-run`
//          user with memory, process, CPU, file-size limits and seccomp
//          (no sockets), and kills every process it started at the end.
//   macos  Local development: sandbox-exec with a profile that allows only
//          the toolchain and the run's own folder, and no network.
//   off    No sandbox. Refused in production (NODE_ENV=production) and when
//          KODLEARN_REQUIRE_SANDBOX=1.
// "auto" picks jail on Linux when the launcher is installed, macos on macOS.

const fs = require('fs');
const os = require('os');
const path = require('path');
const { execFileSync } = require('child_process');

const JAIL = process.env.KODLEARN_JAIL || '/usr/local/bin/kodlearn-jail';
// Must match WORK_ROOT in sandbox/kodlearn-jail.c.
const JAIL_WORK_ROOT = '/tmp/kodlearn-runs';

function resolveMode() {
  const wanted = (process.env.KODLEARN_SANDBOX || 'auto').toLowerCase();
  if (['jail', 'macos', 'off'].includes(wanted)) return wanted;
  if (process.platform === 'linux' && fs.existsSync(JAIL)) return 'jail';
  if (process.platform === 'darwin' && fs.existsSync('/usr/bin/sandbox-exec')) return 'macos';
  return 'off';
}

const MODE = resolveMode();

/** Why runs are refused, or null when they may go ahead. */
function unavailableReason() {
  if (MODE !== 'off') return null;
  if (process.env.NODE_ENV === 'production' || process.env.KODLEARN_REQUIRE_SANDBOX === '1') {
    return 'Code runs are disabled: no sandbox is available on this server.';
  }
  return null;
}

/** Where run folders are made. In jail mode the parent can't be listed by
 *  the runner user, so one run can't find another's folder. */
function makeWorkspaceDir() {
  if (MODE === 'jail') {
    fs.mkdirSync(JAIL_WORK_ROOT, { recursive: true, mode: 0o711 });
    fs.chmodSync(JAIL_WORK_ROOT, 0o711);
    const dir = fs.mkdtempSync(path.join(JAIL_WORK_ROOT, 'run-'));
    // The runner user compiles and writes files here.
    fs.chmodSync(dir, 0o777);
    return dir;
  }
  // sandbox-exec matches real paths (/private/var/…, not /var/…).
  return fs.realpathSync(fs.mkdtempSync(path.join(os.tmpdir(), 'kodlearn-')));
}

/** Files written by the server must be readable by the runner user. */
function shareFile(file) {
  if (MODE === 'jail') fs.chmodSync(file, 0o644);
}

// macOS: `gcc` is xcrun's shim, which writes caches and checks the Xcode
// licence outside the run folder. Resolve the real compiler and SDK once,
// outside the sandbox, and call them directly.
let macToolchain = null;
function macCompiler() {
  if (!macToolchain) {
    const find = (args) => execFileSync('xcrun', args, { encoding: 'utf8' }).trim();
    macToolchain = { cc: find(['--find', 'clang']), sdk: find(['--show-sdk-path']) };
  }
  return macToolchain;
}

/** The compiler command: same flags everywhere. */
function compilerCommand(args) {
  if (MODE === 'macos') {
    const { cc, sdk } = macCompiler();
    return { file: cc, args: ['-isysroot', sdk, ...args] };
  }
  return { file: 'gcc', args };
}

const MAC_PROFILE = `(version 1)
(deny default)
(allow process-exec process-fork)
(allow signal (target same-sandbox))
(allow sysctl-read)
(allow mach-lookup)
(allow file-read-metadata)
(allow file-read*
  (literal "/")
  (subpath "/usr") (subpath "/bin") (subpath "/System")
  (subpath "/Library/Developer") (subpath "/Applications/Xcode.app")
  (subpath "/private/var/db/dyld") (subpath "/dev") (subpath "/private/etc"))
(allow file-read* file-write* (subpath (param "WORK")) (literal "/dev/null") (literal "/dev/tty"))
(allow file-ioctl (literal "/dev/null"))
(deny network*)
`;

/**
 * Wraps a command so it runs sandboxed in the workspace.
 * kind: "compile" (gcc, roomier limits) or "run" (the learner's program).
 */
function wrap(kind, file, args, workspaceDir) {
  if (MODE === 'jail') return { file: JAIL, args: [kind, workspaceDir, '--', file, ...args] };
  if (MODE === 'macos') return { file: '/usr/bin/sandbox-exec', args: ['-D', `WORK=${workspaceDir}`, '-p', MAC_PROFILE, file, ...args] };
  return { file, args };
}

module.exports = { MODE, unavailableReason, makeWorkspaceDir, shareFile, compilerCommand, wrap, JAIL_WORK_ROOT };
