import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/app_surface.dart';
import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/models/currency.dart';

class ItemTile extends StatelessWidget {
  const ItemTile({
    super.key,
    required this.item,
    required this.currency,
    required this.onEdit,
    required this.onRemove,
  });

  final BillItem item;
  final Currency currency;
  final VoidCallback onEdit;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppSurface(
      onTap: onEdit,
      padding: const EdgeInsets.fromLTRB(16, 6, 4, 6),
      child: Row(
        children: [
          Expanded(child: Text(item.name, style: textTheme.titleMedium)),
          const SizedBox(width: 12),
          Text(
            formatMoney(item.amount, currency),
            style: textTheme.titleMedium,
          ),
          IconButton(
            tooltip: 'Remove ${item.name}',
            onPressed: onRemove,
            icon: const Icon(Icons.close),
          ),
        ],
      ),
    );
  }
}
