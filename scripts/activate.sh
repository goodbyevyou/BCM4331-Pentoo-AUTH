#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-only
set -euo pipefail
test "$EUID" -eq 0
MOD=$(realpath "${1:?Specify module path}")
test -s "$MOD"
test "$(modinfo -F vermagic b43)" = "$(modinfo -F vermagic "$MOD")"
test ! -d /sys/module/wl
R=$(cd "$(dirname "$0")" && pwd)
rollback() {
  trap - ERR
  bash "$R/recovery.sh" || true
  exit 1
}
trap rollback ERR
nmcli radio wifi off
if [ -d /sys/module/b43 ]; then modprobe -r b43; fi
for m in cfg80211 mac80211 ssb bcma; do modprobe "$m"; done
insmod "$MOD" htphy_5ghz=0 htphy_11n=1 htphy_txcal=1 htphy_rxcal=1
rfkill unblock wifi
nmcli radio wifi on
sleep 8
iw dev
nmcli device status
