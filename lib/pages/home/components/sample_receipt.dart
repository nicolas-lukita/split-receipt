import 'package:flutter/widgets.dart';
import 'package:split_receipt/components/receipt/receipt.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/models/person.dart';

/// Shows a new user what they will get, until they have receipts of their own.
class SampleReceipt extends StatelessWidget {
  const SampleReceipt({super.key});

  static final _bill = Bill(
    id: 'sample-receipt',
    createdAt: DateTime(2026, 6, 12, 20, 45),
    title: 'Corner bistro',
    items: const [
      BillItem(id: '1', name: 'Fish and chips', amount: 1650),
      BillItem(id: '2', name: 'Garden salad', amount: 1100),
      BillItem(id: '3', name: 'Lemonade, jug', amount: 850),
    ],
    people: const [
      Person(id: '1', name: 'You'),
      Person(id: '2', name: 'Sam'),
      Person(id: '3', name: 'Priya'),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Example of a printed receipt',
      image: true,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Transform.rotate(
            angle: -0.035,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SizedBox(
                width: Receipt.width * 0.8,
                child: FittedBox(child: Receipt(bill: _bill)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
