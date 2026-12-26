import 'package:flutter_test/flutter_test.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_extras.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/models/bill_split.dart';
import 'package:split_receipt/models/person.dart';

void main() {
  test('charges service before tax, and the tip without either', () {
    const extras = BillExtras(
      discount: 1000,
      serviceRate: 10000,
      taxRate: 9000,
      tipRate: 5000,
    );

    expect(extras.adjustmentsFor(11000), const [
      Adjustment(AdjustmentKind.discount, -1000),
      Adjustment(AdjustmentKind.service, 1000, rate: 10000),
      Adjustment(AdjustmentKind.tax, 990, rate: 9000),
      Adjustment(AdjustmentKind.tip, 500, rate: 5000),
    ]);
  });

  test('leaves out extras that do not apply', () {
    expect(const BillExtras().adjustmentsFor(1000), isEmpty);
  });

  test('a discount never makes the bill negative', () {
    final adjustments = const BillExtras(discount: 5000).adjustmentsFor(1000);
    expect(adjustments.single.amount, -1000);
  });

  group('shares', () {
    Bill bill(SplitMode mode, BillExtras extras) => Bill(
      id: '1',
      createdAt: DateTime(2026),
      mode: mode,
      extras: extras,
      people: const [
        Person(id: 'a'),
        Person(id: 'b'),
        Person(id: 'c'),
      ],
      items: const [
        BillItem(id: '1', name: 'Steak', amount: 3000, sharedBy: ['a']),
        BillItem(id: '2', name: 'Soup', amount: 1000, sharedBy: ['b']),
      ],
    );

    test('follow what everyone ordered when splitting by item', () {
      final split = BillSplit.of(
        bill(SplitMode.byItem, const BillExtras(tipRate: 10000)),
      );
      expect(split.total, 4400);
      expect(split.shares.map((share) => share.extras), [300, 100, 0]);
      expect(split.shares.map((share) => share.total), [3300, 1100, 0]);
    });

    test('add up to the total for awkward rates', () {
      for (final mode in SplitMode.values) {
        for (var rate = 0; rate < 30000; rate += 777) {
          final split = BillSplit.of(
            bill(
              mode,
              BillExtras(discount: rate ~/ 10, taxRate: rate, tipRate: rate),
            ),
          );
          final sum = split.shares.fold(0, (sum, share) => sum + share.total);
          expect(sum, split.total);
        }
      }
    });
  });

  test('reads bills that were saved without extras', () {
    final json = Bill(id: '1', createdAt: DateTime(2026)).toJson()
      ..remove('extras')
      ..remove('title');
    expect(Bill.fromJson(json).extras, const BillExtras());
  });
}
