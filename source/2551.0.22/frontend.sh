#!/bin/bash
set -eu
case "$1" in 2551.0.22) ;; *) exit 2;; esac
cd retroarch
xcodebuild -jobs 5 -project pkg/apple/RetroArch_iOS13.xcodeproj -scheme 'RetroArch iOS Release' -configuration Release -sdk iphoneos -destination generic/platform=iOS -derivedDataPath "$PWD/../Derived" MARKETING_VERSION=1.0.4 CARTDECK_DOLPHIN_RELEASE=1 CURRENT_PROJECT_VERSION="$1" CARTDECK_GAMECUBE_PREVIEW=0 CODE_SIGNING_ALLOWED=NO CODE_SIGN_IDENTITY=- build
