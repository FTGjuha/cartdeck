# CartDeck iOS 1.0 · 2551.0.10

This is a source supplement for internal testing. Use the [2551.0.9 source and build steps](../2551.0.9/README.md) through step 3. The base kit, 12 cores, MoltenVK, third-party notices, release settings and dependency versions remain the same. This supplement changes the purchase restoration callback and presentation in two files. Cancelling Apple authentication leaves the current membership unchanged and dismisses the busy indicator without showing a connection error.

Apply the patch **once** after the 2551.0.9 overlay has been installed. Set `add10` to the absolute path of this directory. For the last step use this directory's frontend.sh in place of the previous version.

```sh
(cd "$work/retroarch" && git apply --check "$add10/restore-cancellation.patch" && git apply "$add10/restore-cancellation.patch")
(cd "$work" && bash "$add10/frontend.sh" 2551.0.10)
```

[SHA-256 reference](2551.0.10.tsv) covers the local archived executables before export. The scripts support unsigned compilation with placeholder artwork. Local paths, timestamps, compiler configuration and signing can affect the binaries. Apple distribution and the developer's signing credentials are separate from this source package.

## 한국어

내부 테스트용 2551.0.10의 변경분입니다. 2551.0.9 안내의 3단계까지 마친 뒤 이 폴더의 절대 경로를 add10에 지정하고 위 명령을 실행하세요. 구매 복원 시 인증을 취소하면 기존 권한을 유지하고 대기 표시를 해제합니다. 12개 코어와 MoltenVK의 빌드 방법은 이전 버전과 같습니다. 해시는 내보내기 전 로컬 아카이브 기준입니다.
