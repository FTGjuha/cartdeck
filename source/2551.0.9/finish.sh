#!/bin/bash
# Run inside the work directory after building the cores, before install-modules.py.
set -eu
add="$(cd "$(dirname "$0")" && pwd)"
base="$1"
printf '%s\n' fa935b282e5423229db7a1674b7eb4ed8369b055 > azahar/GIT-COMMIT
printf '%s\n' unknown > azahar/GIT-TAG
cmake -S azahar -B azbuild
python3 "$add/fix-lto.py" azahar melondsds
python3 "$add/gear.py" "$base"
sed -i '' 's/"unknown"/"v1.20.4"/;s/GIT_VERSION_NO_UPDATE 0/GIT_VERSION_NO_UPDATE 1/' pspbuild/git-version.cpp
cmake --build pspbuild --target ppsspp_libretro -j4
cp -R "$add/frontend/." retroarch/
