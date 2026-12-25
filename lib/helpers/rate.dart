/// 100% in thousandths of a percent.
const maxRate = 100000;

/// Reads a percentage such as `8.875` or `7,5` as thousandths of a percent.
/// Empty input is 0. Returns null when it is not between 0 and 100.
int? parseRate(String input) {
  final text = input.trim().replaceAll(',', '.');
  if (text.isEmpty) return 0;
  if (!RegExp(r'^\d{1,3}(\.\d{0,3})?$').hasMatch(text)) return null;

  final rate = (double.parse(text) * 1000).round();
  return rate <= maxRate ? rate : null;
}

/// Writes a rate without needless zeros: 8875 as `8.875`, 10000 as `10`.
String formatRate(int rate) {
  return (rate / 1000).toStringAsFixed(3).replaceFirst(RegExp(r'\.?0+$'), '');
}
