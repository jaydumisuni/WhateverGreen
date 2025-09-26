#!/bin/bash
set -euo pipefail
RED=$(tput setaf 1 || true); GRN=$(tput setaf 2 || true); YLW=$(tput setaf 3 || true); RST=$(tput sgr0 || true)

echo "${YLW}==> Athena WEG Patch: applying diffs...${RST}"
if [ ! -d "WhateverGreen" ]; then
  echo "${RED}Run this script from the repo root (folder containing 'WhateverGreen' dir).${RST}"
  echo "Example:"
  echo "  git clone https://github.com/jaydumisuni/WhateverGreen.git athena-weg && cd athena-weg"
  echo "  cp -r PATCHES scripts docs ./"
  exit 1
fi

git checkout -b athena-adlp-cfl || true
git apply --reject --whitespace=fix PATCHES/0001-athena-46A3-as-CFL.diff
git apply --reject --whitespace=fix PATCHES/0002-igfxforcehbrX-clamp.diff || true

echo "${YLW}==> Building WhateverGreen (Release)...${RST}"
if [ -x "./build.sh" ]; then
  ./build.sh
elif [ -x "./build.command" ]; then
  ./build.command
else
  echo "${RED}Cannot find build.sh/build.command. Open Xcode project: WhateverGreen.xcodeproj and build Release target manually.${RST}"
  exit 2
fi

echo "${GRN}==> Build complete. Output kext should be in 'build' directory.${RST}"
echo "Install: EFI/OC/Kexts/WhateverGreen.kext (Lilu must load before WEG)"
