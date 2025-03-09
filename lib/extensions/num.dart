import 'package:intl/intl.dart';

extension NumExtension on num {
  /// Formats num (int or double) into a String with commas and decimal places defaults to 2
  String toCommasAndDecimalNumber({int decimal = 2}) {
    final pattern = decimal == 0 ? '#,##0' : '#,##0.${'0' * decimal}';
    final NumberFormat formatNumber = NumberFormat(pattern);
    return formatNumber.format(this);
  }

  String toPercentage({int decimal = 2, bool fromDecimal = false}) {
    final number = fromDecimal
        ? toCommasAndDecimalNumber(decimal: decimal * 100)
        : toCommasAndDecimalNumber(decimal: decimal);
    return "$number%";
  }
}
