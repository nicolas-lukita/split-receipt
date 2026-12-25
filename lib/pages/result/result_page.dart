import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/history/bloc.dart';
import 'package:split_receipt/blocs/split/bloc.dart';
import 'package:split_receipt/components/app_page.dart';
import 'package:split_receipt/components/receipt/receipt.dart';
import 'package:split_receipt/components/receipt/receipt_printer.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/pages/home/home_page.dart';
import 'package:split_receipt/pages/items/items_page.dart';
import 'package:split_receipt/pages/result/components/payments_sheet.dart';

/// The receipt of a bill from the history.
class ResultPage extends StatelessWidget {
  const ResultPage({super.key, required this.billId, this.animate = false});

  static final route = GoRoute(
    path: '/receipts/:id',
    builder: (context, state) => ResultPage(
      billId: state.pathParameters['id']!,
      animate: state.uri.queryParameters.containsKey('print'),
    ),
  );

  /// With [print], the receipt comes out of the printer first.
  static String location(String billId, {bool print = false}) {
    return '/receipts/$billId${print ? '?print' : ''}';
  }

  final String billId;
  final bool animate;

  void _splitAgain(BuildContext context, Bill bill) {
    context.read<SplitBloc>().add(SplitStarted(bill.mode, people: bill.people));
    context
      ..go(HomePage.path)
      ..push(ItemsPage.path);
  }

  @override
  Widget build(BuildContext context) {
    final bill = context.watch<HistoryBloc>().state.billById(billId);
    if (bill == null) {
      return const AppPage(
        title: 'Receipt',
        slivers: [SliverToBoxAdapter(child: Text('This receipt was deleted.'))],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Receipt'),
        actions: [
          IconButton(
            tooltip: 'New bill with these people',
            onPressed: () => _splitAgain(context, bill),
            icon: const Icon(Icons.group_add_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppPage.maxContentWidth,
            ),
            child: ReceiptPrinter(
              animate: animate,
              lineCount: _lineCount(bill),
              receipt: Receipt(bill: bill),
              bottom: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                child: Row(
                  spacing: 12,
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => PaymentsSheet.show(context, billId),
                        child: const Text('Who paid?'),
                      ),
                    ),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => context.go(HomePage.path),
                        child: const Text('Done'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  int _lineCount(Bill bill) {
    final shares = bill.items.fold(0, (sum, i) => sum + i.sharedBy.length);
    return 14 +
        bill.adjustments.length +
        bill.items.length +
        bill.people.length +
        shares;
  }
}
