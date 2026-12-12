const express = require('express');
const cors = require('cors');
const http = require('http');
const WebSocket = require('ws');
const { spawn } = require('child_process');
const path = require('path');
// Pin .env to backend/.env regardless of process.cwd() so the API key loads
// even if the server is started from a parent directory.
require('dotenv').config({ path: path.join(__dirname, '..', '.env') });

// Tiny startup signal so it's obvious in the terminal which AI is wired up
// and whether the key actually got read. Doesn't print the key.
const _hasGemini = !!(
  process.env.Gemini_API_Key ||
  process.env.GEMINI_API_KEY
);
console.log(`🤖 AI provider: Gemini  |  key loaded: ${_hasGemini ? 'yes' : 'NO (check .env)'}`);

const codeRoutes = require('./routes/code');
const { createWorkspace, compile, programEnv, readsInput, RUN_TIMEOUT_MS, INPUT_WAIT_MS } = require('./services/codeRunner');

// A program that reads input and has printed nothing for this long is most
// likely waiting at scanf: the client is told, so it can say so.
const WAITING_HINT_MS = 700;
const { verifyToken } = require('./middleware/auth');
const { language, pickLanguage, t } = require('./i18n');

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());
// The learner's language (Accept-Language) on every request as req.lang.
app.use(language);

app.get('/', (req, res) => {
  res.json({ message: t(req.lang, 'apiRunning') });
});

app.use('/api/code', codeRoutes);

// HTTP server oluştur
const server = http.createServer(app);

// ─────────────────────────────────────────────────────────────────────────────
// WebSocket server — interactive runs (live stdout, stdin typed by the user).
//
// Protocol: client sends {type:'run', code, token, lang}, {type:'input', data},
// {type:'kill'}. `token` is the user's Firebase ID token; runs without a
// valid one are refused.
// Server sends 'started', 'output', 'error', 'waiting' (the program reads input
// and has gone quiet: probably waiting for the learner to type), and exactly
// one 'done' per run.
// ─────────────────────────────────────────────────────────────────────────────
const wss = new WebSocket.Server({ server });

wss.on('connection', (ws) => {
  let child = null;     // the running program, if any
  let workspace = null; // temp dir of the current run
  let timer = null;     // run timeout
  let idleTimer = null; // fires 'waiting' when an input-reading program goes quiet
  let lang = 'tr';      // the learner's language, sent with each run
  let input = false;    // the current program reads input

  const send = (msg) => {
    if (ws.readyState === WebSocket.OPEN) ws.send(JSON.stringify(msg));
  };

  // Stops the current run. `superseded` marks it so its 'close' event doesn't
  // send a 'done' that the client would mistake for the new run's.
  const stopRun = ({ superseded = false } = {}) => {
    clearTimeout(timer);
    timer = null;
    clearTimeout(idleTimer);
    idleTimer = null;
    if (child) {
      if (superseded) child.kodlearnSuperseded = true;
      child.kill();
      child = null;
    }
  };

  const dropWorkspace = () => {
    if (workspace) workspace.cleanup();
    workspace = null;
  };

  const startRun = async (code) => {
    stopRun({ superseded: true });
    dropWorkspace();

    const wsp = createWorkspace(code);
    workspace = wsp;
    const compiled = await compile(wsp);
    // Another run started or the socket closed while we were compiling.
    if (workspace !== wsp) return;

    if (!compiled.ok) {
      send({ type: 'error', data: compiled.output });
      send({ type: 'done' });
      dropWorkspace();
      return;
    }

    const proc = spawn(wsp.bin, [], { cwd: wsp.dir, stdio: ['pipe', 'pipe', 'pipe'], env: programEnv(wsp) });
    child = proc;
    input = readsInput(code);
    send({ type: 'started' });

    // On timeout we only kill; the 'close' handler below sends the single
    // 'done'. (Sending 'done' here too made the client grade the run twice.)
    armTimeout = () => {
      clearTimeout(timer);
      timer = setTimeout(() => {
        if (child === proc) {
          send({ type: 'error', data: `\n${t(lang, input ? 'timeoutInput' : 'timeout')}` });
          proc.kill();
        }
      }, input ? INPUT_WAIT_MS : RUN_TIMEOUT_MS);
    };
    // Restarted by every output chunk and every line typed.
    noteActivity = () => {
      clearTimeout(idleTimer);
      idleTimer = null;
      if (!input) return;
      idleTimer = setTimeout(() => {
        if (child === proc) send({ type: 'waiting' });
      }, WAITING_HINT_MS);
    };
    armTimeout();
    noteActivity();

    proc.stdout.on('data', (chunk) => {
      send({ type: 'output', data: chunk.toString() });
      noteActivity();
    });
    proc.stderr.on('data', (chunk) => send({ type: 'error', data: chunk.toString() }));
    proc.stdin.on('error', () => {}); // program exited before reading input
    proc.on('error', (e) => send({ type: 'error', data: t(lang, 'runFailed', { error: e.message }) }));

    proc.on('close', (code) => {
      if (child === proc) {
        child = null;
        clearTimeout(timer);
        timer = null;
        clearTimeout(idleTimer);
        idleTimer = null;
      }
      if (!proc.kodlearnSuperseded) send({ type: 'done', exitCode: code });
      wsp.cleanup();
      if (workspace === wsp) workspace = null;
    });

  };

  // Set by startRun for the current program; no-ops when nothing runs.
  let armTimeout = () => {};
  let noteActivity = () => {};

  ws.on('message', async (message) => {
    let data;
    try {
      data = JSON.parse(message);
    } catch (_) {
      send({ type: 'error', data: t(lang, 'invalidMessage') });
      return;
    }

    try {
      if (data.type === 'run') {
        lang = pickLanguage(data.lang);
        if (!(await verifyToken(data.token))) {
          send({ type: 'error', data: t(lang, 'wsSessionInvalid') });
          send({ type: 'done' });
          return;
        }
        if (typeof data.code !== 'string' || data.code.trim() === '') {
          send({ type: 'error', data: t(lang, 'codeEmpty') });
          send({ type: 'done' });
          return;
        }
        await startRun(data.code);
      } else if (data.type === 'input') {
        // Kullanıcı girişini process'e gönder
        if (child && child.stdin.writable && typeof data.data === 'string') {
          child.stdin.write(data.data.endsWith('\n') ? data.data : `${data.data}\n`);
          // The learner answered: their thinking time doesn't count.
          if (input) armTimeout();
          noteActivity();
        }
      } else if (data.type === 'kill') {
        // A killed run still ends with one 'done' from the close handler.
        if (child) child.kill();
      }
    } catch (e) {
      console.error('WebSocket hatası:', e);
      send({ type: 'error', data: t(lang, 'serverError') });
      send({ type: 'done' });
    }
  });

  ws.on('close', () => {
    stopRun({ superseded: true });
    dropWorkspace();
  });
});

server.listen(PORT, () => {
  console.log(`Server ${PORT} portunda çalışıyor...`);
});
