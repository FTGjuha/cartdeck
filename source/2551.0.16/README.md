# CartDeck iOS 1.0.2 · 2551.0.16

Follow the [1.0.1 build steps](../2551.0.15/README.md) including the earlier overlays and the bsnes update. Stop before the last frontend.sh invocation. Set add16 to the absolute path of this folder.

```sh
(cd "$work/retroarch" && git apply --check "$add16/update.patch" && git apply "$add16/update.patch")
(cd "$work" && bash "$add16/frontend.sh" 2551.0.16)
```

This update changes the frontend, save handling, controller options, imports, covers, cheats and localized messages. The bundled cores and MoltenVK use the same sources as 1.0.1. [Executable hashes](2551.0.16.tsv) describe the local archive before export. Artwork, signing and build paths can change binary hashes.

1.0.1의 bsnes 변경까지 적용한 뒤 마지막 앱 빌드 명령 대신 위 두 명령을 실행하세요. add16은 이 폴더의 절대 경로입니다. 해시는 내보내기 전 아카이브 기준입니다.
