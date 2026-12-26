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

/// Divides [amount] minor units in proportion to [weights], adding up exactly.
///
/// Left-over units go to the parts that were rounded down the most. Without
/// any weight, the amount is split evenly.
List<int> allocate(int amount, List<int> weights) {
  final totalWeight = weights.fold(0, (sum, weight) => sum + weight);
  if (totalWeight == 0) return splitEvenly(amount, weights.length);

  final divisor = BigInt.from(totalWeight);
  final result = <int>[];
  final remainders = <BigInt>[];
  for (final weight in weights) {
    // The product of two large amounts does not fit in 64 bits.
    final share = BigInt.from(amount.abs()) * BigInt.from(weight);
    result.add((share ~/ divisor).toInt());
    remainders.add(share % divisor);
  }

  final leftOver =
      amount.abs() - result.fold<int>(0, (sum, part) => sum + part);
  final byRemainder = List.generate(weights.length, (index) => index)
    ..sort((a, b) {
      final order = remainders[b].compareTo(remainders[a]);
      return order != 0 ? order : a.compareTo(b);
    });
  for (final index in byRemainder.take(leftOver)) {
    result[index]++;
  }
  return [for (final part in result) part * amount.sign];
}
