# Experimental record — 2026-12-08

Hardware: BCM4331 PCI 14e4:4331 rev 02, Apple subsystem 106b:00ef, core 29, HT PHY rev 1, radio 2059 rev 0 version 1. Firmware 666.2. Kernel 6.18.53-pentoo.

| Experiment | Association result on affected AP |
|---|---|
| Stock b43 | 18 |
| V0.2 diagnostic b43 | 18 |
| V0.3 mac80211 all 12 legacy rates | 18 |
| V0.4A upstream patches 1–9 | 18 |
| V0.4B upstream patches 1–10, HT enabled | 0 |

Reconstructed failure summary (exact failure timestamps not verified), followed by sanitized successful log excerpts:
```
V0.4A: authentication followed by association rejection (status=18, aid=0), repeated through approximately t=1172 s.
[1987.377903] wlan0: authenticated
[1987.408152] wlan0: RX AssocResp from [AP] (capab=0x1c11 status=0 aid=4)
[1987.408540] wlan0: associated
```
NetworkManager reported successful activation. RX 130 Mbps MCS15, TX 117 Mbps MCS14, -32 dBm, 2412 MHz. A second AP also associated with V0.4B. No long-term test reported.

Original V0.4B binary SHA256: e35e85457d2d0f20f0ff9d916c40756fe31086f37e54f0a142c605c17dc6a07b (not a reproducibility guarantee across builds).
