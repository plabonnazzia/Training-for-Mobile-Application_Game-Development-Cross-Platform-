# Day 02 — Windows Setup, Material Design & Flutter Alternatives

## Goal
Review the Windows development setup for Android/Windows targets, understand Material Design's role in Flutter, and compare Flutter against alternative mobile frameworks.

## Course Topics Covered
- Flutter Windows Setup
- Windows Development Environment
- Flutter & Material Design
- Flutter Alternatives

## Summary Notes
- **Windows Setup**: Install Git for Windows, Flutter SDK (added to user `PATH` without spaces/special characters if possible), Android Studio + Android SDK + Command-line Tools, and accept Android licenses via `flutter doctor --android-licenses`. Enable Developer Mode on Windows for symlink support with plugins.
- **Material Design**: Flutter ships first-class Material 3 (`useMaterial3: true`, `ColorScheme.fromSeed`) alongside Cupertino widgets, giving consistent typography, elevation, and motion out of the box.
- **Flutter Alternatives**: Compared React Native, Kotlin Multiplatform, Ionic/Capacitor, and native SwiftUI/Jetpack Compose in [docs/flutter-alternatives.md](../docs/flutter-alternatives.md).

## Key Concepts Learned
- Windows can target Android, Web, and Windows desktop, while iOS/macOS builds still require a Mac with Xcode.
- Accepting Android SDK licenses (`flutter doctor --android-licenses`) is mandatory before Gradle builds succeed.
- Material Design in Flutter is driven by `ThemeData` and `ColorScheme`, making global styling centralized rather than ad-hoc.
- Cross-platform frameworks trade off between native OEM view mapping (React Native), logic sharing (KMP), and unified pixel rendering (Flutter).
- Choosing a framework depends on team skills, custom UI complexity, and OS-specific API requirements.

## Common Mistakes
- Extracting the Flutter SDK into `C:\Program Files\` (permission issues when `flutter` writes cache files).
- Forgetting to install Android SDK Command-line Tools inside Android Studio before running `flutter doctor`.
- Assuming Flutter can compile `.ipa` iOS builds directly on Windows without macOS/Xcode or a cloud Mac runner.

## Exercise For The Reader
Read [docs/flutter-alternatives.md](../docs/flutter-alternatives.md) and write a 3-sentence justification for when you would pick Flutter vs Kotlin Multiplatform for a new greenfield product.
