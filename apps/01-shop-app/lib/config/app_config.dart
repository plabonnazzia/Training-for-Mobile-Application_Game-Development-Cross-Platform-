import 'package:flutter/foundation.dart';

class AppConfig {
  const AppConfig._();

  static const bool useMock =
      bool.fromEnvironment('USE_MOCK', defaultValue: true);

  static const String _definedApiBase =
      String.fromEnvironment('API_BASE', defaultValue: '');

  /// Resolves the backend base URL without hardcoding emulator addresses
  /// inside UI or repository classes.
  static String get apiBaseUrl {
    if (_definedApiBase.trim().isNotEmpty) {
      return _definedApiBase.trim();
    }
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:3000';
    }
    return 'http://localhost:3000';
  }
}
