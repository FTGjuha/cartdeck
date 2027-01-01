# CartDeck iOS 1.0.7 candidate · 2551.0.52

This local source supplement builds on the existing CartDeck release assets and source directory. The build number identifies a candidate. Use Xcode with the iOS SDK, bash, CMake, Ninja and Python 3 on Apple Silicon. Download and verify the [base assets](https://github.com/FTGjuha/cartdeck/releases/tag/ios-source-2550.13.1-2551.0.7) against the [published checksums](../SHA256SUMS). Keep this directory under source/2551.0.52, next to the previous versions.

1. Follow [2551.0.9](../2551.0.9/README.md) including the build kit, 2551.0.7 frontend, original Azahar, dependencies, module installation and MoltenVK. Stop before the final frontend build. Preserve the original Azahar module. Use a clean work tree. Set base to the verified archive directory, work to the build workspace and src to the source directory, all absolute paths.
2. Apply the frontend sequence below once. It includes corrections for missing test, firmware and license inputs and the core catalog layout in the older patches. It restores the four component notices and their menu entries from the verified base kit and notices.patch. It includes the .39 and .40 assets. Do not run intermediate frontend patches separately. Also run the bsnes core commands in [2551.0.15](../2551.0.15/README.md) from mkdir through strip inclusive, with add15 pointing to that version. Skip its frontend patch and app build.
3. Build Dolphin with the existing pinned recipe, then build Nova3DS from a second extraction of the base Azahar archive. The legacy framework name NewNeo preserves the runtime path. The new core uses the base archive plus nova.patch, including the R88 save changes. Its zstd headers and static library also serve the frontend. Build the app from a fresh Derived directory. The last script builds Flycast and creates an unsigned archive.

```sh
set -eu
add="$src/2551.0.52"
(cd "$add" && shasum -a 256 -c SHA256SUMS)
cd "$work"
bash "$add/apply.sh" "$base"
# Run the .15 bsnes core commands described above.
bash "$src/2551.0.22/dolphin.sh"
mkdir nova
(cd nova && bash "$add/nova.sh" "$base/azahar.tar.gz")
bash "$add/frontend.sh"
```

Nova3DS is a modified Azahar build. See the original source copyright notices, LICENSE.txt and per-component licenses in externals. The app includes the updated acknowledgments. For licensing and relinking see [LICENSES](../LICENSES.md) and [BUILD](../BUILD.md). For example, modify the extracted nova/azahar sources and rerun core.sh from nova, then rebuild the app in a fresh output directory using those libraries. Build paths, debug information and signing can change binary hashes.

Nova3DS와 기존 Azahar를 함께 빌드하는 소스 보완분입니다. 기존 공개 패치의 누락 입력을 보완합니다. 게임, 개인 저장 및 서명 자료는 포함하지 않습니다.

The optional update sheet illustration is separate from the executable. The build script generates a neutral 640 × 320 chip diagram at pkg/apple/multisystem/Nova3DS.png. Replace it with your own PNG before building if desired. All card logic, interface strings and build steps are included. See [branding guidance](../../BRANDING.md).
