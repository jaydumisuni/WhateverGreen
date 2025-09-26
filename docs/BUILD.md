# Athena WEG Patch Kit — Build & Install

## Prereqs (on macOS; works even with 7 MB VESA)
- Xcode Command Line Tools: `xcode-select --install`
- Git

## Get the fork and apply patches
```bash
git clone https://github.com/jaydumisuni/WhateverGreen.git athena-weg
cd athena-weg
# unzip the kit and move PATCHES/ scripts/ docs/ into this folder
bash scripts/apply_and_build.sh
```

If `git apply` reports rejects, open the `.rej` hints and apply manually in:
- WhateverGreen/kern_igfx.hpp (add DEV_ADLP_46A3)
- WhateverGreen/kern_igfx.cpp (map 46A3 to CoffeeLake in detectGpuGen)
- WhateverGreen/kern_fb.cpp (add igfxforcehbr2/igfxforcehbr3 clamp and call it after reading DPCD)

## Build
The script will run `./build.sh` (or `./build.command`). Output:
- `build/WhateverGreen.kext` (or `build/Release/WhateverGreen.kext`)

## Install
1. Backup your current `EFI/OC/Kexts/WhateverGreen.kext`
2. Replace with the built kext
3. Ensure `Lilu.kext` loads **before** `WhateverGreen.kext` (Kernel → Add order)
4. Reset NVRAM at OpenCore picker

## OpenCore DeviceProperties (IGPU) to pair with this WEG
- AAPL,ig-platform-id = 06009B3E
- device-id           = 9B3E0000
- framebuffer-patch-enable = 01000000
- framebuffer-con1-enable  = 01000000
- framebuffer-con1-type    = 00080000 (eDP)
- framebuffer-con1-busid   = 00000000  (try 02000000 only if panel stays white)
- complete-modeset         = 01000000
- hda-gfx                  = onboard-1

## Boot-args for first boot
Use one (test in this order):
- `igfxforcehbr2 -wegbeta -wegdbg -liludbg igfxfw=2 igfxonln=1 -v keepsyms=1 debug=0x100 msgbuf=1048576`
- If still white/split: `igfxforcehbr3 -wegbeta -wegdbg -liludbg igfxfw=2 igfxonln=1 -v keepsyms=1 debug=0x100 msgbuf=1048576`

## Success signs
- About This Mac → Graphics shows Intel (spoofed) with ~1536 MB VRAM
- Launchpad blur smooth, video playback OK
- IOReg: IGPU@2 → AppleIntelFramebufferController → connector 1: type=00080000, online=yes

## Rollback
- Put your original WhateverGreen.kext back in `EFI/OC/Kexts`
- Reset NVRAM and boot
