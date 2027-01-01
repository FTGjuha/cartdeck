#!/bin/bash
set -euo pipefail
d=$(cd "$(dirname "$0")" && pwd)
test -d retroarch/pkg/apple/iOS/modules
test -s nova/azbuild/bin/Release/azahar_libretro.dylib
test ! -d core
tar xzf "$d/../2551.0.39/Dreamcast-core-source.tar.gz"
bash core/font-source/rebuild.sh
bash core/build.sh
mods=retroarch/pkg/apple/iOS/modules
cp core/flycast-ios/flycast_libretro.dylib "$mods/flycast_libretro_ios.dylib"
cp nova/azbuild/bin/Release/azahar_libretro.dylib "$mods/NewNeo_libretro_ios.dylib"
install_name_tool -id '@rpath/NewNeo.framework/NewNeo' "$mods/NewNeo_libretro_ios.dylib"
zstd="$PWD/nova/azbuild/externals/zstd/build/cmake/lib/libzstd.a"
test -s "$zstd"
chmod +x retroarch/pkg/apple/threeds-skin-src/render-dc.sh
cd retroarch
xcodebuild -jobs 5 -project pkg/apple/RetroArch_iOS13.xcodeproj -scheme 'RetroArch iOS Release' -configuration Release -sdk iphoneos -destination generic/platform=iOS -derivedDataPath "$PWD/../Derived" MARKETING_VERSION=1.0.7 CURRENT_PROJECT_VERSION=2551.0.52 CARTDECK_DOLPHIN_RELEASE=1 CARTDECK_DC_RELEASE=1 CARTDECK_GAMECUBE_PREVIEW=0 "OTHER_LDFLAGS=\$(inherited) $zstd" "HEADER_SEARCH_PATHS=\$(inherited) $PWD/../nova/azahar/externals/zstd/lib" CODE_SIGNING_ALLOWED=NO CODE_SIGN_IDENTITY=- archive -archivePath "$PWD/../Release.xcarchive"
