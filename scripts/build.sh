#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-only
set -euo pipefail
K=$(realpath "${1:-/usr/src/linux-$(uname -r)}")
P=$(cd "$(dirname "$0")/.." && pwd)
test "$(make -s -C "$K" kernelrelease)" = "$(uname -r)"
test -s "$K/Module.symvers"
grep -qx 'CONFIG_B43=m' "$K/.config"
grep -qx 'CONFIG_B43_PHY_HT=y' "$K/.config"
mkdir -p "$P/build"
W=$(mktemp -d "$P/build/work.XXXXXXXX")
git clone https://github.com/Xerxes-2/b43-ht.git "$W/upstream"
git -C "$W/upstream" checkout --detach 1377b58
D=drivers/net/wireless/broadcom/b43
mkdir -p "$W/source/$(dirname "$D")"
cp -a "$K/$D" "$W/source/$D"
cd "$W/source"
for n in $(seq -w 1 10); do
  prefix=$(printf '%04d' "$((10#$n))")
  files=("$W/upstream/patches/$prefix"-*.patch)
  test "${#files[@]}" -eq 1
  test -s "${files[0]}"
  patch --dry-run --batch --forward --fuzz=0 -p1 < "${files[0]}"
  patch --batch --forward --fuzz=0 -p1 < "${files[0]}"
done
make -C "$K" M="$W/source/$D" clean
make -C "$K" M="$W/source/$D" -j4 modules
test "$(modinfo -F vermagic b43)" = "$(modinfo -F vermagic "$W/source/$D/b43.ko")"
cp "$W/source/$D/b43.ko" "$P/build/b43-v04b.ko"
sha256sum "$P/build/b43-v04b.ko"
modinfo -p "$P/build/b43-v04b.ko"
