#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-only
set -euo pipefail
test "$EUID" -eq 0
nmcli radio wifi off
if [ -d /sys/module/b43 ]; then modprobe -r b43; fi
modprobe b43
rfkill unblock wifi
nmcli radio wifi on
