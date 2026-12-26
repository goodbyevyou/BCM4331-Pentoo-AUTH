# BCM4331-Pentoo-AUTH — V0.6G / V0.4B

Experimental reproduction of a successful association-error-18 workaround on a MacBook Pro Retina 15-inch Mid 2012 (A1398, MacBookPro10,1), Pentoo Linux, kernel 6.18.53-pentoo.

## Result
Stock b43, diagnostic b43, a mac80211 experiment advertising all 12 legacy rates, and b43-ht patches 1–9 all failed on the same WPA2 AP with association status 18. Patches 1–10 with HT enabled succeeded (status 0, NetworkManager activated). RX/TX link rates: 130/117 Mbps at -32 dBm, channel 1, 20 MHz. These are PHY rates, not throughput.

## Reproduce
Use a prepared, fully built kernel source tree matching the running kernel, with Module.symvers, matching compiler/configuration and RANDSTRUCT seed. CONFIG_B43=m and CONFIG_B43_PHY_HT=y are required. Install the appropriate b43 firmware through your distribution (tested version 666.2). Retain a working boot entry and save your work.

```sh
bash scripts/build.sh /usr/src/linux-6.18.53-pentoo
sudo bash scripts/activate.sh "$PWD/build/b43-v04b.ko"
iw list
nmcli --ask --wait 30 device wifi connect "YOUR_SSID" ifname wlan0
iw dev wlan0 link
```

The build script fetches the original patch series from https://github.com/Xerxes-2/b43-ht at revision 1377b58 and applies only patches 1–10 to a separate copy of b43. No kernel source or installed module is overwritten. Scripts are reconstructed from the successful terminal procedure, not independently hardware-tested.

Activation is temporary; reboot into the original kernel or run `sudo bash scripts/recovery.sh` to restore stock b43. Do not force module loading. Kernel crashes are possible; rollback cannot recover a frozen kernel.

## Limitations
One machine and one previously failing AP. The individual causal change is not isolated: patch 10 adds multiple changes, and HT enables QoS as well. Long-term stability, 5 GHz and later patches are not validated here. No proprietary firmware or kernel-specific binaries distributed.

## Credits
Linux b43 contributors and Xerxes-2/b43-ht (GPL-2.0-only). This repository documents a separate Pentoo reproduction and adaptation, not authorship of upstream patches. See [Spanish guide](README.es.md), [results](results.md) and [upstream references](patches/README.md).

## Research documentation

- [Research history / Historial completo](docs/research-history.md)
- [Kernel migration and recovery / Recuperación](docs/kernel-recovery.md)
- [Experimental 7.x port / Port experimental](docs/kernel-7-experiment.md)

## V0.6 — Linux 7.x successful short test

On 2026-12-10, 7.2.7-pentoo-bcm06 successfully associated with the previously failing AP and returned 5/5 ICMP replies. See [results](docs/v06-results.md) and [reproduction](docs/v06-reproduction.md). The instructions above are for V0.4B only. Long-term stability remains unverified.

## V0.6G — Persistent activation validated

OpenRC service started automatically after reboot, wlan0 connected, experimental kernel active. Operator confirms hidden GRUB and satisfactory boot logo. See [persistent boot guide](docs/v06g-persistent-boot.md).

## AI-use notice / Aviso de uso por IA

[AI-use policy / Política de uso por IA](AI-USE-POLICY.md). No change to existing GPL or third-party license terms.
