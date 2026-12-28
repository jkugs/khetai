#!/usr/bin/env bash
# Builds the WebAssembly game and assembles the static site in dist/ for Vercel.
# Vercel can't run emscripten, so deploy the prebuilt output (see README).
set -euo pipefail
cd "$(dirname "$0")"

EMSDK_ENV="${EMSDK_ENV:-$HOME/emsdk/emsdk_env.sh}"
source "$EMSDK_ENV" >/dev/null 2>&1

[ -f build-wasm/CMakeCache.txt ] || emcmake cmake -S . -B build-wasm -DCMAKE_BUILD_TYPE=Release
emmake make -C build-wasm -j4

# Clear old output but keep dist/.vercel, which links to the Vercel project
mkdir -p dist
find dist -mindepth 1 -maxdepth 1 ! -name .vercel -exec rm -rf {} +
cp web/* dist/
cp build-wasm/khet-sdl.js build-wasm/khet-sdl.wasm dist/
echo "built dist/: $(ls dist | tr '\n' ' ')"
