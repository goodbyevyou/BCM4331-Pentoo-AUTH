# Original V0.6G archive verification

Original operator archive received and inspected 2026-12-10. All SHA256SUMS entries verified. Contains 63 files in source/b43 (including generated b43.mod.c), patches 0001–0010, kernel config, Module.symvers, RANDSTRUCT hash, original OpenRC service and compiled b43.ko.

- Kernel: 7.2.7-pentoo-bcm06
- Upstream revision: 1377b58584fd80ebd68c34a4cc27a09d22a9c4af
- Original b43.ko SHA256: 92d95947906fbb1db1503b14a23fbfb1e111fcff636de14dfc6b1c83c82f11f3
- RANDSTRUCT hash: 3dd0763163e88c18e44d2233ce8eaf084dd818401f2fb1314505de38d70164a3

Source main.c contains the experimental htphy_11n and htphy_5ghz module parameters. The original service matches the documented OpenRC procedure. Original source archive received, but bulk source upload is pending. A source-only publication archive was prepared excluding binary and generated b43.mod.c, redacting the local filename in module-info, and adding GPLv2 license text. Full corresponding kernel build source and seed are not included; do not distribute the compiled module as a portable binary. Patches 13 and 14 were received separately and were not part of the validated build. Long-term stability remains unverified.
