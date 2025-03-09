import 'package:intl/intl.dart';

extension StringExtension on String {
  /// Formats String into a String with commas and decimal places defaults to 2
  toCommasAndDecimalNumber({int decimal = 2}) {
    final NumberFormat formatNumber = NumberFormat("#,##0.${'0' * decimal}");
    try {
      final double number = double.parse(this);
      return formatNumber.format(number);
    } catch (e) {
      return this;
    }
  }

  String toPercentage({int decimal = 2, bool fromDecimal = false}) {
    final number = fromDecimal
        ? toCommasAndDecimalNumber(decimal: decimal * 100)
        : toCommasAndDecimalNumber(decimal: decimal);
    return "$number%";
  }

  /// Formats String Date into desired String Date
  String convertDateString(
      {String from = 'yyyy-MM-dd', String to = 'd MMMM yyyy'}) {
    final inputFormat = DateFormat(from);
    final outputFormat = DateFormat(to);

    try {
      DateTime parsedDate = inputFormat.parse(this);
      return outputFormat.format(parsedDate);
    } catch (e) {
      return this;
    }
  }
}
