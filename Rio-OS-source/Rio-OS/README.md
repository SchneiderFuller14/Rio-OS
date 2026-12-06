# Rio OS

Debian 13 (trixie) + KDE Plasma with a Windows 10-inspired interface, built with Debian live-build.
Original branding; no Microsoft assets. Target: 8 GB RAM laptops (e.g. Ryzen 3 7320U).

**Status: 0.1.0 – source complete, ISO not yet boot-tested. Do not treat as stable.**

## Download
GitHub Releases → `Rio-OS.iso` (+ SHA256). Verify: `sha256sum -c Rio-OS.iso.sha256`.
If split into parts: `cat Rio-OS.iso.part* > Rio-OS.iso`.

## Try it
- **VirtualBox/VMware:** new Linux > Debian 64-bit VM, 4 GB RAM, enable EFI, attach the ISO.
- **USB:** `sudo dd if=Rio-OS.iso of=/dev/sdX bs=4M status=progress conv=fsync` (or Ventoy/balenaEtcher).
- Boots as a live system; **Calamares** installer is included for installing to disk.

## Rebuild
```
sudo ./scripts/build.sh      # Debian 12/13, ~15 GB free, takes 30-90 min
```
Or run the *Build Rio OS ISO* GitHub Action. Push a tag like `v0.1.0` to publish a Release.

## Layout
`auto/` live-build config · `config/package-lists/` packages · `config/includes.chroot/` files copied into the image (branding, theme script, SDDM) · `config/hooks/` build hooks · `scripts/` · `docs/`

See `docs/DEVELOPMENT.md`. License: GPL-3.0 for project files; Debian packages keep their own licenses.
