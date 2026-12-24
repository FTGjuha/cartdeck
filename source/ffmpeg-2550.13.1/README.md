# PPSSPP FFmpeg · CartDeck 2550.13.1

[Source archives / 소스](https://github.com/FTGjuha/cartdeck/releases/tag/ios-source-2550.13.1-2551.0.7) · [Current rebuild instructions](../BUILD.md) · [Upstream historical revision](https://github.com/hrydgard/ppsspp-ffmpeg/tree/2f6023d14a09e6fc1babbb8b31231249719e9240)

This supplements the earlier notes in build-kit.tar.gz. All five historical iOS universal static archives match the upstream Git blobs at the linked revision. To verify those inputs run `shasum -a 256 -c /path/to/input-SHA256SUMS` from that upstream checkout. A relink using the existing PSP objects and those libraries matched 15 of 15 measured Mach-O sections of the archived PSP core. This verifies the link inputs. The original compiler environment and a source rebuild of those five binaries remain unverified.

For historical iOS sources unpack ffmpeg-537ef3b0e3.tar.gz in a separate directory. Copy ios-build.sh and shared_options.sh from here over the files at its root. Both scripts are unmodified upstream files. The [gas-preprocessor submodule](https://github.com/FFmpeg/gas-preprocessor/tree/36bacb4cba27003c572e5bf7a9c4dfe3c9a8d40d) is pinned at the same revision. The historical script targets obsolete architectures including armv7 and i386 and contains a literal `$(PWD)`. For current arm64 toolchains use the separate rebuild procedure in BUILD.md with a clean source tree. The input hashes apply only to the historical upstream archives.

기존 빌드 도구 모음의 설명을 보완합니다. 당시 사용한 iOS 정적 라이브러리 5개의 원본을 확인했습니다. 기존 PSP 오브젝트를 이 파일들과 다시 연결한 결과 측정한 15개 섹션이 모두 일치했습니다. 원래 컴파일 환경에서 라이브러리 5개를 소스부터 다시 만들어 검증하는 작업은 남아 있습니다.

당시 iOS 빌드 설정을 확인하려면 ffmpeg-537ef3b0e3.tar.gz를 별도 폴더에 풀고 이 폴더에 있는 두 셸 파일을 소스 최상위에 덮어쓰세요. 당시 스크립트에는 단종된 아키텍처가 포함되어 있습니다. 최신 arm64 빌드에는 새로 압축을 풀고 BUILD.md의 절차를 사용하세요.
