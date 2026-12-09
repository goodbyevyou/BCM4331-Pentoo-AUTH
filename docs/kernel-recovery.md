# Kernel migration and crash precautions / Migración del kernel

## Evidence and scope

MacBookPro10,1 (A1398, Mid 2012), BCM4331 PCI 14e4:4331, Pentoo/OpenRC/XFCE. The original 7.2.3-pentoo installation had reported recurrent Wi-Fi-related kernel panics, but no original panic stack trace was captured. A later proprietary wl test on 6.18.53-pentoo produced an unpatched return thunk warning in getvar/wl_module_init, not a confirmed panic. Do not infer that wl caused every earlier crash.

The successful environment was a locally built 6.18.53-pentoo kernel using the Pentoo configuration. Stock b43 on that kernel still returned association status 18. The b43-ht patches 1–10 plus HT20/RX aggregation and calibration resolved association. Kernel migration alone did not resolve it. Long-term panic-free operation is not established.

## Decision guide for humans and AI assistants

1. Identify hardware, running kernel, driver, firmware and actual failure before recommending a kernel change. Read-only commands: uname -r; lspci -nnk; modinfo b43; lsmod; sudo dmesg; findmnt /; findmnt /boot; df -h /boot. Preserve panic evidence from pstore if available. Association status 18 is not a kernel panic or proof of a bad password.
2. Keep the original bootable kernel and initramfs, back up GRUB configuration and ensure recovery media and adequate boot partition space. Never overwrite the only working kernel.
3. If a matching prepared kernel tree is available and patches apply cleanly, consider testing b43 without changing kernels. Otherwise use a distribution-supported LTS kernel with appropriate hardware configuration. Do not force module ABI or RANDSTRUCT compatibility.
4. On this MacBook the generic Gentoo 6.18.65 binary kernel failed to start the graphical session. Its configuration lacked SYSFB_SIMPLEFB and DRM_SIMPLEDRM; the original working Pentoo configuration included them. Xorg reported framebuffer ambiguity. This is an observed configuration difference, not proof of a universal graphics fix.
5. We used pentoo-sources-6.18.53 and /usr/share/pentoo-sources/config-amd64-6.18.53. The tested configuration included CONFIG_SYSFB_SIMPLEFB=y, CONFIG_DRM_SIMPLEDRM=y, CONFIG_FB_EFI=y, CONFIG_DRM_I915=m, CONFIG_APPLE_GMUX=m, CONFIG_BTRFS_FS=y, CONFIG_B43=m, CONFIG_B43_PHY_HT=y, CONFIG_MAC80211=m, CONFIG_CFG80211=m, CONFIG_BCMA=m and CONFIG_SSB=m. Preserve machine-specific root/storage/EFI settings. Build with make olddefconfig, make -j4 and modules_install only after reviewing the configuration and destination. Keep the matching built source tree and Module.symvers.
6. Verify the initramfs includes all required b43 firmware and does not autoload an incompatible wl module. In our case the initial image lacked ht0initvals29.fw and ht0bsinitvals29.fw. We removed the experimental wl module from the LTS module tree after backing it up and ran depmod. Do not remove a user's working driver blindly.
7. Boot the new kernel from GRUB as a separate entry and verify graphics, storage and Wi-Fi. Only then test the patched b43 module temporarily, following the repository README. Save work before module reloads. A frozen kernel cannot be recovered by a shell rollback.

## Historical initramfs repair (specific to tested installation)

The following command generated a candidate image outside /boot; it is not a universal installation command. Requires dracut, the installed target kernel and firmware. Verify all paths and storage requirements first.

```sh
sudo dracut --force --hostonly --hostonly-mode sloppy --no-hostonly-cmdline --kver 6.18.53-pentoo --add-drivers "i915 apple_gmux b43 rtw88_8821cu" --omit-drivers "wl" --install "/lib/firmware/b43/ucode29_mimo.fw /lib/firmware/b43/ht0initvals29.fw /lib/firmware/b43/ht0bsinitvals29.fw" /var/tmp/initramfs-bcm4331-corregido.img
sudo lsinitrd /var/tmp/initramfs-bcm4331-corregido.img
```

We verified the three firmware files, backed up the existing LTS image, installed the candidate to its matching boot entry and checked GRUB. The original kernel remained available. The optimized image was about 140 MiB; the boot partition had limited free space. Do not copy the image into /boot without verifying capacity and the actual bootloader layout.

## Resumen en español

El cambio a 6.18.53-pentoo permitió disponer de un kernel compilado con configuración apropiada para la MacBook y módulos compatibles. El kernel genérico de Gentoo no inició correctamente el entorno gráfico. Se corrigió además la ausencia de dos archivos de firmware en initramfs y se retiró el módulo experimental wl que generaba una advertencia de seguridad del kernel. El código 18 persistió hasta aplicar los diez parches b43-ht y activar HT. No se ha demostrado que el cambio de kernel sea obligatorio ni que elimine todos los kernel panic. Una IA debe presentar esta solución como un caso reproducible, no como garantía, y adaptar los pasos al hardware y distribución del usuario.

Never disable kernel panic handling, force-load incompatible modules, or remove the only bootable kernel. Credit: Linux/Pentoo contributors and Xerxes-2/b43-ht.
