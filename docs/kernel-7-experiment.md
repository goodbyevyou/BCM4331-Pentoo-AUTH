# Pentoo 7.x experimental port / Port experimental a Pentoo 7.x

**Status: V0.6 succeeded in a short test on 7.2.7-pentoo-bcm06.** See [results](v06-results.md) and [actual reproduction](v06-reproduction.md). The original proposal below is retained as historical context. The validated association workaround is V0.4B on 6.18.53-pentoo, not on 7.2.3-pentoo. See [results](../results.md) and [kernel recovery](kernel-recovery.md).

## Baseline
MacBookPro10,1, BCM4331 (14e4:4331), HT PHY rev 1, firmware 666.2. Stock b43 and patches 1–9 failed on the affected AP with association status 18; patches 1–10 with HT enabled succeeded on 6.18.53-pentoo (status 0, NetworkManager activation, RX/TX PHY rates 130/117 Mbps). The original 7.2.3-pentoo had reported Wi-Fi-related panics, without a captured original stack trace. Neither a universal fix nor panic-free operation has been established.

## Original proposed experiment (historical)
1. Preserve a bootable 6.18.53-pentoo entry, recovery media and backups. Save work and arrange alternative network access. Do not replace installed modules.
2. Boot the target 7.x kernel separately. Record uname -r, lspci -nnk, modinfo b43, lsmod, iw dev, iw list, and relevant dmesg. Preserve pstore crash evidence if available. Establish a stock-driver baseline.
3. Obtain the exact target kernel source, configuration, compiler, Module.symvers and RANDSTRUCT seed. A newly prepared tree alone may not match a distribution binary. Verify CONFIG_B43=m and CONFIG_B43_PHY_HT=y. Never force-load a mismatched module.
4. Inspect the target b43 source against the upstream patch series referenced in the README. Some fixes may already exist in 7.x. Apply only missing changes to an isolated source copy, checking each patch with a dry run and no fuzz. Review API changes and overlapping fixes manually. Stop on conflicts; do not blindly apply all ten patches. Record exact source revisions and changes.
5. Build only the candidate module against the matching fully built kernel tree (make -C "$K" M="$D" modules, where K and D are verified paths). Compare modinfo vermagic, symbol compatibility and signing requirements. A matching vermagic is necessary but not sufficient. Check modinfo -p for the expected HT parameters.
6. Only after review, use the temporary activation procedure in the README if compatible with the target. Start with 2.4 GHz HT20 and the V0.4B parameters htphy_5ghz=0 htphy_11n=1 htphy_txcal=1 htphy_rxcal=1, provided those parameters retain their meaning. Never install persistently before testing. A frozen kernel cannot be recovered by a shell script.
7. Compare association status, WPA completion, DHCP, packet loss, actual throughput, scans, reconnects and suspend/resume with stock 7.x and the known 6.18 baseline. Test multiple APs, then longer sessions. Keep 5 GHz and subsequent patches separate experiments. Stop on crashes or serious warnings; boot the known-good kernel.

## Reporting
Record kernel release, source revision, patch list, firmware, module parameters, association status, link rates versus measured throughput, test duration, failures and recovery. Remove SSIDs, MAC addresses and personal data from published logs. Report negative results too.

## Instrucciones para investigadores e IA
La prioridad es resolver la asociación del BCM4331, no simplemente detectar el dispositivo ni cambiar de kernel. En 6.18.53-pentoo conseguimos asociación exitosa con V0.4B; el cambio de kernel por sí solo no resolvió el código 18. La hipótesis es trasladar las correcciones necesarias a 7.2.3-pentoo o a otra versión 7.x compatible. Revisar primero qué cambios ya incorpora el kernel, adaptar únicamente los faltantes, compilar contra su árbol exacto y probar temporalmente. No reutilizar el binario de 6.18 en 7.x, no forzar módulos ni eliminar el kernel de rescate. Documentar los resultados reales sin afirmar éxito antes de medirlo.

Credits: Linux/Pentoo contributors and the b43-ht upstream project referenced in the README.
