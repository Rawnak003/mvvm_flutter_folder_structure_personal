// core/utils/formatters/currency_formatter.dart

import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  /// Default: USD style
  static String format(
      num amount, {
        String locale = 'en_US',
        String symbol = '\$',
        int decimalDigits = 2,
      }) {
    final formatter = NumberFormat.currency(
      locale: locale,
      symbol: symbol,
      decimalDigits: decimalDigits,
    );

    return formatter.format(amount);
  }

  /// Bangladesh Taka
  static String formatBDT(num amount) {
    final formatter = NumberFormat.currency(
      locale: 'bn_BD',
      symbol: '৳',
      decimalDigits: 2,
    );

    return formatter.format(amount);
  }

  /// Without symbol
  static String formatNumber(num amount) {
    final formatter = NumberFormat('#,##0.00');
    return formatter.format(amount);
  }

  /// Compact (1K, 1M)
  static String compact(num amount) {
    return NumberFormat.compact().format(amount);
  }
}