# V0.6 reproduction

Reconstructed procedure, not independently executed as a standalone script. Keep recovery media, original boot entry and backups. Requires Pentoo 7.2.7 sources, official config, compiler and kernel build dependencies, upstream patches 0001–0010 (revision 1377b58 as recorded in this repository). Review upstream licensing and changes. Never reuse a module across incompatible kernels.

1. Install Pentoo sources 7.2.7; copy the tree to a writable isolated directory.
2. Run scripts/build-v06.sh with the copied tree, upstream patch directory and official config. This builds a complete kernel and modules with a consistent RANDSTRUCT seed.
3. Verify kernelrelease and b43/mac80211 vermagic; install modules with sudo make modules_install and depmod for the new release only. Inspect signing policy; do not bypass it.
4. Generate a host-only dracut initramfs for 7.2.7-pentoo-bcm06, including b43 bcma ssb i915 and omitting wl. Inspect contents and root filesystem support. The tested initramfs was 140 MiB. Do not overwrite a working initramfs.
5. On the tested system the EFI partition was too small. Kernel and initramfs were placed in /boot-kernels/7.2.7-pentoo-bcm06 on the Btrfs root; GRUB btrfs support and file hashes were verified using grub-fstest. Use your own root UUID, filesystem and GRUB configuration; retain the working default. Start with rd.driver.blacklist=b43 modprobe.blacklist=b43 and the four HT parameters. Validate GRUB syntax before installing its configuration.
6. Boot the experimental entry, verify uname -r, save work, run scripts/activate-v06.sh. Connect using nmtui. Record iw link, nmcli, dmesg and ping. If a crash occurs boot the original kernel.
7. Automatic activation was subsequently validated using OpenRC in V0.6G; see [persistent boot](v06g-persistent-boot.md). The existing boot logo was reported satisfactory; no separate Plymouth modification was required or validated.

The exact original compiled module, source tree and configuration have not yet been uploaded from the test machine. The scripts reconstruct the observed procedure, not a binary release.
