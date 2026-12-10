# Changelog

- V0.2: diagnostic b43 basic-rate logging; association failure persisted.
- V0.3: experimental mac80211 legacy-rate advertisement; failure persisted.
- V0.4A: first nine upstream b43-ht patches; failure persisted.
- V0.4B: first ten patches, HT20 and RX aggregation enabled, calibration enabled; successful association on affected AP.

- V0.5: ten patches applied cleanly to 7.2.3 sources; distribution RANDSTRUCT mismatch prevented safe standalone module deployment.
- V0.6 (2026-12-10): full 7.2.7 kernel and modules built together; successful manual b43 activation, association and short connectivity test. See [results](docs/v06-results.md).

- V0.6G (2026-12-10): post-reboot OpenRC service started, b43 loaded and wlan0 associated; operator confirmed hidden GRUB and satisfactory logo. See [persistent boot](docs/v06g-persistent-boot.md).
