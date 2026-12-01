#!/bin/bash
set -e

echo "Building MMTk without PGO. Name: $1"
if [ -e "$PWD/build/linux-x86_64-server-release" ]; then
    make clean CONF=linux-x86_64-server-release
fi


BINDING_DIR="${BINDING_DIR:-/home/paiger/mmtk-dev/mmtk-openjdk}"
BINDING_OPENJDK_DIR="$BINDING_DIR/openjdk"
BINDING_MMTK_DIR="$BINDING_DIR/mmtk"
OPENJDK_DEBUG_LEVEL=release
OPENJDK_CONFIG=linux-x86_64-server-$OPENJDK_DEBUG_LEVEL

clean_binding_mmtk() {
  pushd "$BINDING_MMTK_DIR"
  cargo clean
  popd
}

clean_binding_mmtk

sh configure --disable-warnings-as-errors --with-debug-level=$OPENJDK_DEBUG_LEVEL --with-native-debug-symbols=none
make CONF=$OPENJDK_CONFIG THIRD_PARTY_HEAP=$BINDING_OPENJDK_DIR images

echo "Run following commands to push to lynx"
echo "rsync -a build/linux-x86_64-server-release paiger@lynx.moma:~/build/$1/"

