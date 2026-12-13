#!/bin/bash
set -e

cd /src/YaneuraOu/source

EMCC_CFLAGS="-Wno-unused-command-line-argument \
  -sPTHREAD_POOL_SIZE=6 \
  -sINITIAL_MEMORY=512MB \
  -sMAXIMUM_MEMORY=512MB \
  -sALLOW_MEMORY_GROWTH=0 \
  -sSTACK_SIZE=4MB \
" make -j2 tournament \
  COMPILER=em++ \
  TARGET_CPU=WASM \
  YANEURAOU_EDITION=YANEURAOU_ENGINE_SFNN_ka2_2048_8_64_progress8 \
  PYTHON=python3 \
  EXTRA_LDFLAGS="--preload-file /work/engine@/" \
  TARGETDIR=/dist

rm -f /dist/.*.cmd

/emsdk/upstream/emscripten/node_modules/.bin/terser /work/usi.worker.js -c -m -o /dist/usi.worker.js

if [ -n "$HOST_UID" ] && [ -n "$HOST_GID" ]; then
  chown -R "$HOST_UID:$HOST_GID" /dist
fi
