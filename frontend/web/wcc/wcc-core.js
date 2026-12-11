// C in the browser (docs/next-steps-plan.md, Phase 5): compiles C with xcc's
// wcc (cc.wasm, built by tool/build-wcc.sh) and runs the result, all in
// memory. A small WASI layer gives both programs files (headers, libraries,
// the program's own files), stdin, stdout and stderr.
//
// Input works by replay: a run that wants more input than it has stops with
// status "needsInput"; the caller runs it again from the start with the
// learner's next line added, and shows only the new output. Lesson programs
// are deterministic and take a few milliseconds, so this needs no shared
// memory or special headers.
//
// Used by wcc-worker.js in the browser and by backend/test/wcc.test.js.

const ESUCCESS = 0, EBADF = 8, EEXIST = 20, EINVAL = 28, EISDIR = 31, ENOENT = 44, ENOSYS = 52;
const FILETYPE_CHAR = 2, FILETYPE_DIR = 3, FILETYPE_FILE = 4;
const O_CREAT = 1, O_DIRECTORY = 2, O_EXCL = 4, O_TRUNC = 8;
const FD_APPEND = 1;

class Exit { constructor(code) { this.code = code; } }
class NeedInput {}
class TooMuchOutput {}

const enc = new TextEncoder();
const dec = new TextDecoder();

/** "/work/./a/../b.txt" → "/work/b.txt" */
function normalize(path) {
  const out = [];
  for (const part of path.split('/')) {
    if (!part || part === '.') continue;
    if (part === '..') out.pop();
    else out.push(part);
  }
  return '/' + out.join('/');
}

/**
 * Runs one WebAssembly program under WASI.
 * @param {WebAssembly.Module} module
 * @param {object} o
 *   args: string[]                         argv
 *   files: Map<string, Uint8Array>         the file system (changed in place)
 *   dirs: string[]                         preopened directories ("." means /work)
 *   input: string                          stdin
 *   eof: boolean                           at the end of input: EOF (true) or stop and ask (false)
 *   maxOutput: number                      stop after this many bytes on stdout
 */
