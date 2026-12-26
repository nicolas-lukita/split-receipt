import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/split/bloc.dart';
import 'package:split_receipt/components/app_page.dart';
import 'package:split_receipt/components/total_bar.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_split.dart';
import 'package:split_receipt/pages/home/home_page.dart';
import 'package:split_receipt/pages/result/components/share_card.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  static const path = '/result';
  static final route = GoRoute(
    path: path,
    builder: (context, state) => const ResultPage(),
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplitBloc, Bill>(
      builder: (context, bill) {
        final shares = BillSplit.of(bill).shares;

        return AppPage(
          title: 'Receipt',
          bottom: TotalBar(
            bill: bill,
            actionLabel: 'Done',
            onAction: () => context.go(HomePage.path),
          ),
          slivers: [
            SliverList.separated(
              itemCount: shares.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  ShareCard(bill: bill, share: shares[index]),
            ),
          ],
        );
      },
    );
  }
}
