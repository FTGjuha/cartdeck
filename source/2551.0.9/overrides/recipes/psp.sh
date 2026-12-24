#!/bin/sh
# Run at the root containing freshly extracted ppsspp/ and ff-new/ from rebuild-ffmpeg.py.
set -eu
test -f ppsspp/CMakeLists.txt
test -d ff-new/ios/arm64/lib
make -C ff-new install-headers
mkdir -p ppsspp/ffmpeg/ios/universal
cp -R ff-new/ios/arm64/lib ff-new/ios/arm64/include ppsspp/ffmpeg/ios/universal/
cmake -G Ninja -S ppsspp -B pspbuild -DCMAKE_TOOLCHAIN_FILE="$PWD/ppsspp/cmake/Toolchains/ios.cmake" -DCMAKE_BUILD_TYPE=Release '-DCMAKE_C_FLAGS_RELEASE=-O3 -DNDEBUG -gline-tables-only' '-DCMAKE_CXX_FLAGS_RELEASE=-O3 -DNDEBUG -gline-tables-only' '-DCMAKE_OBJC_FLAGS_RELEASE=-O3 -DNDEBUG -gline-tables-only' '-DCMAKE_OBJCXX_FLAGS_RELEASE=-O3 -DNDEBUG -gline-tables-only' -DIOS_PLATFORM=OS -DCMAKE_OSX_ARCHITECTURES=arm64 -DCMAKE_OSX_DEPLOYMENT_TARGET=18.0 -DIPHONEOS_DEPLOYMENT_TARGET=18.0 -DLIBRETRO=ON -DIOS_APP_STORE=OFF -DUSE_FFMPEG=ON -DCMAKE_POLICY_VERSION_MINIMUM=3.5
cmake --build pspbuild --target ppsspp_libretro -j4
