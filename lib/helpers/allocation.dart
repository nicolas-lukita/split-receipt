/// Splits [amount] minor units into [parts] whole amounts that add up exactly.
///
/// The left-over units go to consecutive parts, starting at [firstExtra].
List<int> splitEvenly(int amount, int parts, {int firstExtra = 0}) {
  if (parts <= 0) return const [];
  final base = amount ~/ parts;
  final extras = amount.remainder(parts).abs();
  final result = List.filled(parts, base);
  for (var i = 0; i < extras; i++) {
    result[(firstExtra + i) % parts] += amount.sign;
  }
  return result;
}
