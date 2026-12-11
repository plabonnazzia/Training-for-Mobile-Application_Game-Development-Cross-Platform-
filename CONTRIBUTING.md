# Contributing

This repository is a personal 50-day Flutter & Dart learning portfolio organized into daily modules and five capstone applications. Suggestions, bug fixes, and documentation improvements are welcome.

## Development Rules

1. **Pin & verify locally**: Run `./scripts/verify.sh` before opening a pull request. Every Dart/Flutter package must pass `analyze` and `test`.
2. **No secrets**: Never commit `.env`, API keys, keystores, `key.properties`, `google-services.json`, or `GoogleService-Info.plist`. Use `--dart-define` and update `.env.example` when adding configuration keys.
3. **Offline-safe tests**: Unit and widget tests must never hit live networks. Use mock clients or fake repositories.
4. **Platform safety**: Guard any `dart:io` usage behind `kIsWeb` or conditional imports so web builds stay functional.
5. **No generated platform folders in lesson demos**: Lesson-demo day folders (`day-03` through `day-26`, `day-36`, `day-37`) intentionally omit `android/`, `ios/`, `web/`, etc. Run `flutter create .` locally if you want to launch a single demo on a device.
6. **Honest documentation**: Only cite commands, platforms, and test counts that were actually executed.
