#!/usr/bin/env bash
# Build ShoulderCam.dll with mingw-w64 (Arch: pacman -S mingw-w64-gcc), into dist/ next to its config.ini.
#   ./build.sh          release build
set -euo pipefail
cd "$(dirname "$0")"

CXX=x86_64-w64-mingw32-g++
WINDRES=x86_64-w64-mingw32-windres
command -v "$CXX" >/dev/null || { echo "$CXX not found: install mingw-w64-gcc" >&2; exit 1; }

# glm (header-only maths library), pinned; fetched once into build/
GLM_TAG=1.0.1
if [[ ! -f build/glm/glm/glm.hpp ]]; then
    rm -rf build/glm
    git clone -q --depth 1 --branch "$GLM_TAG" https://github.com/g-truc/glm.git build/glm
fi

mkdir -p build dist
(cd src && "$WINDRES" -O coff ShoulderCam.rc -o ../build/resource.o)

"$CXX" -std=c++17 -O2 -shared -o dist/ShoulderCam.dll \
    -Isrc/include -Ibuild/glm \
    -DWIN32_LEAN_AND_MEAN -DGLM_ENABLE_EXPERIMENTAL \
    -msse4.1 -fno-strict-aliasing -Wno-unknown-pragmas \
    src/dllmain.cpp src/data.S src/offset.S build/resource.o \
    -static -static-libgcc -static-libstdc++ -s \
    -lversion -lxinput -lpsapi

cp src/config.ini dist/config.ini
echo "built: $(du -h dist/ShoulderCam.dll | cut -f1) dist/ShoulderCam.dll"
