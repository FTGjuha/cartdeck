# CartDeck iOS source kit · 2026-12-24

[2551.0.12 distribution build / 2551.0.12 배포용 빌드](2551.0.12/README.md)

[2551.0.11 local release candidate / 2551.0.11 로컬 배포 후보](2551.0.11/README.md)

[2551.0.10 internal test build / 2551.0.10 내부 테스트 빌드](2551.0.10/README.md)

[2551.0.9 build instructions and source changes / 2551.0.9 소스 변경과 빌드 안내](2551.0.9/README.md)

[2551.0.8 build mapping and frontend command / 2551.0.8 빌드 안내](2551.0.8/README.md)

Use the **named assets** from [this release](https://github.com/FTGjuha/cartdeck/releases/tag/ios-source-2550.13.1-2551.0.7). GitHub's automatic repository ZIP contains the support site. Put the downloaded archives and SHA256SUMS in one directory. Check them with `shasum -a 256 -c SHA256SUMS` (missing assets are reported if you downloaded only a subset). Extract build-kit.tar.gz there. Keep separate work directories for the two builds.

Use macOS, Xcode 27.3, iPhoneOS SDK, Python 3, CMake, Ninja, Make and standard Apple build tools. The commands below assume a clean work directory without spaces. Read upstream licenses and review scripts before running them. No purchase, Apple account or developer signing key is needed to download sources.

```sh
set -eu
version=2551.0.7  # or 2550.13.1
base="$PWD"
work="$base/work-$version"
mkdir "$work"
tar xzf "frontend-$version.tar.gz" -C "$work"
for core in azahar ppsspp mame melondsds; do
  tar xzf "$core.tar.gz" -C "$work"
done
if [ "$version" = 2550.13.1 ]; then
  tar xzf gambatte.tar.gz -C "$work"
  (cd "$work" && bash "$base/recipes/gambatte.sh")
fi
(cd "$work" && python3 "$base/inputs.py" && python3 "$base/review-assets.py")
if [ "$version" = 2551.0.7 ]; then
  (cd "$work" && python3 "$base/vfpu.py")
fi
python3 rebuild-handheld-nes.py "$work"
python3 recipes/build.py "$work" clownmdemu bsnes gearsystem pcsx.rearmed mednafen.pce mupen64plus.next melondsds mame
python3 rebuild-ffmpeg.py "$work/ff-new"
(cd "$work" && bash "$base/recipes/psp.sh" && bash "$base/recipes/azahar.sh")
(cd "$work" && python3 "$base/install-modules.py")
```

Build the pinned MoltenVK revision following CARTDECK.md and the supplied change to MVKImage.mm. Stage the rebuilt framework executable at `$work/retroarch/pkg/apple/Frameworks/MoltenVK.xcframework/ios-arm64/MoltenVK.framework/MoltenVK`. Keep the license and plist. The frontend build script downloads libarchive 3.8.11 and verifies its pinned hash. You may set CARTDECK_LIBARCHIVE_TARBALL to the matching local archive.

```sh
(cd "$work" && bash "$base/frontend.sh" "$version")
```

For development devices use your own signing team, capabilities, app identifier, widget identifier and iCloud container. The original public identifiers also select app behavior in the source. When changing them update all associated comparisons, entitlements, product IDs and routes consistently. This kit contains no developer credentials or Apple services.

## Source boundaries and verification

* See upstream.tsv, baseline-dependencies.tsv and changes.txt. Baseline gitlinks record upstream history, including dependencies not enabled in iOS. The snapshots include changes. Use the recipes rather than resetting to the upstream commits. The two version TSV files identify pre-export archive executables, not downloads from Apple. The later internal build uses mGBA for GB/GBC/GBA. Gambatte applies only to 2550.13.1.
* Source for the app, widget, skin rendering tools, touch configurations and enabled cores is supplied separately from store branding and artwork. Unused platform examples, development documents, preview-only core metadata and personal signing settings have been omitted from the packaging where applicable. review-assets.py creates neutral, non-equivalent visual placeholders for compilation. It does not reproduce the retail appearance. Supply your own resources for play. inputs.py fetches hash-pinned files from the MAME and melonDS repositories including the open replacement BIOS files. vfpu.py fetches the 15 lookup tables used by the newer PSP integration. No commercial games or proprietary firmware are provided.
* To relink SoundTouch, edit azahar/externals/soundtouch and rebuild the azahar target from a clean build directory. For FFmpeg, edit the unpacked ff-new source, rebuild and install its libraries and headers, then rebuild the PPSSPP library against them. Use fresh output directories for substitutions. The PSP recipe builds the library target only. IOS_APP_STORE=OFF is a historical CMake setting for this target. The supplied FFmpeg 537ef3b0e3 source and settings apply to 2551.0.7. For 2550.13.1 they are a rebuild alternative. The five earlier library inputs match upstream. See [historical iOS scripts and verification limits](ffmpeg-2550.13.1/README.md).
* Both frontend archives were tested in unsigned arm64 Release builds with placeholder images, separately staged original modules and MoltenVK. Independent core rebuilds and relinking were tested separately. Five cores still differ in their code sections (Azahar, MAME, PC Engine, N64 and PSP). No claim of bit-identical reproduction or final licensing clearance is made. Use recipes/compare-build.py only as an alternate experiment for MAME, PC Engine and N64.
* For questions or missing source, email cartdeckemu@gmail.com with the version and component. This is an additional contact channel. No email is required for public downloads.
