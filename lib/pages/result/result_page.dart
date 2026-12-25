import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/split/bloc.dart';
import 'package:split_receipt/components/app_page.dart';
import 'package:split_receipt/components/receipt/receipt.dart';
import 'package:split_receipt/components/receipt/receipt_printer.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/pages/home/home_page.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  static const path = '/result';
  static final route = GoRoute(
    path: path,
    builder: (context, state) => const ResultPage(),
  );

  @override
  Widget build(BuildContext context) {
    final bill = context.watch<SplitBloc>().state;

    return Scaffold(
      appBar: AppBar(title: const Text('Receipt')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppPage.maxContentWidth,
            ),
            child: ReceiptPrinter(
              lineCount: _lineCount(bill),
              receipt: Receipt(bill: bill),
              bottom: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                child: FilledButton(
                  onPressed: () => context.go(HomePage.path),
                  child: const Text('Done'),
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
