import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/history/bloc.dart';
import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/models/bill_split.dart';

/// Lets the user check off who has paid.
class PaymentsSheet extends StatelessWidget {
  const PaymentsSheet({super.key, required this.billId});

  final String billId;

  static Future<void> show(BuildContext context, String billId) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.7,
      ),
      builder: (_) => PaymentsSheet(billId: billId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.watch<HistoryBloc>();
    final bill = bloc.state.billById(billId);
    if (bill == null) return const SizedBox.shrink();

    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Who has paid?',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: 8),
          for (final share in BillSplit.of(bill).shares)
            CheckboxListTile(
              title: Text(bill.nameOf(share.person)),
              subtitle: Text(formatMoney(share.total, bill.currency)),
              value: bill.paidBy.contains(share.person.id),
              onChanged: (_) => bloc.add(
                PaymentToggled(billId: billId, personId: share.person.id),
              ),
            ),
        ],
      ),
    );
  }
}
