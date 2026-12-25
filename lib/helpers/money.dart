import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:split_receipt/models/currency.dart';

/// Largest amount accepted for one item, in major units.
const _maxMajorUnits = 1000000000;

/// Formats [amount] minor units, for example `1250` as `$12.50`.
String formatMoney(int amount, Currency currency) {
  final sign = amount < 0 ? '-' : '';
  return '$sign${currency.symbol}${formatAmount(amount.abs(), currency)}';
}

/// Like [formatMoney], without the currency symbol.
String formatAmount(int amount, Currency currency) {
  final digits = currency.decimalDigits;
  final pattern = digits == 0 ? '#,##0' : '#,##0.${'0' * digits}';
  return NumberFormat(pattern, 'en_US').format(amount / _minorPerMajor(digits));
}

/// Formats [amount] for a text field, without thousands separators.
String formatEditableAmount(int amount, Currency currency) {
  final digits = currency.decimalDigits;
  return (amount / _minorPerMajor(digits)).toStringAsFixed(digits);
}

/// Parses what a user typed into minor units, or returns null when it is not a
/// positive amount.
///
/// Accepts a dot or a comma as decimal separator, since keyboards offer
/// different ones by region, and separators between groups of three digits.
int? parseMoney(String input, Currency currency) {
  final text = input.trim();
  if (!RegExp(r'^\d[\d.,]*$').hasMatch(text)) return null;

  final digits = currency.decimalDigits;
  final separator = text.lastIndexOf(RegExp('[.,]'));
  final trailing = separator < 0 ? 0 : text.length - separator - 1;
  final hasDecimals = separator >= 0 && trailing <= digits;

  final whole = hasDecimals ? text.substring(0, separator) : text;
  final decimals = hasDecimals ? text.substring(separator + 1) : '';
  if (!RegExp(r'^(\d+|\d{1,3}([.,]\d{3})+)$').hasMatch(whole)) return null;

  final major = int.tryParse(whole.replaceAll(RegExp('[.,]'), ''));
  if (major == null || major >= _maxMajorUnits) return null;

  final minor = decimals.isEmpty
      ? 0
      : int.parse(decimals.padRight(digits, '0'));
  final amount = major * _minorPerMajor(digits) + minor;
  return amount > 0 ? amount : null;
}

/// Converts [amount] when the currency of a bill changes, so that 12.50 stays
/// 12.50, rounded when [to] has fewer decimals. This is not an exchange rate.
int rescaleAmount(int amount, {required Currency from, required Currency to}) {
  final scaled =
      amount *
      _minorPerMajor(to.decimalDigits) /
      _minorPerMajor(from.decimalDigits);
  return scaled.round();
}

int _minorPerMajor(int digits) => math.pow(10, digits).toInt();
