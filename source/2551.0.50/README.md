# CartDeck iOS 1.0.6 · 2551.0.50

This incremental source package builds on [2551.0.43](../2551.0.43/README.md). It adds controller and mouse guides and updates pointer handling, artwork matching, save previews and localization. It uses the same cores, artwork and license notices as 2551.0.40.

Start with the [2551.0.39 instructions](../2551.0.39/README.md) through the 2551.0.22 application patch and dolphin.sh. Do not run frontend.sh for .22, .39, .40 or .43. Use clean work and source directories. Keep the four numbered source directories side by side under an absolute directory named by src. Set work to the absolute workspace containing retroarch.

```sh
set -eu
for build in 2551.0.39 2551.0.40 2551.0.43 2551.0.50; do
  (cd "$src/$build" && shasum -a 256 -c SHA256SUMS)
done
for build in 2551.0.39 2551.0.40; do
  (cd "$work/retroarch" && git apply --check "$src/$build/update.patch" && git apply --whitespace=nowarn "$src/$build/update.patch")
  cp -R "$src/$build/assets/pkg" "$work/retroarch/"
done
(cd "$work/retroarch" && git apply --whitespace=nowarn "$src/2551.0.43/update.patch")
(cd "$work" && bash "$src/2551.0.50/frontend.sh")
```

The script applies this build’s patch, uses the [Dreamcast core source](../2551.0.39/Dreamcast-core-source.tar.gz) and builds the unsigned app. [Executable hashes](2551.0.50.tsv) describe the local distribution export before processing by Apple. Toolchains and signing can affect results.

1.0.6의 컨트롤러 및 마우스 안내·입력·표지·저장 미리보기 변경분입니다. 2551.0.22 앱 패치와 dolphin.sh까지 적용한 후 위 순서를 따르세요. 코어와 라이선스 고지는 이전 빌드와 동일합니다.
