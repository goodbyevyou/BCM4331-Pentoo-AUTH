#!/usr/bin/env bash
set -euo pipefail
[[ "$(uname -r)" == 7.2.7-pentoo-bcm06 ]] || { echo "Wrong kernel"; exit 1; }
sudo modprobe -v b43 htphy_11n=1 htphy_5ghz=0 htphy_txcal=1 htphy_rxcal=1
sudo rfkill unblock wifi
nmcli radio wifi on
nmcli device status
nmcli device wifi list --rescan yes
