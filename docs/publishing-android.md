# Publishing to Android (Google Play Store) — Day 50 Notes

> **Security Warning:** Never commit `.jks`, `.keystore`, `key.properties`, or `google-services.json` to Git. All of these patterns are blocked in `.gitignore`.

## 1. Pre-Release Checklist
- Set a unique `applicationId` in `android/app/build.gradle.kts` (or `build.gradle`).
- Increment `version` in `pubspec.yaml` (`1.0.0+1` -> `versionName` + `versionCode`).
- Replace default launcher icons and set the app display name in `AndroidManifest.xml`.
- Verify permissions in `AndroidManifest.xml` (only request what the app uses, e.g., `INTERNET`).
- Test release mode locally on a physical Android device (`flutter run --release`).

## 2. Generating an Upload Keystore (Local Only)
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```
Store credentials in `android/key.properties` (never committed):
```properties
storePassword=<your-store-password>
keyPassword=<your-key-password>
keyAlias=upload
storeFile=/absolute/path/to/upload-keystore.jks
```

## 3. Building an App Bundle (`.aab`) vs APK
Google Play requires an Android App Bundle (`.aab`) for new releases:
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```
For sideloading or demo distribution (such as this repo's demo release workflow):
```bash
flutter build apk --release
```

## 4. Play Console Submission
1. Enroll in Play App Signing (Google holds the final distribution key; you sign with the upload key).
2. Upload the `.aab` to an **Internal testing** track first.
3. Complete Store Listing assets, Data Safety form, Content Rating, and Privacy Policy URL before promoting to Production.
