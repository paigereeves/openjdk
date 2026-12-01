#!/bin/bash
set -e

echo "Building MMTk using PGO (MMTK_PLAN=$1). Name: $2"
if [ -e "$PWD/build/linux-x86_64-server-release" ]; then
    make clean CONF=linux-x86_64-server-release
fi

bash ../mmtk-openjdk/.github/scripts/pgo-build.sh $1
if [ -e "../objdump/"$2".txt" ]; then
    mv ../objdump/"$2".txt ../objdump/"$2".txt.old
fi
echo "push to lynx..."
echo "rsync -a build/linux-x86_64-server-release paiger@lynx.moma:~/build/$2/"

echo "making objdump..."
objdump -dSCl build/linux-x86_64-server-release/jdk/lib/server/libmmtk_openjdk.so &> ../objdump/"$2".txt
echo "rsync ../objdump/$2.txt paiger@lynx.moma:~/objdump/"

