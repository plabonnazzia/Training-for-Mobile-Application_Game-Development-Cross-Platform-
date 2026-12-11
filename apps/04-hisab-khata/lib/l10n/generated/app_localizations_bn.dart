// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'হিসাব খাতা';

  @override
  String get netBalance => 'নিট ব্যালেন্স';

  @override
  String get income => 'আয়';

  @override
  String get expense => 'ব্যয়';

  @override
  String get addEntry => 'নতুন হিসাব';

  @override
  String get summaryTitle => '৭ দিনের সারসংক্ষেপ';

  @override
  String get titleLabel => 'বিবরণ';

  @override
  String get amountLabel => 'পরিমাণ (টাকা)';

  @override
  String get categoryLabel => 'খাত';

  @override
  String get saveEntry => 'সংরক্ষণ করুন';

  @override
  String get allFilter => 'সব';

  @override
  String get noEntries => 'এখনও কোনো লেনদেন নেই।';

  @override
  String get categoryBreakdown => 'খাতভিত্তিক হিসাব';
}
