import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/app_surface.dart';
import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_split.dart';

/// What one person pays, with the items behind it.
class ShareCard extends StatelessWidget {
  const ShareCard({super.key, required this.bill, required this.share});

  final Bill bill;
  final PersonShare share;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    Widget row(String label, int amount, TextStyle? style) {
      return Row(
        children: [
          Expanded(child: Text(label, style: style)),
          const SizedBox(width: 12),
          Text(formatMoney(amount, bill.currency), style: style),
        ],
      );
    }

    return AppSurface(
      child: Column(
        spacing: 4,
        children: [
          row(bill.nameOf(share.person), share.total, textTheme.titleMedium),
          for (final line in share.lines)
            row(
              line.sharedWith == 1
                  ? line.item.name
                  : '${line.item.name} (1/${line.sharedWith})',
              line.amount,
              textTheme.bodyMedium,
            ),
        ],
      ),
    );
  }
}
