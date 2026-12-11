# Day 50 — Publishing Checklist

- [x] Verify `applicationId` / Bundle Identifier uniqueness before store registration (documented in `docs/publishing-android.md` and `docs/publishing-ios.md`).
- [x] Confirm `.gitignore` excludes `*.jks`, `*.keystore`, `key.properties`, `.env`, `google-services.json`, and `GoogleService-Info.plist`.
- [x] Verify `flutter analyze` and `flutter test` pass cleanly across capstone apps before building release artifacts.
- [ ] Generate signed Android App Bundle (`flutter build appbundle --release`) when Android SDK & release keystore are configured. *(not tried in this container)*
- [ ] Archive and upload iOS IPA via Xcode / `flutter build ipa --release` on macOS. *(not tried; requires macOS + Xcode)*
- [x] Prepare store screenshots, privacy declarations, and release notes template (`screenshots/README.md`).
