# Day 50 — Publish App to Market Place (Android & iOS)

## Goal
Understand Android (`Google Play` AAB + release signing) and iOS (`App Store Connect` + Xcode archiving) release checklists, versioning, store metadata, and privacy/secret hygiene.

## Course Topics Covered
- Android app publishing mechanism
- iOS app publishing mechanism

## What I Studied
- Android application ID (`applicationId`), release keystore generation (`keytool`), `key.properties` git-ignoring, `flutter build appbundle --release`, and Google Play internal/closed testing tracks.
- iOS Bundle Identifier, Apple Developer provisioning profiles & signing certificates, Info.plist permission strings, `flutter build ipa --release`, and TestFlight / App Store Connect review requirements.
- Keeping signing keys, `.env` secrets, and service configs out of version control (`.gitignore` + `--dart-define`).

## Reference Guides in This Repository
- [Android Publishing Checklist](../docs/publishing-android.md)
- [iOS Publishing Checklist](../docs/publishing-ios.md)
- [Day 50 Verification Checklist](./checklist.md)
