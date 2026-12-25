import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/history/bloc.dart';
import 'package:split_receipt/blocs/history/state.dart';
import 'package:split_receipt/components/app_page.dart';
import 'package:split_receipt/components/bill_tile.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/pages/result/result_page.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  static const path = '/history';
  static final route = GoRoute(
    path: path,
    builder: (context, state) => const HistoryPage(),
  );

  void _delete(BuildContext context, Bill bill) {
    final bloc = context.read<HistoryBloc>()..add(BillDeleted(bill.id));

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          persist: false,
          content: Text('Deleted ${bill.label}'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => bloc.add(BillSaved(bill)),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HistoryBloc, HistoryState>(
      builder: (context, state) => AppPage(
        title: 'Receipts',
        slivers: [
          if (state.bills.isEmpty)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text('Receipts you print are kept here.'),
              ),
            ),
          SliverList.separated(
            itemCount: state.bills.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final bill = state.bills[index];
              return Dismissible(
                key: ValueKey(bill.id),
                direction: DismissDirection.endToStart,
                background: const Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.only(right: 16),
                    child: Icon(Icons.delete_outline),
                  ),
                ),
                onDismissed: (_) => _delete(context, bill),
                child: BillTile(
                  bill: bill,
                  onTap: () => context.push(ResultPage.location(bill.id)),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
