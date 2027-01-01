#!/bin/bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
test ! -e azahar && test ! -e azbuild || exit 1
echo "e9288d691e6daba57d80e4a8d6b7f43bc5e2a8295d3fac1bdafe6e6c38017939  $1" | shasum -a 256 -c -
tar -xzf "$1"
(cd azahar && git apply --check "$here/nova.patch" && git apply "$here/nova.patch")
echo fa935b282e5423229db7a1674b7eb4ed8369b055 >azahar/GIT-COMMIT
echo unknown >azahar/GIT-TAG
bash "$here/core.sh"
