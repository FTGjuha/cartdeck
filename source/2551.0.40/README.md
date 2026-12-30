# CartDeck iOS 1.0.5 · 2551.0.40

This replacement build updates the Dreamcast, Game Gear, Game Boy Color, PlayStation and PSP dock artwork. It also includes Dreamcast preview images and the wireframe START button. No core changes.

Follow the [2551.0.39 instructions](../2551.0.39/README.md) through the 2551.0.22 patch and dolphin.sh. Use the same tools and base sources. Do not run the final frontend.sh script for .22 or .39. Keep the two source directories side by side. Set add39 and add40 to their absolute paths, and work to the clean workspace containing retroarch. Use a fresh destination without a core folder or Release.xcarchive.

```sh
(cd "$add39" && shasum -a 256 -c SHA256SUMS)
(cd "$add40" && shasum -a 256 -c SHA256SUMS)
(cd "$work/retroarch" && git apply --check "$add39/update.patch" && git apply --whitespace=nowarn "$add39/update.patch")
cp -R "$add39/assets/pkg" "$work/retroarch/"
(cd "$work" && bash "$add40/frontend.sh")
```

The script applies this increment and reuses the [unchanged Dreamcast sources and notices](../2551.0.39/Dreamcast-core-source.tar.gz). See [executable hashes](2551.0.40.tsv) for the signed local IPA before Apple processing. Signing and build tools can change these hashes. The updated full.py is included for regenerating the wireframe configurations. The generated files already ship in the patch.

1.0.5 교체 빌드의 스킨 변경분입니다. 2551.0.22의 앱 패치와 dolphin.sh까지 적용하고 위 순서로 두 버전의 변경분을 적용하세요. 코어 소스와 고지는 2551.0.39와 같습니다.
