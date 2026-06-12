#!/usr/bin/env bash
set -eu

# Build joltc and Jolt Physics for use with the Odin bindings.
# Usage: ./build_joltc.sh [static|shared]
#
# Outputs:
#   Static: vendor/joltc/build/static/lib/libjoltc.a  + libJolt.a
#   Shared: vendor/joltc/build/shared/lib/libjoltc.so (or .dylib on macOS)

LINKAGE="${1:-static}"

if [ ! -f "vendor/joltc/CMakeLists.txt" ]; then
    echo "vendor/joltc/ not found. Cloning joltc..."
    git clone https://github.com/amerkoleci/joltc.git vendor/joltc
fi

if ! command -v cmake &>/dev/null; then
    echo "Error: cmake is required but not found."
    exit 1
fi

BUILD_DIR="vendor/joltc/build/$LINKAGE"

mkdir -p "$BUILD_DIR"

if [ "$LINKAGE" = "shared" ]; then
    cmake -S vendor/joltc -B "$BUILD_DIR" \
        -DJPH_BUILD_SHARED=ON \
        -DCMAKE_BUILD_TYPE=Release \
        -DINTERPROCEDURAL_OPTIMIZATION=OFF \
        -DJPH_SAMPLES=OFF \
        -DJPH_TESTS=OFF
else
    cmake -S vendor/joltc -B "$BUILD_DIR" \
        -DJPH_BUILD_SHARED=OFF \
        -DCMAKE_BUILD_TYPE=Release \
        -DINTERPROCEDURAL_OPTIMIZATION=OFF \
        -DJPH_SAMPLES=OFF \
        -DJPH_TESTS=OFF
fi

cmake --build "$BUILD_DIR" --config Release --parallel "$(nproc 2>/dev/null || sysctl -n hw.logicalcpu 2>/dev/null || echo 4)"
