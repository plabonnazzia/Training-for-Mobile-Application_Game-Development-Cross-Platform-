# Flutter Alternatives (Day 2 Notes)

Part of **Day 2** (*Flutter & Material Design; Flutter Alternatives*) compares cross-platform mobile and multi-platform frameworks.

| Framework | Language | Rendering Model | Strengths | Trade-offs |
|---|---|---|---|---|
| **Flutter** | Dart (AOT native + JS/Wasm for web) | Own Skia / Impeller engine drawing every pixel | Consistent UI across Android/iOS/Desktop/Web; fast hot reload; strong widget composition | Larger baseline binary size; platform look requires adaptive widgets |
| **React Native** | JavaScript / TypeScript | Maps JS components to native OEM views (New Architecture / JSI) | Huge JS/React ecosystem; OTA JS bundle updates; native look by default | Bridge/native-module debugging across OS upgrades; styling differences between iOS/Android |
| **Kotlin Multiplatform (KMP) + Compose Multiplatform** | Kotlin | Shared business logic + native UI (SwiftUI/Compose) or Compose Multiplatform UI | Zero-compromise native iOS/Android sharing; first-class Android tooling | iOS tooling still requires Xcode/macOS; smaller multiplatform UI ecosystem |
| **Ionic / Capacitor** | TypeScript + HTML/CSS | WebView + native plugin bridge | Ideal for web teams reusing existing web apps | WebView scroll/animation feel under heavy UI load |
| **Native (SwiftUI / Jetpack Compose)** | Swift / Kotlin | First-party OS UI toolkits | Immediate Day-0 OS APIs; smallest binary size; deepest platform fidelity | Two separate codebases and teams for iOS and Android |

## Takeaway
Flutter excels when a single team wants **pixel-consistent custom UI**, **predictable 60/120fps animations**, and **one codebase** across mobile, web, and desktop—provided platform-specific rules (such as avoiding unguarded `dart:io`) are respected.
