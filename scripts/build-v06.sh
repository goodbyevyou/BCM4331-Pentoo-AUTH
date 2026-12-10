#!/usr/bin/env bash
set -euo pipefail
K=$(realpath "${1:?isolated writable Pentoo 7.2.7 source tree}")
P=$(realpath "${2:?upstream patch directory}")
C=$(realpath "${3:?official Pentoo 7.2.7 config}")
cd "$K"
[[ "$(make -s kernelversion)" == 7.2.7-pentoo ]]
[[ "$K" != /usr/src/* ]]
for n in $(seq -w 1 10); do
  patches=("$P"/00"$n"-*.patch)
  [[ ${#patches[@]} == 1 && -f "${patches[0]}" ]]
  patch --dry-run --batch --forward --fuzz=0 -p1 < "${patches[0]}"
  patch --batch --forward --fuzz=0 -p1 < "${patches[0]}"
done
cp "$C" .config
scripts/config --set-str LOCALVERSION "-bcm06" --disable LOCALVERSION_AUTO --module B43 --enable B43_PHY_HT
make olddefconfig
[[ "$(make -s kernelrelease)" == 7.2.7-pentoo-bcm06 ]]
make -j"${JOBS:-4}" bzImage modules
modinfo -F vermagic drivers/net/wireless/broadcom/b43/b43.ko
modinfo -F vermagic net/mac80211/mac80211.ko
