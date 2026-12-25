/// Currencies the app can format. [decimalDigits] also defines the size of the
/// minor unit in which every amount is stored.
enum Currency {
  usd('USD', r'$', 'US dollar'),
  eur('EUR', '€', 'Euro'),
  gbp('GBP', '£', 'British pound'),
  sgd('SGD', r'S$', 'Singapore dollar'),
  hkd('HKD', r'HK$', 'Hong Kong dollar'),
  twd('TWD', r'NT$', 'New Taiwan dollar', decimalDigits: 0),
  idr('IDR', 'Rp', 'Indonesian rupiah', decimalDigits: 0),
  jpy('JPY', '¥', 'Japanese yen', decimalDigits: 0),
  myr('MYR', 'RM', 'Malaysian ringgit'),
  aud('AUD', r'A$', 'Australian dollar');

  const Currency(this.code, this.symbol, this.label, {this.decimalDigits = 2});

  final String code;
  final String symbol;
  final String label;
  final int decimalDigits;
}
