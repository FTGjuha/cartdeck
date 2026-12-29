# CartDeck iOS 1.0.4 candidate · 2551.0.22

Use the [1.0.3 instructions](../2551.0.18/README.md) through the 2551.0.18 patch, including all earlier overlays. Skip the last app build. Set add22 to the absolute path of this folder. Use a clean workspace. The Dolphin script requires Xcode and a fresh parallel-gx1 checkout or permission to clone it into the workspace.

```sh
(cd "$work/retroarch" && git apply --check "$add22/update.patch" && git apply "$add22/update.patch")
(cd "$work" && bash "$add22/dolphin.sh")
(cd "$work" && bash "$add22/frontend.sh" 2551.0.22)
```

[dolphin.patch](dolphin.patch) applies to [libretro/parallel-gx1 at 8ad5df3](https://github.com/libretro/parallel-gx1/tree/8ad5df3e782db549fcb06d2470c6aed402ff2f10). Retain upstream COPYING, LICENSES and notices including the GC font license. The helper copies the GC fonts, font notice and GameSettings from the pinned source. No game files or console dumps are required for the build. The app overlay includes the Wii touch configurations and their Python generator. CARTDECK_DOLPHIN_RELEASE=1 enables both systems for the main iOS target. Keep CARTDECK_GAMECUBE_PREVIEW=0. The other cores and MoltenVK are unchanged. [Archive hashes](2551.0.22.tsv) refer to the local signed archive before export, not a reproducibility guarantee.

1.0.3 패치까지 적용한 뒤 앱 빌드 대신 위 세 단계를 실행하세요. 돌핀 코어, 시스템별 설정과 글꼴, 앱 변경분 순으로 빌드합니다. 이전 버전의 나머지 코어와 MoltenVK는 그대로 사용합니다.
