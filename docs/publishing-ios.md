# Publishing to iOS (Apple App Store) — Day 50 Notes

> **Security Warning:** Never commit provisioning profiles, `.p12` certificates, `GoogleService-Info.plist`, or App Store Connect API keys to Git.

## 1. Prerequisites
- A macOS machine with Xcode installed (`flutter doctor` Xcode check passing).
- An active Apple Developer Program membership.
- A unique **Bundle Identifier** configured in Xcode (`Runner -> Signing & Capabilities`).

## 2. Pre-Release Checklist
- Set `CFBundleDisplayName` and `CFBundleShortVersionString` / `CFBundleVersion` (driven by `pubspec.yaml` `version`).
- Provide all required AppIcon sizes in `ios/Runner/Assets.xcassets/AppIcon.appiconset`.
- Add usage descriptions in `Info.plist` for any protected APIs (camera, location, photo library, etc.).
- Verify release behavior on a physical iPhone (`flutter run --release`).

## 3. Building & Archiving the IPA
```bash
flutter build ipa --release
# Output: build/ios/ipa/*.ipa
```
Or open `ios/Runner.xcworkspace` in Xcode, select **Product -> Archive**, and validate the archive via Xcode Organizer.

## 4. App Store Connect & TestFlight
1. Upload the archive to **App Store Connect** using Xcode Organizer or `xcrun altool` / Apple Transporter.
2. Distribute first to **TestFlight** (Internal / External testers) to catch signing, crash, or layout issues on real devices.
3. Fill out App Privacy declarations, screenshots for required iPhone/iPad sizes, age rating, and review notes before submitting for App Review.
