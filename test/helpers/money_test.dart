import 'package:flutter_test/flutter_test.dart';
import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/models/currency.dart';

void main() {
  test('formatMoney uses the symbol and decimals of the currency', () {
    expect(formatMoney(123456, Currency.usd), r'$1,234.56');
    expect(formatMoney(5, Currency.eur), '€0.05');
    expect(formatMoney(25000, Currency.idr), 'Rp25,000');
    expect(formatMoney(-150, Currency.usd), r'-$1.50');
  });

  test('formatEditableAmount leaves out separators', () {
    expect(formatEditableAmount(123450, Currency.usd), '1234.50');
    expect(formatEditableAmount(25000, Currency.idr), '25000');
  });

  group('parseMoney', () {
    const accepted = {
      '12': 1200,
      '12.5': 1250,
      '12,50': 1250,
      '12.': 1200,
      '0.05': 5,
      '1,250': 125000,
      '1,250.75': 125075,
      '1.250,75': 125075,
      ' 7 ': 700,
    };
    accepted.forEach((input, expected) {
      test('reads "$input"', () {
        expect(parseMoney(input, Currency.usd), expected);
      });
    });

    for (final input in ['', '.', ',5', 'abc', '-5', '0', '1..2', '12.3456']) {
      test('rejects "$input"', () {
        expect(parseMoney(input, Currency.usd), isNull);
      });
    }

    test('treats separators as thousands without a minor unit', () {
      expect(parseMoney('25.000', Currency.idr), 25000);
      expect(parseMoney('1,250,000', Currency.idr), 1250000);
      expect(parseMoney('12.5', Currency.idr), isNull);
    });

    test('rejects absurdly large amounts', () {
      expect(parseMoney('1000000000', Currency.usd), isNull);
      expect(parseMoney('9' * 40, Currency.usd), isNull);
    });
  });
}
