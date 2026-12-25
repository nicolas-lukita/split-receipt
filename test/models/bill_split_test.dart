import 'package:flutter_test/flutter_test.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/models/bill_split.dart';
import 'package:split_receipt/models/person.dart';

void main() {
  const people = [
    Person(id: 'a', name: 'Ana'),
    Person(id: 'b'),
    Person(id: 'c'),
  ];

  Bill bill(SplitMode mode, List<BillItem> items) => Bill(
    id: '1',
    createdAt: DateTime(2026),
    mode: mode,
    items: items,
    people: people,
  );

  test('an equal split adds up to the total', () {
    final split = BillSplit.of(
      bill(SplitMode.equal, const [
        BillItem(id: '1', name: 'Pizza', amount: 1000),
      ]),
    );

    expect(split.total, 1000);
    expect(split.shares.map((share) => share.total), [334, 333, 333]);
  });

  test('a split by item charges only the people who shared it', () {
    final split = BillSplit.of(
      bill(SplitMode.byItem, const [
        BillItem(id: '1', name: 'Pizza', amount: 1000, sharedBy: ['a', 'b']),
        BillItem(id: '2', name: 'Soda', amount: 300, sharedBy: ['c']),
      ]),
    );

    expect(split.shares.map((share) => share.total), [500, 500, 300]);
    expect(split.shares.first.lines.single.sharedWith, 2);
  });

  test('left-over cents do not all go to the same person', () {
    final split = BillSplit.of(
      bill(SplitMode.byItem, const [
        BillItem(id: '1', name: 'A', amount: 100, sharedBy: ['a', 'b', 'c']),
        BillItem(id: '2', name: 'B', amount: 100, sharedBy: ['a', 'b', 'c']),
        BillItem(id: '3', name: 'C', amount: 100, sharedBy: ['a', 'b', 'c']),
      ]),
    );

    expect(split.shares.map((share) => share.total), [100, 100, 100]);
  });

  test('people without a name are numbered', () {
    final sample = bill(SplitMode.equal, const []);
    expect(people.map(sample.nameOf), ['Ana', 'Person 2', 'Person 3']);
  });
}
