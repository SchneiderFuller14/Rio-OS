#!/bin/bash
# Build Rio-OS.iso. Run as root on Debian 12/13 (or in the debian:trixie container).
set -euo pipefail
cd "$(dirname "$0")/.."
apt-get update
apt-get install -y live-build debootstrap squashfs-tools xorriso isolinux syslinux-common \
  grub-efi-amd64-bin grub-pc-bin mtools dosfstools debian-archive-keyring
lb clean --purge || true
lb config
lb build 2>&1 | tee build.log
ISO=$(ls -1 *.iso | head -n1)
mv "$ISO" Rio-OS.iso
sha256sum Rio-OS.iso | tee Rio-OS.iso.sha256
ls -lh Rio-OS.iso
