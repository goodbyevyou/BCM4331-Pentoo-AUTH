# V0.6G — Persistent Wi-Fi and direct boot / Wi-Fi persistente y arranque directo

Validated by the operator on 2026-12-10, MacBookPro10,1 (A1398 Mid 2012), Pentoo OpenRC, kernel 7.2.7-pentoo-bcm06. The previously successful manual modprobe was not persistent across reboot. An OpenRC service now explicitly loads the patched b43 module only on the experimental kernel.

## Installation / Instalación

From the repository root, after completing V0.6 and confirming manual activation works:

```sh
sudo install -m 755 scripts/openrc/bcm4331-wifi /etc/init.d/bcm4331-wifi
sudo rc-update add bcm4331-wifi default
sudo rc-service bcm4331-wifi start
```

The service requires localmount and orders itself before NetworkManager. It preserves the four tested HT parameters. It does not replace kernel modules or alter other kernels.

## GRUB

The tested custom menu entry has ID bcm06-experimental. Back up /etc/default/grub and /boot/grub/grub.cfg before editing. Verify that the entry exists and is bootable. The operator used GRUB_DEFAULT=bcm06-experimental, GRUB_TIMEOUT_STYLE=hidden and GRUB_TIMEOUT=1. Generate a temporary configuration with grub-mkconfig, validate with grub-script-check, confirm the experimental and recovery entries, then install it. Keep recovery kernels and media; a one-second timeout makes manual recovery harder. Do not delete GRUB. The operator reports that the menu is hidden and the existing boot logo is satisfactory; no separate Plymouth modification was validated.

## Post-reboot evidence / Evidencia tras reiniciar

```text
uname -r: 7.2.7-pentoo-bcm06
rc-service bcm4331-wifi status: started
lsmod: b43 552960 0
mac80211, cfg80211, ssb and bcma loaded
nmcli: wlan0 wifi connected [SSID omitted]
```

The earlier V0.6 test demonstrated Internet connectivity (5/5 ICMP replies); the post-reboot evidence establishes automatic service activation and Wi-Fi association, not a new Internet throughput test. Long-term stability, suspend/resume and 5 GHz remain unvalidated. Original source/configuration/binary archive is still pending; the service text reproduces the installed service.

## Rollback / Recuperación

Use the original recovery kernel via GRUB (Esc during startup, or recovery media if necessary). Disable persistence with sudo rc-update del bcm4331-wifi default. Restore backed-up GRUB settings and configuration if needed. Do not force-load modules or unload an active driver blindly.

Credits: Linux/Pentoo and Xerxes-2/b43-ht contributors.
