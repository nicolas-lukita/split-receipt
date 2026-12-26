import 'package:flutter_test/flutter_test.dart';
import 'package:split_receipt/helpers/allocation.dart';

void main() {
  group('splitEvenly', () {
    test('gives the left-over units to the first parts', () {
      expect(splitEvenly(1000, 3), [334, 333, 333]);
    });

    test('starts the left-over units at firstExtra and wraps around', () {
      expect(splitEvenly(1001, 3, firstExtra: 2), [334, 333, 334]);
    });

    test('always adds up to the amount', () {
      for (var amount = -50; amount < 200; amount++) {
        for (var parts = 1; parts < 12; parts++) {
          final result = splitEvenly(amount, parts, firstExtra: amount.abs());
          expect(result.fold(0, (a, b) => a + b), amount);
        }
      }
    });

    test('returns nothing for no parts', () {
      expect(splitEvenly(100, 0), isEmpty);
    });
  });
}
