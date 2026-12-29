import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/app_surface.dart';
import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/theme/app_tokens.dart';

/// A bill in a list, with its total and how many people have paid.
class BillTile extends StatelessWidget {
  const BillTile({super.key, required this.bill, required this.onTap});

  final Bill bill;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final date = DateFormat('d MMM yyyy', 'en_US').format(bill.createdAt);

    return AppSurface(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bill.label,
                  style: textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(date, style: textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatMoney(bill.total, bill.currency),
                style: AppTokens.of(context).amountStyle,
              ),
              Text(
                bill.isSettled
                    ? 'Settled'
                    : '${bill.paidBy.length} of ${bill.people.length} paid',
                style: textTheme.bodySmall?.copyWith(
                  color: bill.isSettled ? null : theme.colorScheme.secondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
