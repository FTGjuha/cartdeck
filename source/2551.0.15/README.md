# CartDeck iOS 1.0.1 · 2551.0.15

Follow the [2551.0.12 source instructions](../2551.0.12/README.md) through the resources patch, including all earlier overlays. Skip that version's final frontend build. Set add15 to this folder's absolute path. Keep base pointing to the extracted build kit. Use a fresh directory for the updated bsnes core.

```sh
(cd "$work/retroarch" && git apply --check "$add15/update.patch" && git apply "$add15/update.patch")
mkdir "$work/core15"
tar xzf "$base/bsnes.tar.gz" -C "$work/core15"
(cd "$work/core15/bsnes" && git apply --check "$add15/bsnes-frame.patch" && git apply "$add15/bsnes-frame.patch")
python3 "$base/recipes/build.py" "$work/core15" bsnes
mod="$work/retroarch/pkg/apple/iOS/modules/bsnes_libretro_ios.dylib"
cp "$(find "$work/core15/bsnes" -name '*libretro*.dylib' -type f)" "$mod"
chmod 755 "$mod"
install_name_tool -id @rpath/bsnes.libretro.framework/bsnes.libretro "$mod"
xcrun strip -S -x "$mod"
(cd "$work" && bash "$add15/frontend.sh" 2551.0.15)
```

Changes cover restore undo, usage-limit notices, audio transitions, bsnes frame output and archive importing. The libarchive patch is in the frontend build script. Other core sources are unchanged. [SHA-256 references](2551.0.15.tsv) are for the local archive before export. Local signing and artwork can change the resulting binary.

2551.0.12의 리소스 패치까지 적용하고 마지막 앱 빌드 대신 위 절차를 따르세요. 새 bsnes는 별도 폴더에서 빌드합니다. 해시는 내보내기 전 아카이브 기준입니다.
