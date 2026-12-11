// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Hisab Khata';

  @override
  String get netBalance => 'Net Balance';

  @override
  String get income => 'Income';

  @override
  String get expense => 'Expense';

  @override
  String get addEntry => 'Add Transaction';

  @override
  String get summaryTitle => '7-Day Summary';

  @override
  String get titleLabel => 'Title';

  @override
  String get amountLabel => 'Amount (BDT)';

  @override
  String get categoryLabel => 'Category';

  @override
  String get saveEntry => 'Save Entry';

  @override
  String get allFilter => 'All';

  @override
  String get noEntries => 'No transactions recorded yet.';

  @override
  String get categoryBreakdown => 'Category Breakdown';
}
