import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/ledger_entry.dart';

class LedgerProvider extends ChangeNotifier {
  LedgerProvider({
    List<LedgerEntry>? initialEntries,
    DateTime? clockNow,
  })  : _clockNow = clockNow ?? DateTime.now(),
        _entries = initialEntries ?? _seedEntries(clockNow ?? DateTime.now());

  static const String _entriesKey = 'hisab_khata_entries';
  static const String _themeKey = 'hisab_khata_dark';
  static const String _localeKey = 'hisab_khata_locale';

  final DateTime _clockNow;
  List<LedgerEntry> _entries;
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('en');

  List<LedgerEntry> get entries => List.unmodifiable(_entries);
  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get isBangla => _locale.languageCode == 'bn';

  double get totalIncome => _entries
      .where((e) => e.type == LedgerType.income)
      .fold(0, (sum, e) => sum + e.amount);

  double get totalExpense => _entries
      .where((e) => e.type == LedgerType.expense)
      .fold(0, (sum, e) => sum + e.amount);

  double get netBalance => totalIncome - totalExpense;

  List<DailyLedgerSummary> lastSevenDays({DateTime? referenceDate}) {
    final anchor = referenceDate ?? _clockNow;
    final today = DateTime(anchor.year, anchor.month, anchor.day);
    return List.generate(7, (offset) {
      final day = today.subtract(Duration(days: 6 - offset));
      double income = 0;
      double expense = 0;
      for (final entry in _entries) {
        if (entry.date.year == day.year &&
            entry.date.month == day.month &&
            entry.date.day == day.day) {
          if (entry.type == LedgerType.income) {
            income += entry.amount;
          } else {
            expense += entry.amount;
          }
        }
      }
      return DailyLedgerSummary(day: day, income: income, expense: expense);
    });
  }

  Map<String, double> expenseByCategory() {
    final totals = <String, double>{};
    for (final entry in _entries) {
      if (entry.type != LedgerType.expense) continue;
      totals[entry.category] = (totals[entry.category] ?? 0) + entry.amount;
    }
    return totals;
  }

  Future<void> loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final rawEntries = prefs.getString(_entriesKey);
    if (rawEntries != null && rawEntries.isNotEmpty) {
      final list = jsonDecode(rawEntries) as List<dynamic>;
      _entries = list
          .map((item) => LedgerEntry.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    final dark = prefs.getBool(_themeKey);
    if (dark != null) {
      _themeMode = dark ? ThemeMode.dark : ThemeMode.light;
    }
    final lang = prefs.getString(_localeKey);
    if (lang == 'bn' || lang == 'en') {
      _locale = Locale(lang!);
    }
    notifyListeners();
  }

  Future<void> addEntry(LedgerEntry entry) async {
    _entries.insert(0, entry);
    notifyListeners();
    await _saveEntries();
  }

  Future<LedgerEntry?> deleteEntry(String id) async {
    final idx = _entries.indexWhere((e) => e.id == id);
    if (idx == -1) return null;
    final removed = _entries.removeAt(idx);
    notifyListeners();
    await _saveEntries();
    return removed;
  }

  Future<void> restoreEntry(LedgerEntry entry) async {
    _entries.insert(0, entry);
    notifyListeners();
    await _saveEntries();
  }

  Future<void> toggleDarkMode() async {
    _themeMode =
        _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, _themeMode == ThemeMode.dark);
  }

  Future<void> toggleLocale() async {
    _locale = _locale.languageCode == 'en'
        ? const Locale('bn')
        : const Locale('en');
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, _locale.languageCode);
  }

  Future<void> _saveEntries() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _entriesKey,
      jsonEncode(_entries.map((e) => e.toJson()).toList()),
    );
  }

  static List<LedgerEntry> _seedEntries(DateTime now) {
    final today = DateTime(now.year, now.month, now.day, 10, 0);
    return [
      LedgerEntry(
        id: 'h1',
        title: 'Freelance UI Sprint',
        amount: 4500,
        type: LedgerType.income,
        category: 'Work',
        date: today,
      ),
      LedgerEntry(
        id: 'h2',
        title: 'Chattogram Metro Groceries',
        amount: 850,
        type: LedgerType.expense,
        category: 'Food',
        date: today,
      ),
      LedgerEntry(
        id: 'h3',
        title: 'Rickshaw & Bus Fare',
        amount: 220,
        type: LedgerType.expense,
        category: 'Transport',
        date: today.subtract(const Duration(days: 1)),
      ),
      LedgerEntry(
        id: 'h4',
        title: 'Mobile Data Pack',
        amount: 399,
        type: LedgerType.expense,
        category: 'Utilities',
        date: today.subtract(const Duration(days: 2)),
      ),
      LedgerEntry(
        id: 'h5',
        title: 'Tutoring Session',
        amount: 2000,
        type: LedgerType.income,
        category: 'Work',
        date: today.subtract(const Duration(days: 4)),
      ),
    ];
  }
}
