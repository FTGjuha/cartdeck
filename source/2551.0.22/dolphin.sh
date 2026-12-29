#!/bin/bash
set -eu
patchdir=$(cd "$(dirname "$0")" && pwd)
test -d retroarch/pkg/apple/iOS/modules
dest="$PWD/retroarch/pkg/apple"
if ! test -d parallel-gx1; then git clone https://github.com/libretro/parallel-gx1.git parallel-gx1; fi
cd parallel-gx1
git checkout --detach 8ad5df3e782db549fcb06d2470c6aed402ff2f10
git apply --check "$patchdir/dolphin.patch"
git apply "$patchdir/dolphin.patch"
make -j5 platform=ios-arm64 IOS_MINVER=18.0
install_name_tool -id @rpath/dolphin.libretro.framework/dolphin.libretro parallel_gx1_libretro_ios.dylib
cp parallel_gx1_libretro_ios.dylib "$dest/iOS/modules/dolphin_libretro_ios.dylib"
sys="$dest/multisystem/dolphin-emu/Sys"
mkdir -p "$sys/GC"
cp Data/Sys/GC/font{_japanese.bin,_western.bin,-licenses.txt} "$sys/GC/"
cp -R Data/Sys/GameSettings "$sys/"
