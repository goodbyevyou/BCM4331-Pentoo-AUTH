# Research history / Historial de investigación

## Scope and provenance
Retrospective reconstruction from the operator's terminal observations, not a complete raw log archive. Hardware: MacBookPro10,1 A1398, BCM4331 14e4:4331 rev02, subsystem 106b:00ef, core29, HT PHY rev1, radio2059 rev0. Pentoo, OpenRC, XFCE, Btrfs root, EFI boot. Goal: reliable association on the affected AP, not merely detecting hardware.

## Chronology
1. Original 7.2.3-pentoo: some networks worked, others did not; Wi-Fi-related panics reported but original stack trace unavailable.
2. Proprietary wl: original build had mismatched RANDSTRUCT vermagic; insertion rejected with Exec format error. Never force ABI compatibility.
3. Generic Gentoo 6.18.65 binary kernel: graphical login failed; Xorg framebuffer ambiguity and missing simple framebuffer configuration compared with Pentoo. Generic 6.12 was inspected but not installed. Preserve original boot entry.
4. Built Pentoo 6.18.53 from pentoo-sources with distribution configuration, retaining SimpleDRM, EFI framebuffer, i915, apple_gmux, Btrfs and b43 HT support. Matching build tree and Module.symvers allowed module experiments. See kernel-recovery.md.
5. A matching wl experiment produced an unpatched return thunk warning. This is not proof of the earlier panic cause. Backed up and removed experimental wl from the LTS module tree.
6. Initial LTS initramfs lacked two HT firmware files. Manual b43 reload worked on a control AP. Rebuilt host-only initramfs with ucode29_mimo.fw, ht0initvals29.fw, ht0bsinitvals29.fw; verified image and boot. Firmware 666.2. Stock b43 still failed association on affected AP.
7. V0.2: instrumented b43 basic-rate handling. Both APs showed basic mask 0 then 0x10; both had the no-basic-rates warning, yet the control AP associated. Warning alone was not sufficient to explain failure.
8. V0.3: instrumented mac80211 association-rate IE construction. AP advertised eight OFDM rates (6–54 Mbps), mask 0xff0, hardware supported twelve legacy rates. Experimental full-rate IE bytes: 01 08 02 04 0b 16 0c 12 18 24 32 04 30 48 60 6c. Affected AP still rejected with status18; control AP succeeded. Restored stock mac80211. This weakens the missing advertised legacy rates hypothesis, but does not establish over-air frame correctness.
9. V0.4A: isolated b43 source copy, upstream patches 1–9, built against exact 6.18.53-pentoo tree. Control AP associated; affected AP repeatedly returned status18.
10. V0.4B: added patch10 to separate copy, dry-run and actual application without fuzz (offsets observed), compiled b43 only. Loaded temporarily with htphy_5ghz=0 htphy_11n=1 htphy_txcal=1 htphy_rxcal=1. Stock mac80211 retained. Control and affected AP associated; affected AP status0, aid4, NetworkManager activation, channel1 HT20, RX130/TX117 Mbps PHY rates, signal -32 dBm. No sustained throughput or long-term stability claim.

## Interpretation
Authentication and association are distinct from WPA key negotiation. Status18 occurs at association, not proof of wrong password. Patch10 combines HT capabilities, calibration and other changes; the experiment does not isolate a single causal change. The successful test is a Pentoo/MacBook reproduction of upstream work, not original authorship of the upstream patches.

## Next research
Use the 6.18 result as a control. Port missing fixes to 7.x only after reviewing target source; see kernel-7-experiment.md. On a recoverable test machine, compare stock, patches1–9, patch10 with HT disabled, then HT enabled; isolate calibration changes only after source review. Record each configuration, association result, firmware, warnings, reconnects and duration. Keep 5 GHz and patches11–21 separate. Do not assume upstream performance measurements on another machine apply here.

## AI handoff / instrucciones
No repetir cambios de kernel sin diagnosticar. No confundir código18 con contraseña incorrecta. No forzar vermagic ni RANDSTRUCT. No borrar el arranque funcional. No publicar SSID, MAC, credenciales ni datos privados. Pedir resultados reales antes de afirmar éxito. El módulo V0.4B se cargó temporalmente; persistencia tras reinicio no demostrada. Los scripts públicos son reconstrucciones, no una copia verificada de los scripts locales originales.

## References
- [Upstream b43-ht](https://github.com/Xerxes-2/b43-ht), original patch authors and development notes.
- [Results](../results.md)
- [Recovery](kernel-recovery.md)
- [7.x experiment](kernel-7-experiment.md)
