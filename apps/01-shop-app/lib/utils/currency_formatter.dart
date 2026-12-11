import 'package:intl/intl.dart';

class CurrencyFormatter {
  const CurrencyFormatter._();

  static String formatBdt(double amount, {String locale = 'en'}) {
    final formatter = NumberFormat.currency(
      locale: locale == 'bn' ? 'bn_BD' : 'en_US',
      symbol: '৳',
      decimalDigits: amount % 1 == 0 ? 0 : 2,
    );
    return formatter.format(amount);
  }
}
