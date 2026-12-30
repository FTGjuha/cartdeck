# CartDeck iOS 1.0.5 · 2551.0.43

This incremental source package adds Dreamcast mouse and light gun input, updates local controller assignment, system lists and localized settings, and protects saves during deletion and restoration. It uses the same cores, artwork and license notices as 2551.0.40.

Start with the [2551.0.39 instructions](../2551.0.39/README.md) through the 2551.0.22 application patch and dolphin.sh. Do not run frontend.sh for .22, .39 or .40. Use clean work and source directories. Keep the three numbered source directories side by side under an absolute directory named by src. Set work to the absolute workspace containing retroarch.

```sh
set -eu
for build in 2551.0.39 2551.0.40 2551.0.43; do
  (cd "$src/$build" && shasum -a 256 -c SHA256SUMS)
done
for build in 2551.0.39 2551.0.40; do
  (cd "$work/retroarch" && git apply --check "$src/$build/update.patch" && git apply --whitespace=nowarn "$src/$build/update.patch")
  cp -R "$src/$build/assets/pkg" "$work/retroarch/"
done
(cd "$work" && bash "$src/2551.0.43/frontend.sh")
```

The script applies this build’s patch, uses the [Dreamcast core source](../2551.0.39/Dreamcast-core-source.tar.gz) and builds the unsigned app. [Executable hashes](2551.0.43.tsv) describe the local distribution export before processing by Apple. Toolchains and signing can affect results.

1.0.5의 입력·설정·저장 보호 변경분입니다. 2551.0.22 앱 패치와 dolphin.sh까지 적용한 후 위 순서를 따르세요. 코어와 라이선스 고지는 이전 빌드와 동일합니다.
