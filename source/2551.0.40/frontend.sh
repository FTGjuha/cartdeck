#!/bin/bash
set -eu
d=$(cd "$(dirname "$0")" && pwd)
( cd retroarch && git apply --check "$d/update.patch" && git apply --whitespace=nowarn "$d/update.patch" )
cp -R "$d/assets/pkg" retroarch/
chmod +x retroarch/pkg/apple/threeds-skin-src/render-dc.sh
test -d core/flycast || tar -xzf "$d/../2551.0.39/Dreamcast-core-source.tar.gz"
bash core/font-source/rebuild.sh
bash core/build.sh
cp core/flycast-ios/flycast_libretro.dylib retroarch/pkg/apple/iOS/modules/flycast_libretro_ios.dylib
cd retroarch
xcodebuild -jobs 5 -project pkg/apple/RetroArch_iOS13.xcodeproj -scheme 'RetroArch iOS Release' -configuration Release -sdk iphoneos -destination generic/platform=iOS -derivedDataPath "$PWD/../Derived" MARKETING_VERSION=1.0.5 CARTDECK_DOLPHIN_RELEASE=1 CARTDECK_DC_RELEASE=1 CARTDECK_GAMECUBE_PREVIEW=0 CURRENT_PROJECT_VERSION=2551.0.40 CODE_SIGNING_ALLOWED=NO CODE_SIGN_IDENTITY=- archive -archivePath "$PWD/../Release.xcarchive"
