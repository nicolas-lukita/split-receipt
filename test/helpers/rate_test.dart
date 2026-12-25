import 'package:flutter_test/flutter_test.dart';
import 'package:split_receipt/helpers/rate.dart';

void main() {
  test('parseRate reads up to three decimals', () {
    expect(parseRate(''), 0);
    expect(parseRate('10'), 10000);
    expect(parseRate('8.875'), 8875);
    expect(parseRate('7,5'), 7500);
    expect(parseRate('100'), 100000);
  });

  test('parseRate rejects anything else', () {
    for (final input in ['100.001', '200', '1.2345', '.', '1.2.3']) {
      expect(parseRate(input), isNull, reason: input);
    }
  });

  test('formatRate leaves out needless zeros', () {
    expect(formatRate(0), '0');
    expect(formatRate(10000), '10');
    expect(formatRate(7500), '7.5');
    expect(formatRate(8875), '8.875');
  });
}
