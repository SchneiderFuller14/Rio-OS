#!/bin/bash
# Quick UEFI test in QEMU (VirtualBox/VMware: create a Debian 64-bit VM, 4 GB RAM, EFI on, attach Rio-OS.iso)
qemu-system-x86_64 -enable-kvm -m 4096 -smp 2 -cdrom Rio-OS.iso -boot d -bios /usr/share/ovmf/OVMF.fd
