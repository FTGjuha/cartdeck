# CartDeck iOS 1.0 · 2551.0.12

Follow the [2551.0.11 source instructions](https://github.com/FTGjuha/cartdeck/blob/d1fc9d22d24f30f39fb595ad6d5c3865e7ec9c38/source/2551.0.11/README.md) through the sync-description patch, including all previous source overlays. Skip the final frontend build command for that version. Set add12 to the absolute path of this directory. With the same work directory, run the following commands.

```sh
(cd "$work/retroarch" && git apply --check "$add12/resources.patch" && git apply "$add12/resources.patch")
(cd "$work" && bash "$add12/frontend.sh" 2551.0.12)
```

This supplement adds MAME source-file credits and shortens 11 Pro welcome strings in 9 languages. The 12 cores and MoltenVK use the same sources and settings as 2551.0.11. [SHA-256 references](2551.0.12.tsv) describe archived executables before export. Local paths, timestamps, placeholder artwork, signing and toolchain differences may change compiled output.

## 한국어

2551.0.11의 안내에 따라 이전 변경분과 동기화 안내 패치까지 적용하세요. 마지막 빌드 명령 대신 이 폴더의 절대 경로를 add12로 지정한 뒤 위 명령을 실행하세요. MAME 저작권 고지를 보강하고 9개 언어에서 Pro 환영 문구 11개를 줄였습니다. 해시는 내보내기 전 로컬 아카이브 기준입니다.
