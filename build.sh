#!/bin/bash
# Builds the Jelly OS ISO with Debian live-build. Run inside the container.
set -e
cd /build
lb clean --purge || true

lb config \
  --distribution bookworm \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --bootloaders grub-efi \
  --debian-installer none \
  --archive-areas "main contrib non-free non-free-firmware" \
  --firmware-chroot true \
  --firmware-binary true \
  --memtest none \
  --iso-application "Jelly OS" \
  --iso-volume "JELLYOS"

# our package lists / hooks / includes already live under config/
echo "== building (this takes a while and needs internet) =="
lb build

mkdir -p /build/out
ISO=$(ls *.iso 2>/dev/null | head -1)
if [ -n "$ISO" ]; then cp "$ISO" /build/out/jellyos.iso && echo "DONE -> out/jellyos.iso"; else echo "BUILD FAILED: no .iso produced"; exit 1; fi
