# Rollback instructions

1. Restore your previous `EFI/OC/Kexts/WhateverGreen.kext` from backup.
2. Reset NVRAM at the OpenCore picker (this clears cached properties/args).
3. Boot macOS normally.

Tip: Keep a USB EFI with the known-good kexts so you can always recover.
