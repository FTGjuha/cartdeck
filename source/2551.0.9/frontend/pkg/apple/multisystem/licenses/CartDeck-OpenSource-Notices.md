# CartDeck Open Source & Third-Party Notices

CartDeck is built on open-source emulation technology and respects the licenses of all upstream authors. Component notices and license texts are bundled in `multisystem/licenses/` inside this application and can be viewed directly in **App Settings → Open Source Licenses**.

---

## Frontend & Graphics Layer

- **RetroArch (libretro frontend)** — GNU General Public License v3.0 (`GPL-3.0`)
  - Notice file: `RetroArch-GPL-3.0.txt`
  - Upstream: https://github.com/libretro/RetroArch
- **MoltenVK (Vulkan-on-Metal portability layer)** — Apache License 2.0 (`Apache-2.0`)
  - Upstream: https://github.com/KhronosGroup/MoltenVK/tree/49b97f26ae013b9e5bfb3098ee5dea5e4f58e9e8
  - MoltenVK 1.3.0 with a CartDeck presentation callback change. See `MoltenVK.txt`.
- **libarchive / zstd / zlib / libpng / stb / minizip** — Permissive BSD / MIT / Zlib licenses
  - Used for ROM archive inspection/extraction, shader cache compression, and image handling.

---

## Bundled Libretro Cores (12 Open-Source Cores / 17 Systems)

| Core | Systems | License | Notice File | Pinned Upstream Source |
| --- | --- | --- | --- | --- |
| **Azahar** | Nintendo 3DS | GPL v3 (see per-file notices) | `Azahar-GPL-3.0.txt`, `Azahar-GPL-2.0.txt` | https://github.com/azahar-emu/azahar |
| **mGBA** | GB, GBC, GBA | `MPL-2.0` | `mGBA-MPL-2.0.txt` | https://github.com/mgba-emu/mgba/tree/affc86e4c07b6e1e8363e0bc1c5ffb813a2e32c9 |
| **melonDS DS** | Nintendo DS | `GPL-3.0-or-later` | `melondsds.txt` | https://github.com/JesseTG/melonds-ds/tree/33c48260402865ef77667487528efd5ca7ce1233 |
| **Nestopia** | NES, FDS | `GPL-2.0` | `nestopia.txt` | https://github.com/libretro/nestopia/tree/51ad831fcd9f10a02dcb0cbf398c2cd1b028765e |
| **bsnes** | SNES | `GPL-3.0` | `bsnes.txt` | https://github.com/libretro/bsnes-libretro/tree/b51612a74c4ff4b91aa55eb094940d9d848e0e96 |
| **ClownMDEmu** | Mega Drive / Genesis | `AGPL-3.0-or-later` | `clownmdemu.txt` | https://github.com/Clownacy/clownmdemu-libretro/tree/7770bd40d73f6ea532dab580ad3b51b0f414f6c4 |
| **Gearsystem** | Master System, Game Gear, SG-1000 | `GPL-3.0` | `gearsystem.txt` | https://github.com/drhelius/Gearsystem/tree/684908d266fc1fdb1f9835f4c3f06d0a32b3a581 |
| **PCSX-ReARMed** | PlayStation (PS1) | `GPL-2.0-or-later` | `pcsx.rearmed.txt` | https://github.com/libretro/pcsx_rearmed/tree/0f544ce1d18ac7dd114cb8f5507f01a29d3cd58c |
| **PPSSPP** | PlayStation Portable (PSP) | `GPL-2.0-or-later` | `ppsspp.txt` | https://github.com/hrydgard/ppsspp/tree/fa50bb1976065c4f8b1b47af227d367fe9771555 |
| **Mupen64Plus-Next** | Nintendo 64 | `GPL-2.0-or-later` | `mupen64plus.next.txt` | https://github.com/libretro/mupen64plus-libretro-nx/tree/8623e490a8773fcb6c10f424cebbdb0ac44e88ea |
| **MAME** | Arcade | `GPL-2.0-or-later` (per project licensing documentation) | `mame.txt`, `mame/` | https://github.com/libretro/mame/tree/5f5a07748ce5c239c4118463ce8e6473743d4859 |
| **Beetle PCE** | PC Engine / TurboGrafx-16 | `GPL-2.0` | `mednafen.pce.txt` | https://github.com/libretro/beetle-pce-libretro/tree/974fe085a9842be2069afc95beaf469a90e9ae44 |

---

MAME licensing note: the [project documentation](https://docs.mamedev.org/license.html) specifies version 2 or later. The bundled COPYING notice names version 2. Retain the original notices and individual file terms.

## Additional notices

Code from FAAD2 is copyright (c) Nero AG, www.nero.com

See FAAD2.txt, SoundTouch-LGPL.txt, libarchive.txt and mame-libretro.txt for additional notices.

## PSP multimedia dependencies

This build of PPSSPP includes FFmpeg (libavcodec, libavformat, libavutil, libswresample, libswscale) under LGPL version 2.1 or later. Copyright the FFmpeg developers. See FFmpeg-LGPL-2.1.txt. Source revision [537ef3b0e3](https://github.com/hrydgard/ppsspp-ffmpeg/commit/537ef3b0e301fbc4b9a0de422a93f9a5b6fa1c05). No FFmpeg source changes. VFPU tables come from the same PPSSPP source revision listed above.

## Source Code Availability (GPL / AGPL / MPL)

The links above identify upstream projects. For corresponding source, CartDeck modifications and build instructions, visit https://ftgjuha.github.io/cartdeck/opensource/ and select the matching build number.

- **Project website repository**: https://github.com/FTGjuha/cartdeck
- **Support & Written Requests**: cartdeckemu@gmail.com
- **Online Notices & Privacy Policy**: https://ftgjuha.github.io/cartdeck/

---

## Privacy Summary

Gameplay and saves use local storage by default. Automatic cover lookup is on by default and can send title or filename-derived search terms and game identifiers to artwork services. Turn it off in Settings. Optional features connect to Apple, your configured sync provider, local network devices, artwork or shader hosts, or feedback services. Read the privacy policy at https://ftgjuha.github.io/cartdeck/privacy/ for details.
