#!/bin/bash
# Builds the Jelly OS ISO with live-build. Debian mode + Debian mirrors.
set -e
cd "$(dirname "$0")"
lb clean --purge || true

lb config \
  --mode debian \
  --distribution bookworm \
  --architectures amd64 \
  --linux-flavours amd64 \
  --binary-images iso-hybrid \
  --bootloader grub-efi \
  --security false \
  --firmware-chroot false \
  --firmware-binary false \
  --archive-areas "main contrib non-free non-free-firmware" \
  --mirror-bootstrap        http://deb.debian.org/debian/ \
  --parent-mirror-bootstrap http://deb.debian.org/debian/ \
  --mirror-chroot           http://deb.debian.org/debian/ \
  --parent-mirror-chroot    http://deb.debian.org/debian/ \
  --mirror-binary           http://deb.debian.org/debian/ \
  --parent-mirror-binary    http://deb.debian.org/debian/

echo "== building (takes a while, needs internet) =="
lb build || echo "lb build returned non-zero (often just the final isohybrid step); checking for an ISO anyway..."

mkdir -p out
ISO=$(ls *.iso 2>/dev/null | head -1)
if [ -n "$ISO" ]; then cp "$ISO" out/jellyos.iso && echo "DONE -> out/jellyos.iso ($(du -h out/jellyos.iso | cut -f1))"; else echo "BUILD FAILED: no .iso produced"; exit 1; fi
