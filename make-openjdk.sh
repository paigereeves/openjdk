#!/bin/bash
set -e

# The directory of this script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# The directory of the binding
BINDING_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
BINDING_OPENJDK_DIR="$BINDING_DIR/openjdk"
PROFILE_DATA_DIR="/tmp/$USER/pgo-data"

make clean CONF=linux-x86_64-server-release
sh configure --disable-warnings-as-errors --with-debug-level=release --with-native-debug-symbols=internal
make CONF=linux-x86_64-server-release images

if [ -e "../objdump/"$1".txt" ]; then
    mv ../objdump/"$1".txt ../objdump/"$1".txt.old
fi

echo "push to lynx..."
echo "rsync -a build/linux-x86_64-server-release paiger@lynx.moma:~/build/$1/"
echo "making objdump..."
objdump -dSCl build/linux-x86_64-server-release/images/jdk/lib/server/libjvm.so &> ../objdump/"$1".txt
echo "rsync ../objdump/$1.txt paiger@lynx.moma:~/objdump/"