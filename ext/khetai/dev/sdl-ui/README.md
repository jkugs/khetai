# Khet SDL3

## Overview

A Khet game built with SDL3. Uses KhetAI for moves. Can be compiled for WebAssembly using Emscripten.

---

## Controls

- **Mouse Click**: Select and move Silver piece
- **Arrow ← → Keys**: Rotate selected Silver piece
- **KhetAI**: Automatically makes a move after a Silver piece is moved or rotated
- **Spacebar or Tab**: Manually fire laser (does _not_ affect game state)
- **Enter**: Trigger a Red (AI) move (does affect game state)

### Mobile

- **Swipe Right or Left**: Turn selected Silver piece right or left
- **Swipe Up or Down**: Manually fire laser (does _not_ affect game state)

---

## Building & Running

All commands should be run from inside the `sdl-ui` directory.

SDL3 is a git submodule in `vendor/SDL`, pinned to a release and compiled as part of the build. Fetch it once after cloning:

```bash
git submodule update --init
```

On Linux, the desktop build also needs the X11/Wayland development packages listed in SDL's [README-linux](https://github.com/libsdl-org/SDL/blob/main/docs/README-linux.md).

### Desktop

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build/
./build/khet-sdl
```

### WASM

```bash
source ~/emsdk/emsdk_env.sh
emcmake cmake -S . -B build-wasm -DCMAKE_BUILD_TYPE=Release
emmake make -C build-wasm -j4
emrun --no_browser --port 8080 build-wasm
```

Then open [http://localhost:8080](http://localhost:8080) in your browser.

---

[Enjoy](https://khetai-blond.vercel.app)

<a href="https://khetai-blond.vercel.app">
  <img src="images/sdl-khet.png" alt="board" width="500">
</a>


---

## Deploying to Vercel

Vercel cannot build this (it needs emscripten), so deploy the prebuilt static output:

```bash
./build-web.sh                        # builds WASM, assembles dist/ from web/ + build-wasm/
python3 -m http.server 8000 -d dist   # optional local check
npx vercel deploy dist --prod
```

`build-web.sh` expects emsdk at `~/emsdk` (override with `EMSDK_ENV`). The page shell
(`index.html`, cursor, icon) lives in `web/`.
