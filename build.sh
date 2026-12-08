#!/bin/bash
# Builds the Jelly OS ISO with Debian live-build.
set -e
cd "$(dirname "$0")"          # works on a CI runner and in a container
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

echo "== building (takes a while, needs internet) =="
lb build

mkdir -p out
ISO=$(ls *.iso 2>/dev/null | head -1)
if [ -n "$ISO" ]; then cp "$ISO" out/jellyos.iso && echo "DONE -> out/jellyos.iso"; else echo "BUILD FAILED: no .iso produced"; exit 1; fi
