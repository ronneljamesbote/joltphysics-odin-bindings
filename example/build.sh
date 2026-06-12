#!/usr/bin/env bash
set -eu

# Build the example.
# Run from the joltphysics-odin root directory, or cd there automatically.
cd "$(dirname "$0")/.."

if [ ! -d "vendor/joltc/build/static/lib" ]; then
    echo "Error: joltc not built. Run ./build_joltc.sh static first."; echo "  (Make sure vendor/joltc/ exists: git clone https://github.com/amerkoleci/joltc.git vendor/joltc)"
    exit 1
fi

JOLT_LIB="vendor/joltc/build/static/lib"

odin build example/basic.odin -file -out:example/basic \
    -extra-linker-flags:"-L$JOLT_LIB -ljoltc -lJolt -lstdc++ -lm -lpthread"

echo "Example built: example/basic"
