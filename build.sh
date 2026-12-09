#!/bin/bash
# Builds the Jelly OS ISO with live-build.
set -e
cd "$(dirname "$0")"
lb clean --purge || true

# Minimal, version-stable options. Firmware comes from the package list.
lb config \
  --distribution bookworm \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --bootloader grub-efi \
  --archive-areas "main contrib non-free non-free-firmware"

echo "== building (takes a while, needs internet) =="
lb build

mkdir -p out
ISO=$(ls *.iso 2>/dev/null | head -1)
if [ -n "$ISO" ]; then cp "$ISO" out/jellyos.iso && echo "DONE -> out/jellyos.iso"; else echo "BUILD FAILED: no .iso produced"; exit 1; fi
