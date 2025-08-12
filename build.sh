#!/bin/bash
set -euo pipefail

rm -rf build
mkdir -p build

# fix me, should use cmake variables
cp -f local_options ./fluffos/src/

cd build
cmake ../fluffos -DPACKAGE_UIDS=OFF

make install
cd ..
