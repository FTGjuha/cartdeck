# CartDeck 1.0 · Source and license scope / 소스 제공 범위

[Downloads / 파일 받기](https://github.com/FTGjuha/cartdeck/releases/tag/ios-source-2550.13.1-2551.0.7) · [Build instructions](BUILD.md)

Select the archive that matches the build number shown in the app. 2550.13.1 contains 13 cores. 2551.0.7 contains 12. The latter removes Gambatte and uses mGBA for GB, GBC and GBA. Upstream links identify provenance. The named archives contain modified source. Per-file notices, exceptions and compatible license options remain applicable. Historical notices inside the snapshots describe those versions and are supplemented by this guide. No blanket relicensing of third-party code is intended.

## Distribution map

|Component|License evidence and scope|
|---|---|
|RetroArch and integrated CartDeck app|[GPL v3](https://opensource.org/license/gpl-3.0) §§1, 5–6. retroarch.c offers v3 or later. Integrated app changes are supplied under GPL v3, including UI, save and synchronization logic, the membership integration, Apple build configuration and scripts. The modified RetroArch widget source is included because of its origin.|
|Azahar|GPL v3 basis for the combined core. src/core/core.cpp offers v3 or later. Keep the GPL v2 or later notices on older files and the distinct terms of third-party code, including FAAD2.|
|melonDS DS and melonDS, bsnes, Gearsystem|GPL v3 or later project or file notices. Include the modified source and applicable dependencies.|
|Gambatte|[GPL v2](https://opensource.org/license/gpl-2.0) §§2–3. Treat the v2-only notice in libgambatte/src/cpu.cpp as binding. Earlier build only. Providing source does not settle compatibility with a GPL v3 frontend.|
|Nestopia, PCSX-ReARMed, PPSSPP, Mupen64Plus-Next, Beetle PCE|GPL v2 family. Preserve v2-or-later options where stated in file headers. No blanket upgrade of all files or plugins. Include the respective source trees and build recipes.|
|MAME|[MAME licensing](https://docs.mamedev.org/license.html) identifies the project as GPL v2 or later. The pinned COPYING refers to v2. Keep both records and component terms. See docs/legal, notices/mame, notices/mame-components.txt and recipes/mame-sources.txt for the selected build. Individual license and combination questions remain open.|
|ClownMDEmu|[AGPL v3](https://opensource.org/license/agpl-v3) or later. Source for conveyed copies includes the common core and dependencies. Section 13 also covers remote interaction with a modified program when applicable.|
|mGBA|[MPL 2.0](https://www.mozilla.org/en-US/MPL/2.0/) §§1, 3. The covered source, including modifications in src/gba/savedata.c and src/platform/libretro/libretro.c, is provided under the MPL. Independent files do not become MPL-covered solely by aggregation.|
|SoundTouch, FFmpeg|[LGPL 2.1](https://opensource.org/license/lgpl-2-1) §§4–6 and later versions where permitted. SoundTouch is in the Azahar tree. FFmpeg source and configuration are separate. Rebuild and relink from source as described in BUILD.md. The five earlier libraries match upstream. See [historical scripts and rebuild limits](ffmpeg-2550.13.1/README.md). Modification for personal use and reverse engineering to debug those modifications are not restricted by this guide.|
|MoltenVK|[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0) §4. Retain copyright, license and applicable NOTICE text. CartDeck modified MVKImage.mm for presentation callback lifetime handling. Patch, pin and recipe supplied for rebuilding.|
|libarchive, zlib, libpng, zstd, stb and other permissive components|Preserve applicable notices, attribution, conditions, disclaimers and alteration notices. No general requirement to disclose independent app code follows from these licenses alone. See the bundled license texts and upstream file headers.|

## 한국어 요약

- GPL·AGPL이 적용되는 앱과 코어는 배포한 버전에 맞는 수정 소스, 관련 인터페이스, 빌드와 설치에 필요한 스크립트를 함께 제공하는 방식으로 정리했습니다. 앱에 통합된 화면 코드·저장·구매 권한 처리와 기존 RetroArch 위젯 수정분도 포함됩니다. 적용되는 경우 GPL v3 제6조의 설치 정보와 AGPL 제13조의 원격 이용자 소스 제공 요건도 별도 검토해야 합니다.
- MPL은 적용된 파일과 그 수정분이 중심입니다. LGPL 라이브러리는 수정 후 다시 연결할 수 있도록 관련 소스와 빌드 방법을 제공합니다. Apache·BSD·MIT·Zlib 계열은 각각의 고지, 변경 표시, 조건 유지 의무를 따릅니다.
- 앱 서명용 개인 키, 사용자 자료, 상업 게임, 독점 펌웨어, 마케팅 자료와 독립 브랜딩 원본은 이 묶음에 포함하지 않았습니다. 컴파일용 대체 이미지와 터치 스킨 생성 소스가 들어 있습니다. [기존 FFmpeg 라이브러리의 소스 재빌드](ffmpeg-2550.13.1/README.md)와 라이선스 조합은 검토가 남아 있습니다. 이 자료는 모든 배포 조건이 충족되었다는 보증이 아닙니다.

Questions and missing materials / 누락된 파일 문의: cartdeckemu@gmail.com
