import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/app_surface.dart';
import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/models/person.dart';

/// One item with a chip for each person who may have shared it.
class AssignItemCard extends StatelessWidget {
  const AssignItemCard({
    super.key,
    required this.bill,
    required this.item,
    required this.onToggle,
  });

  final Bill bill;
  final BillItem item;
  final ValueChanged<Person> onToggle;

  String get _summary {
    return switch (item.sharedBy.length) {
      0 => 'Nobody yet',
      1 => 'One person pays all of it',
      final count =>
        '$count people, about '
            '${formatMoney((item.amount / count).round(), bill.currency)} each',
    };
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(item.name, style: textTheme.titleMedium)),
              const SizedBox(width: 12),
              Text(
                formatMoney(item.amount, bill.currency),
                style: textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(_summary, style: textTheme.bodySmall),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final person in bill.people)
                FilterChip(
                  label: Text(bill.nameOf(person)),
                  selected: item.sharedBy.contains(person.id),
                  onSelected: (_) => onToggle(person),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
