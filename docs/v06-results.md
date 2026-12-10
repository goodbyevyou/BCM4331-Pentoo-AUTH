# V0.6 — successful experimental Linux 7.x association (2026-12-10)

Operator-reported terminal evidence, MacBookPro10,1 (A1398 Mid 2012), BCM4331 14e4:4331 rev 02, Apple 106b:00ef, HT PHY rev 1, radio 2059 rev 0, firmware 666.2.

Stock 7.2.3-pentoo rejected association with status 18 on the affected AP. On 7.2.7-pentoo-bcm06, upstream b43-ht patches 0001–0010 applied without fuzz or offsets to Pentoo 7.2.7. A complete kernel and modules were built together because the old distribution RANDSTRUCT seed did not match the available source tree. No forced loading.

The experimental GRUB entry initially blacklisted b43 to permit controlled activation. Explicit modprobe succeeded. NetworkManager reported wlan0 connected to the previously failing AP; iw confirmed 2412 MHz, -33 dBm, RX 6.5 Mbps MCS0, TX 144.4 Mbps MCS15 short GI, RX 3455971 bytes and TX 1636803 bytes. Parameters: htphy_11n=1, htphy_5ghz=0, htphy_rxcal=1, htphy_txcal=1. Five ICMP replies from 1.1.1.1, zero loss, RTT min/avg/max 84.816/146.678/297.061 ms. WireGuard was active, so latency is not an isolated Wi-Fi measurement. PHY rates are not throughput. No panic observed in this short test.

Firmware files: b43/ucode29_mimo.fw, b43/ht0initvals29.fw, b43/ht0bsinitvals29.fw. No proprietary firmware included. SSID, MAC addresses and local UUIDs omitted.

Limits: one machine/AP, short test; 5 GHz disabled, long-term stability, suspend/resume, throughput not yet validated. Individual causal patch not isolated. This is not a universal fix.

See [reproduction](v06-reproduction.md). Credits: Linux/Pentoo and upstream Xerxes-2/b43-ht contributors.

Follow-up V0.6G: automatic loading and association after reboot validated; see [persistent boot](v06g-persistent-boot.md).
