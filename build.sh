#!/bin/bash
# Builds the Jelly OS ISO with live-build. Forces Debian mode + Debian mirrors
# (the CI runner's live-build defaults to Ubuntu otherwise).
set -e
cd "$(dirname "$0")"
lb clean --purge || true

lb config \
  --mode debian \
  --distribution bookworm \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --bootloader grub-efi \
  --archive-areas "main contrib non-free non-free-firmware" \
  --mirror-bootstrap        http://deb.debian.org/debian/ \
  --parent-mirror-bootstrap http://deb.debian.org/debian/ \
  --mirror-chroot           http://deb.debian.org/debian/ \
  --parent-mirror-chroot    http://deb.debian.org/debian/ \
  --mirror-binary           http://deb.debian.org/debian/ \
  --parent-mirror-binary    http://deb.debian.org/debian/ \
  --mirror-chroot-security           http://security.debian.org/debian-security/ \
  --parent-mirror-chroot-security    http://security.debian.org/debian-security/ \
  --mirror-binary-security           http://security.debian.org/debian-security/ \
  --parent-mirror-binary-security    http://security.debian.org/debian-security/

echo "== building (takes a while, needs internet) =="
lb build

mkdir -p out
ISO=$(ls *.iso 2>/dev/null | head -1)
if [ -n "$ISO" ]; then cp "$ISO" out/jellyos.iso && echo "DONE -> out/jellyos.iso"; else echo "BUILD FAILED: no .iso produced"; exit 1; fi
