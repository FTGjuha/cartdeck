# CartDeck iOS 1.0 · 2551.0.11

This source supplement describes a local release candidate. Follow the [2551.0.10 instructions](../2551.0.10/README.md) including the linked base kit and overlays. Apply the 2551.0.10 restore-cancellation patch, then stop before the final frontend build command. Set add11 to the absolute path of this directory. Apply this new patch once and run the following build.

```sh
(cd "$work/retroarch" && git apply --check "$add11/sync-description.patch" && git apply "$add11/sync-description.patch")
(cd "$work" && bash "$add11/frontend.sh" 2551.0.11)
```

The patch updates 31 localizations and fallback text for sync and save limits. The 12 cores and MoltenVK use the same sources and settings as 2551.0.10. [SHA-256 references](2551.0.11.tsv) identify local archived executables before export. Unsigned builds with placeholder art can differ due to paths, timestamps, toolchain, resources and signing. This package makes no claim of byte-for-byte reproducibility or App Store availability.

## 한국어

로컬 배포 후보의 변경분입니다. 2551.0.10 안내에 따라 기본 소스와 이전 변경분을 준비하고 구매 복원 취소 패치까지 적용하세요. 마지막 빌드 명령을 실행하기 전에 이 폴더의 절대 경로를 add11에 지정하고 위 두 명령을 실행하세요. 31개 언어와 기본 안내에서 동기화 방식과 저장 개수 설명을 수정했습니다. 코어 12개와 MoltenVK는 그대로입니다. 해시는 내보내기 전 로컬 아카이브 기준입니다.
