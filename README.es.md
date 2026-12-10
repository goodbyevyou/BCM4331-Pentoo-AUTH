# Solución experimental BCM4331 — V0.6G / V0.4B

En una MacBook Pro Retina 15 Mid 2012 A1398 con Pentoo y kernel 6.18.53-pentoo, el adaptador interno BCM4331 autenticaba pero el router rechazaba la asociación con código 18. No era un fallo demostrado de contraseña: el rechazo precedía la negociación WPA2.

## Procedimiento
1. Arrancar un kernel funcional con fuentes compiladas coincidentes, CONFIG_B43=m, CONFIG_B43_PHY_HT=y y Module.symvers.
2. Verificar firmware b43/ucode29_mimo.fw, ht0initvals29.fw y ht0bsinitvals29.fw. En nuestro caso faltaban los dos últimos en initramfs; se corrigió antes del experimento. No sustituir firmware ni initramfs a ciegas.
3. Ejecutar `bash scripts/build.sh /usr/src/linux-6.18.53-pentoo` desde la raíz del repositorio.
4. Guardar trabajos y disponer de arranque de recuperación. Ejecutar `sudo bash scripts/activate.sh "$PWD/build/b43-v04b.ko"`.
5. Conectar con `nmcli --ask --wait 30 device wifi connect "TU_RED" ifname wlan0` y comprobar `iw dev wlan0 link`.
6. Para revertir: `sudo bash scripts/recovery.sh` o reiniciar al kernel original.

Configuración probada: htphy_5ghz=0, htphy_11n=1, htphy_txcal=1, htphy_rxcal=1. No se instala permanentemente.

Resultado: status=0, asociación exitosa, RX 130 Mbps MCS15, TX 117 Mbps MCS14. No es una prueba de rendimiento de Internet. No se ha aislado la modificación causal ni validado estabilidad prolongada.

Créditos: Linux b43 y https://github.com/Xerxes-2/b43-ht, revisión 1377b58. Los scripts reproducen el procedimiento de terminal; no son los binarios originales ni han sido probados independientemente.

## Documentación de investigación

- [Research history / Historial completo](docs/research-history.md)
- [Kernel migration and recovery / Recuperación](docs/kernel-recovery.md)
- [Experimental 7.x port / Port experimental](docs/kernel-7-experiment.md)

## V0.6 — éxito experimental en Linux 7

El 10 de diciembre de 2026 se consiguió asociación con el punto de acceso anteriormente rechazado y 5/5 respuestas ICMP en 7.2.7-pentoo-bcm06. Véanse [resultados](docs/v06-results.md) y [reproducción](docs/v06-reproduction.md). El procedimiento anterior corresponde a V0.4B. Estabilidad prolongada pendiente.

## V0.6G — Activación persistente validada

Tras reiniciar, OpenRC inició el servicio automáticamente, wlan0 quedó conectado y el kernel experimental activo. El usuario confirma menú GRUB oculto y logo correcto. Véase [guía de arranque persistente](docs/v06g-persistent-boot.md).
