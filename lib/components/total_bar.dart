import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/total_display.dart';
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TotalDisplay(amount: formatMoney(bill.total, bill.currency)),
        const SizedBox(height: 12),
        FilledButton(onPressed: onAction, child: Text(actionLabel)),
      ],
    );
  }
}
