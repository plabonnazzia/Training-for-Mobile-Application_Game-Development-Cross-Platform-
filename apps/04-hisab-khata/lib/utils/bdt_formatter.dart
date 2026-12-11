import 'package:intl/intl.dart';

class BdtFormatter {
  static final NumberFormat _whole = NumberFormat('#,##0', 'en_US');
  static final NumberFormat _decimal = NumberFormat('#,##0.00', 'en_US');

  static String format(double amount) {
    final abs = amount.abs();
    final prefix = amount < 0 ? '-৳' : '৳';
    if (abs == abs.roundToDouble()) {
      return '$prefix${_whole.format(abs.round())}';
    }
    return '$prefix${_decimal.format(abs)}';
  }
}
