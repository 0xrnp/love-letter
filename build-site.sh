#!/bin/sh
# Builds site/letter.wasm. Needs Blood 0.0.22, a clang that knows wasm32, and wasm-ld: from
# Homebrew's lld, or the one that comes with Rust.
set -eu
cd "$(dirname "$0")"
if [ -z "${BLOOD_WASM_LD:-}" ] && ! command -v wasm-ld >/dev/null && command -v rustc >/dev/null; then
    host=$(rustc -vV | sed -n 's/^host: //p')
    BLOOD_WASM_LD="$(rustc --print sysroot)/lib/rustlib/$host/bin/gcc-ld/wasm-ld"
    export BLOOD_WASM_LD
fi
"${BLOOD:-blood}" build love_letter.web --emit cdylib --target wasm32-unknown-unknown -o site/letter.wasm
