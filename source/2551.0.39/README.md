# CartDeck iOS 1.0.5 · 2551.0.39

This increment adds Dreamcast, on-device multiplayer controls, BIOS guidance, touch feedback changes and updated localizations. It targets arm64 iOS 18+. No game, console dump or signing material is required.

1. Follow the [1.0.4 build instructions](../2551.0.22/README.md) in a clean workspace through the 2551.0.22 frontend patch and dolphin.sh. Include the earlier overlays and dependencies. Skip the last frontend.sh step for 2551.0.22.
2. Set work to the absolute path of the workspace containing retroarch, with no existing core directory. Set add39 to the absolute path of this directory. Use an Apple Silicon Mac with Xcode, CMake, Ninja, Python 3, pkg-config and FreeType 2.
3. Verify the files and build the unsigned archive.

```sh
(cd "$add39" && shasum -a 256 -c SHA256SUMS)
(cd "$work" && bash "$add39/frontend.sh")
```

The script applies update.patch once, copies the skin assets, extracts [Dreamcast sources](Dreamcast-core-source.tar.gz), checks the replacement font, builds the Flycast interpreter and archives the frontend. The Flycast sources already include the changes documented in core/interpreter.patch and core/pipeline-ios.patch. See core/README.md, core/NOTICES.txt and the retained license files for the individual components. Flycast [upstream revision](https://github.com/flyinghead/flycast/tree/fca27f0acddac84e997ecf4bfb2e6e12a8df8ecc) is used under GPLv3 with component-specific terms. The other cores and MoltenVK are unchanged from 2551.0.22. [SHA-256 reference](2551.0.39.tsv) covers executable files from the local signed IPA before Apple processing. Signing and toolchain differences can change these hashes.

1.0.4 빌드 안내에서 앱 패치와 dolphin.sh까지 적용한 뒤 마지막 앱 빌드를 생략하세요. 위 명령으로 변경분을 검증하고 드림캐스트 코어와 서명하지 않은 앱을 빌드할 수 있습니다. 코어 소스에는 수정 사항이 이미 반영되어 있습니다. 개별 라이선스와 고지는 압축 안의 core/NOTICES.txt와 각 소스에 있습니다.
