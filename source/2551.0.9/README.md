# CartDeck iOS 1.0 · 2551.0.9

Local distribution build reference. This page does not indicate App Store availability.

Use the [named release assets](https://github.com/FTGjuha/cartdeck/releases/tag/ios-source-2550.13.1-2551.0.7) and [base instructions](../BUILD.md). Use a clean copy of the 2551.0.7 source set including the frontend, build kit and 12 cores. Use Xcode 27.3. The original frontend archive SHA-256 is 4fda4d775e9f207028a7cb173b190096a988803db70e23512d1899eedd07e651. This directory supplies the changes for 2551.0.9. Keep a copy outside the build tree.

1. After verifying the downloads and extracting the build kit, set `add` to the absolute path of this directory. At the root of the extracted kit run `cp -R "$add/overrides/." ./`. The overrides retain line information in Release builds and pin version labels.
2. Follow the base commands with version=2551.0.7 through the PSP and Azahar builds. Keep the FFmpeg and VFPU steps. Immediately **before** install-modules.py run `(cd "$work" && bash "$add/finish.sh" "$base")`. This pins Azahar and PSP version metadata, retains link-time objects, and copies the six frontend files under frontend/ to their matching paths. These update the notices and license list. No Gambatte module is used.
3. Run install-modules.py per the base instructions. For MoltenVK use the same revision, dependencies and patch in the kit's CARTDECK.md. Set `export XCODE_XCCONFIG_FILE="$add/molten.xcconfig"` only in the MoltenVK build shell. For the device package use `xcodebuild build -project MoltenVKPackaging.xcodeproj -scheme 'MoltenVK Package (iOS only)' -destination 'generic/platform=iOS'`. Stage the arm64 dynamic framework binary per the base guide. To keep local debugging information, run dsymutil on each original unstripped core dylib before clearing the build tree and retain the matching MoltenVK framework dSYM.
4. For the final unsigned app build run `(cd "$work" && bash "$add/frontend.sh" 2551.0.9)`. Use your own team and provisioning for device signing. The [TSV](2551.0.9.tsv) identifies the archived executables before export. Signing, build paths, dependencies and compiler versions can change the hashes. Byte-identical reproduction is not guaranteed.

## 한국어

2551.0.9 로컬 배포 후보의 소스와 빌드 방법입니다. 위 릴리스의 2551.0.7 소스와 빌드 도구에 이 디렉터리의 변경분을 적용하세요. 압축 해제 후 overrides를 복사하고, 코어 빌드 후 모듈 설치 직전에 finish.sh를 실행하세요. 앱의 변경 파일 6개는 frontend에 있습니다. MoltenVK는 위 설정으로 빌드하고 마지막 앱 빌드에는 이 폴더의 frontend.sh를 사용하세요. TSV는 내보내기 전 아카이브의 실행 파일 해시입니다.
