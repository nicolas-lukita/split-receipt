import 'package:flutter_test/flutter_test.dart';
import 'package:split_receipt/helpers/receipt_text.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/models/person.dart';

void main() {
  test('lists what everyone pays and who has paid', () {
    final bill = Bill(
      id: '1',
      createdAt: DateTime(2026),
      title: 'Luigi',
      items: const [BillItem(id: '1', name: 'Pizza', amount: 2001)],
      people: const [
        Person(id: 'a', name: 'Maya'),
        Person(id: 'b'),
      ],
      paidBy: const ['b'],
    );

    expect(
      receiptText(bill),
      'Luigi: \$20.01\nMaya: \$10.01\nPerson 2: \$10.00 (paid)',
    );
  });
}