function runModule(module, { args, files, dirs, input = '', eof = true, maxOutput = 1 << 20 }) {
  const stdin = enc.encode(input);
  let stdinPos = 0;
  const out = [];
  const err = [];
  let outBytes = 0;
  let memory;
  const view = () => new DataView(memory.buffer);
  const bytes = () => new Uint8Array(memory.buffer);
  const str = (ptr, len) => dec.decode(bytes().subarray(ptr, ptr + len));

  // fd 0-2 stdio, 3.. preopened dirs, then open files.
  const fds = [{ kind: 'stdin' }, { kind: 'stdout' }, { kind: 'stderr' }];
  for (const d of dirs) fds.push({ kind: 'dir', path: d === '.' ? '/work' : d, name: d });

  const isDir = (path) => dirs.some((d) => (d === '.' ? '/work' : d) === path)
    || [...files.keys()].some((f) => f.startsWith(path + '/'));
  const resolve = (fd, ptr, len) => {
    const base = fds[fd];
    if (!base || base.kind !== 'dir') return null;
    const p = str(ptr, len);
    return normalize(p.startsWith('/') ? p : `${base.path}/${p}`);
  };
  const writeStat = (buf, type, size) => {
    const v = view();
    for (let i = 0; i < 64; i += 8) v.setBigUint64(buf + i, 0n, true);
    v.setUint8(buf + 16, type);
    v.setBigUint64(buf + 24, 1n, true);
    v.setBigUint64(buf + 32, BigInt(size), true);
  };
  const iovecs = (iovs, n) => {
    const v = view();
    const list = [];
    for (let i = 0; i < n; i++) list.push([v.getUint32(iovs + i * 8, true), v.getUint32(iovs + i * 8 + 4, true)]);
    return list;
  };

  const wasi = {
    args_sizes_get(argc, argvBufSize) {
      const v = view();
      v.setUint32(argc, args.length, true);
      v.setUint32(argvBufSize, args.reduce((n, a) => n + enc.encode(a).length + 1, 0), true);
      return ESUCCESS;
    },
    args_get(argv, argvBuf) {
      const v = view();
      let p = argvBuf;
      args.forEach((a, i) => {
        v.setUint32(argv + i * 4, p, true);
        const b = enc.encode(a);
        bytes().set(b, p);
        bytes()[p + b.length] = 0;
        p += b.length + 1;
      });
      return ESUCCESS;
    },
    environ_sizes_get(count, size) {
      view().setUint32(count, 0, true);
      view().setUint32(size, 0, true);
      return ESUCCESS;
    },
    environ_get() { return ESUCCESS; },
    clock_time_get(id, precision, time) {
      view().setBigUint64(time, BigInt(Date.now()) * 1000000n, true);
      return ESUCCESS;
    },
    random_get(buf, len) {
      crypto.getRandomValues(bytes().subarray(buf, buf + len));
      return ESUCCESS;
    },
    proc_exit(code) { throw new Exit(code); },
    fd_prestat_get(fd, buf) {
      const f = fds[fd];
      if (!f || f.kind !== 'dir') return EBADF;
      view().setUint8(buf, 0);
      view().setUint32(buf + 4, enc.encode(f.name).length, true);
      return ESUCCESS;
    },
    fd_prestat_dir_name(fd, ptr, len) {
      const f = fds[fd];
      if (!f || f.kind !== 'dir') return EBADF;
      bytes().set(enc.encode(f.name).subarray(0, len), ptr);
      return ESUCCESS;
    },
    path_open(dirfd, dirflags, ptr, len, oflags, rightsBase, rightsInherit, fdflags, fdOut) {
      const path = resolve(dirfd, ptr, len);
      if (path == null) return EBADF;
      if (isDir(path) && !files.has(path)) {
        fds.push({ kind: 'dir', path, name: path });
        view().setUint32(fdOut, fds.length - 1, true);
        return ESUCCESS;
      }
      if (oflags & O_DIRECTORY) return ENOENT;
      const exists = files.has(path);
      if (exists && oflags & O_EXCL) return EEXIST;
      if (!exists && !(oflags & O_CREAT)) return ENOENT;
      if (!exists || oflags & O_TRUNC) files.set(path, new Uint8Array(0));
      fds.push({ kind: 'file', path, pos: 0, append: !!(fdflags & FD_APPEND) });
      view().setUint32(fdOut, fds.length - 1, true);
      return ESUCCESS;
    },
    fd_close(fd) {
      if (!fds[fd] || fd < 3) return EBADF;
      fds[fd] = null;
      return ESUCCESS;
    },
    fd_read(fd, iovs, n, nread) {
      const f = fds[fd];
      if (!f) return EBADF;
      let total = 0;
      for (const [ptr, len] of iovecs(iovs, n)) {
        let chunk;
        if (f.kind === 'stdin') {
          if (stdinPos >= stdin.length && total === 0 && !eof) throw new NeedInput();
          chunk = stdin.subarray(stdinPos, stdinPos + len);
          stdinPos += chunk.length;
        } else if (f.kind === 'file') {
          const data = files.get(f.path) || new Uint8Array(0);
          chunk = data.subarray(f.pos, f.pos + len);
          f.pos += chunk.length;
        } else return EISDIR;
        bytes().set(chunk, ptr);
        total += chunk.length;
        if (chunk.length < len) break;
      }
      view().setUint32(nread, total, true);
      return ESUCCESS;
    },
    fd_write(fd, iovs, n, nwritten) {
      const f = fds[fd];
      if (!f) return EBADF;
      let total = 0;
      for (const [ptr, len] of iovecs(iovs, n)) {
        const chunk = bytes().slice(ptr, ptr + len);
        if (f.kind === 'stdout') {
          out.push(chunk);
          outBytes += len;
          if (outBytes > maxOutput) throw new TooMuchOutput();
        } else if (f.kind === 'stderr') err.push(chunk);
        else if (f.kind === 'file') {
          const data = files.get(f.path) || new Uint8Array(0);
          const at = f.append ? data.length : f.pos;
          const next = new Uint8Array(Math.max(data.length, at + len));
          next.set(data);
          next.set(chunk, at);
          files.set(f.path, next);
          f.pos = at + len;
        } else return EBADF;
        total += len;
      }
      view().setUint32(nwritten, total, true);
      return ESUCCESS;
    },
    fd_seek(fd, offset, whence, newOffset) {
      const f = fds[fd];
      if (!f) return EBADF;
      if (f.kind !== 'file') return EINVAL;
      const size = (files.get(f.path) || new Uint8Array(0)).length;
      const base = whence === 0 ? 0 : whence === 1 ? f.pos : size;
      f.pos = Math.max(0, base + Number(offset));
      view().setBigUint64(newOffset, BigInt(f.pos), true);
      return ESUCCESS;
    },
    fd_filestat_get(fd, buf) {
      const f = fds[fd];
      if (!f) return EBADF;
      if (f.kind === 'file') writeStat(buf, FILETYPE_FILE, (files.get(f.path) || []).length);
      else if (f.kind === 'dir') writeStat(buf, FILETYPE_DIR, 0);
      else writeStat(buf, FILETYPE_CHAR, 0);
      return ESUCCESS;
    },
    fd_fdstat_get(fd, buf) {
      const f = fds[fd];
      if (!f) return EBADF;
      const v = view();
      v.setUint8(buf, f.kind === 'file' ? FILETYPE_FILE : f.kind === 'dir' ? FILETYPE_DIR : FILETYPE_CHAR);
      v.setUint16(buf + 2, 0, true);
      v.setBigUint64(buf + 8, 0xffffffffn, true);
      v.setBigUint64(buf + 16, 0xffffffffn, true);
      return ESUCCESS;
    },
    path_filestat_get(dirfd, flags, ptr, len, buf) {
      const path = resolve(dirfd, ptr, len);
      if (path == null) return EBADF;
      if (files.has(path)) writeStat(buf, FILETYPE_FILE, files.get(path).length);
      else if (isDir(path)) writeStat(buf, FILETYPE_DIR, 0);
      else return ENOENT;
      return ESUCCESS;
    },
    path_unlink_file(dirfd, ptr, len) {
      const path = resolve(dirfd, ptr, len);
      if (path == null) return EBADF;
      return files.delete(path) ? ESUCCESS : ENOENT;
    },
  };

  const imports = { wasi_snapshot_preview1: {} };
  for (const imp of WebAssembly.Module.imports(module)) {
    if (imp.module !== 'wasi_snapshot_preview1') continue;
    imports.wasi_snapshot_preview1[imp.name] = wasi[imp.name] || (() => ENOSYS);
  }
  const instance = new WebAssembly.Instance(module, imports);
  memory = instance.exports.memory;

  const join = (chunks) => {
    const all = new Uint8Array(chunks.reduce((n, c) => n + c.length, 0));
    let at = 0;
    for (const c of chunks) { all.set(c, at); at += c.length; }
    return dec.decode(all);
  };
  let status = 'done';
  let exitCode = 0;
  try {
    instance.exports._start();
  } catch (e) {
    if (e instanceof Exit) exitCode = e.code;
    else if (e instanceof NeedInput) status = 'needsInput';
    else if (e instanceof TooMuchOutput) status = 'tooMuchOutput';
    else { status = 'crashed'; err.push(enc.encode(`${e && e.message ? e.message : e}\n`)); exitCode = 134; }
  }
  return { status, exitCode, stdout: join(out), stderr: join(err) };
}

