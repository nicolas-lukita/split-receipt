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

  group('allocate', () {
    test('follows the weights', () {
      expect(allocate(100, [3, 1, 0]), [75, 25, 0]);
    });

    test('gives left-over units to the largest remainders', () {
      expect(allocate(10, [1, 2, 4]), [1, 3, 6]);
    });

    test('works for discounts and without weights', () {
      expect(allocate(-100, [1, 2]), [-33, -67]);
      expect(allocate(100, [0, 0]), [50, 50]);
      expect(allocate(100, []), isEmpty);
    });

    test('does not overflow on large amounts', () {
      const large = 99999999999;
      expect(allocate(large, [large, large]).reduce((a, b) => a + b), large);
    });
  });
}
