# CartDeck iOS 1.0.3 · 2551.0.18

Follow the [1.0.2 build steps](../2551.0.16/README.md) through the 2551.0.16 patch, including all earlier overlays. Skip the final frontend build. Set add18 to the absolute path of this folder.

```sh
(cd "$work/retroarch" && git apply --check "$add18/update.patch" && git apply "$add18/update.patch")
(cd "$work" && bash "$add18/frontend.sh" 2551.0.18)
```

This update covers backup creation, import and export, localized titles and language help, and 3DS NAND ZIP handling. The cores and MoltenVK remain unchanged. [Executable hashes](2551.0.18.tsv) refer to the local archive before export. Artwork, signing and build paths can affect the hashes.

1.0.2의 패치까지 순서대로 적용한 뒤 마지막 앱 빌드 명령 대신 위 두 명령을 실행하세요. add18은 이 폴더의 절대 경로입니다.