// Compiled next to the learner's main.c, like the server's shim: output
// isn't buffered, so a prompt shows before the program waits for input
// (and isn't lost when a replay run stops there). xcc's libc has no
// setvbuf, so this sets stdout's buffer size to 1 through its FILE layout
// (libsrc/stdio/_file.h at the commit pinned in tool/build-wcc.sh;
// backend/test/wcc.test.js checks that a prompt still shows).
const UNBUFFER_SHIM = `#include <stdio.h>
struct kodlearn_file {
  const void *iof;
  void *flush;
  unsigned char *wbuf;
  unsigned char *rbuf;
  int fd;
  unsigned int rp, rs, rcapa;
  unsigned int wp, wcapa;
  unsigned int flag;
  int unget_char;
};
__attribute__((constructor)) static void kodlearn_unbuffer(void) {
  ((struct kodlearn_file *)stdout)->wcapa = 1;
}
`;

/**
 * The compiler, ready to use.
 * @param {ArrayBuffer|Uint8Array} ccWasm   cc.wasm
 * @param {{files: Object<string,string>}} sysroot  sysroot.json (base64 per path)
 */
export function createCompiler(ccWasm, sysroot) {
  const ccModule = new WebAssembly.Module(ccWasm);
  const system = new Map();
  for (const [path, b64] of Object.entries(sysroot.files)) {
    const bin = atob(b64);
    const u = new Uint8Array(bin.length);
    for (let i = 0; i < bin.length; i++) u[i] = bin.charCodeAt(i);
    system.set(path, u);
  }

  /** Compiles; { ok, module?, errors } */
  function compile(code) {
    const files = new Map(system);
    files.set('/work/main.c', enc.encode(code));
    files.set('/work/.kodlearn_shim.c', enc.encode(UNBUFFER_SHIM));
    const r = runModule(ccModule, {
      args: ['wcc', '-o', '/work/main.wasm', '/work/main.c', '/work/.kodlearn_shim.c'],
      files,
      dirs: ['/usr/include', '/usr/lib', '/tmp', '/work'],
    });
    const wasm = files.get('/work/main.wasm');
    if (r.status !== 'done' || r.exitCode !== 0 || !wasm) return { ok: false, errors: r.stderr || r.stdout || r.status };
    return { ok: true, module: new WebAssembly.Module(wasm), errors: r.stderr };
  }

  /**
   * Runs a compiled program. `seed` are the files a run starts with (the
   * server gives every run veri.txt too). `eof`: whether running out of
   * input means end of input (tests) or a pause for the learner (replay).
   */
  function run(module, { input = '', eof = false, seed = { 'veri.txt': 'KodLearn\n' }, maxOutput } = {}) {
    const files = new Map(Object.entries(seed).map(([name, text]) => [`/work/${name}`, enc.encode(text)]));
    const r = runModule(module, { args: ['main'], files, dirs: ['.'], input, eof, maxOutput });
    return r;
  }

  return { compile, run };
}

/**
 * Whether a program should go to the server instead (docs, Phase 5): xcc
 * is 32-bit, so `sizeof` of pointers and `long` would print 4 where the
 * lessons teach 8; and a backward `goto` doesn't compile. Kept simple and
 * cautious.
 */
export function prefersServer(code) {
  return /\bsizeof\b|\blong\b|\bgoto\b/.test(code);
}
