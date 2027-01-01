#!/bin/bash
set -euo pipefail
d=$(cd "$(dirname "$0")" && pwd)
pub=$(dirname "$d")
base=$(cd "$1" && pwd)
test -d retroarch
cd retroarch
git apply --whitespace=nowarn "$d/prerequisites.patch"
for f in 10/restore-cancellation 11/sync-description 12/resources 15/update 16/update 18/update 22/update 39/update 40/update 43/update 50/update; do
  git apply --whitespace=nowarn "$pub/2551.0.$f.patch"
  case "$f" in 39/update|40/update) cp -R "$pub/2551.0.${f%/*}/assets/pkg" ./ ;; esac
done
git apply --whitespace=nowarn "$d/update.patch"
git apply --whitespace=nowarn "$d/notices.patch"
for f in FAAD2.txt SoundTouch-LGPL.txt libarchive.txt; do
  cp "$base/notices/$f" pkg/apple/multisystem/licenses/
done
git apply --whitespace=nowarn "$d/card.patch"
python3 "$d/placeholder.py" pkg/apple/multisystem/Nova3DS.png
