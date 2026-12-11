import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider({
    ThemeMode initialThemeMode = ThemeMode.system,
    Locale initialLocale = const Locale('en'),
  })  : _themeMode = initialThemeMode,
        _locale = initialLocale;

  static const String _themeKey = 'dokan_theme_mode';
  static const String _localeKey = 'dokan_locale';

  ThemeMode _themeMode;
  Locale _locale;

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get isBangla => _locale.languageCode == 'bn';

  Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getString(_themeKey);
    final savedLocale = prefs.getString(_localeKey);
    bool changed = false;
    if (savedTheme == 'dark') {
      _themeMode = ThemeMode.dark;
      changed = true;
    } else if (savedTheme == 'light') {
      _themeMode = ThemeMode.light;
      changed = true;
    }
    if (savedLocale == 'bn' || savedLocale == 'en') {
      _locale = Locale(savedLocale!);
      changed = true;
    }
    if (changed) notifyListeners();
  }

  Future<void> toggleDarkMode(bool enabled) async {
    _themeMode = enabled ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, enabled ? 'dark' : 'light');
  }

  Future<void> toggleLocale() async {
    _locale = _locale.languageCode == 'en'
        ? const Locale('bn')
        : const Locale('en');
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, _locale.languageCode);
  }
}
