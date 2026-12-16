# Release checklist

- [x] Target API 36 (Android 16), required for new apps and updates since 31 Aug 2026.
- [x] Release build with R8 builds in CI and passes the Android 16 emulator smoke test (launch, server, portal, rotate).
- [ ] Upload key created and the 4 `KIRIMLY_*` secrets added → CI produces `kirimly-play-aab` (see `rilis-play-store.md`).
- [ ] Test `kirimly-release-apk` on a real phone: send/receive Android↔Android, iPhone via Safari, folder, Pro sheet, widget, quick tile.
- [ ] Privacy policy published at a public URL (`docs/privacy-policy.md`) and pasted in Play Console.
- [ ] Data safety from `data-safety.md`; foreground-service and permission declarations from `permissions.md`.
- [ ] In-app product `kirimly_pro` (one-time) created and activated; merchant profile set up.
- [ ] Closed testing: at least 12 testers opted in for 14 days in a row (new personal developer accounts).
- [ ] Store listing from `listing.md`, screenshots, 1024×500 feature graphic, content rating questionnaire.
