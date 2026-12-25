import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/common.dart';
import 'package:split_receipt/theme.dart';

class TransactionItem extends StatelessWidget {
  const TransactionItem(
      {super.key,
      required this.transaction,
      required this.onRemoveTransaction});
  final Transaction transaction;
  final Function(String) onRemoveTransaction;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      margin: EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
          color: Colors.grey[400], borderRadius: BorderRadius.circular(4)),
      child: Row(
        children: [
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                transaction.name,
                style: TextStyles.heading04,
              ),
              Text(
                "\$${transaction.amount}",
                style: TextStyles.body01,
              ),
            ],
          )),
          InkWell(
            onTap: () => onRemoveTransaction(transaction.id),
            child: Icon(
              Icons.delete,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
