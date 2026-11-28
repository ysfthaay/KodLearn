#!/bin/sh
# Builds the in-browser C compiler (docs/next-steps-plan.md, Phase 5):
# xcc's wcc, compiled to WebAssembly, plus its C library and headers.
#   sh tool/build-wcc.sh        (needs Docker)
# Writes frontend/web/wcc/cc.wasm, sysroot.json and LICENSE-xcc.
set -e
XCC_COMMIT=761375d2841ec3648dd3d53dd6a3b9a2f9e2eb55
OUT="$(cd "$(dirname "$0")/.." && pwd)/frontend/web/wcc"
mkdir -p "$OUT"

docker run --rm debian:bookworm sh -c "
  set -e
  apt-get update -qq >/dev/null
  apt-get install -y -qq git make gcc llvm >/dev/null 2>&1
  git clone -q https://github.com/tyfkda/xcc.git /xcc
  cd /xcc && git checkout -q $XCC_COMMIT
  make -j4 wcc >/dev/null && make wcc-gen2 >/dev/null
  tar c cc.wasm lib include LICENSE
" > "$OUT/build.tar"

cd "$OUT" && rm -rf .build && mkdir .build && tar xf build.tar -C .build && rm build.tar
cp .build/cc.wasm cc.wasm
cp .build/LICENSE LICENSE-xcc
node -e "
const fs = require('fs'), path = require('path');
const files = {};
const walk = (dir, as) => { for (const f of fs.readdirSync(dir)) {
  const p = path.join(dir, f), v = as + '/' + f;
  if (fs.statSync(p).isDirectory()) walk(p, v); else files[v] = fs.readFileSync(p).toString('base64');
} };
walk('.build/include', '/usr/include');
walk('.build/lib', '/usr/lib');
fs.writeFileSync('sysroot.json', JSON.stringify({ xcc: '$XCC_COMMIT', files }));
"
rm -rf .build
echo "Built: $(wc -c < cc.wasm) bytes cc.wasm, $(wc -c < sysroot.json) bytes sysroot.json"
