import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/models/bill.dart';

/// Bottom bar that shows the running total above the button to the next step.
class TotalBar extends StatelessWidget {
  const TotalBar({
    super.key,
    required this.bill,
    required this.actionLabel,
    required this.onAction,
  });

  final Bill bill;
  final String actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Total', style: textTheme.bodyLarge),
            Text(
              formatMoney(bill.subtotal, bill.currency),
              style: textTheme.titleLarge,
            ),
          ],
        ),
        const SizedBox(height: 12),
        FilledButton(onPressed: onAction, child: Text(actionLabel)),
      ],
    );
  }
}
