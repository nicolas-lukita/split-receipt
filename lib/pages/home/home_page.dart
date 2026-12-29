import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/history/bloc.dart';
import 'package:split_receipt/blocs/split/bloc.dart';
import 'package:split_receipt/components/app_page.dart';
import 'package:split_receipt/components/bill_tile.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/pages/appearance/appearance_page.dart';
import 'package:split_receipt/pages/history/history_page.dart';
import 'package:split_receipt/pages/home/components/printer_header.dart';
import 'package:split_receipt/pages/home/components/sample_receipt.dart';
import 'package:split_receipt/pages/home/components/split_mode_card.dart';
import 'package:split_receipt/pages/items/items_page.dart';
import 'package:split_receipt/pages/result/result_page.dart';
import 'package:split_receipt/theme/app_tokens.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const path = '/home';
  static final route = GoRoute(
    path: path,
    builder: (context, state) => const HomePage(),
  );

  void _start(BuildContext context, SplitMode mode) {
    context.read<SplitBloc>().add(SplitStarted(mode));
    context.push(ItemsPage.path);
  }

  static const _recentCount = 3;

  @override
  Widget build(BuildContext context) {
    final history = context.watch<HistoryBloc>().state;
    final draft = context.watch<SplitBloc>().state;
    final hasDraft =
        draft.items.isNotEmpty && history.billById(draft.id) == null;
    final textTheme = Theme.of(context).textTheme;

    return AppPage(
      actions: [
        IconButton(
          tooltip: 'Appearance',
          onPressed: () => context.push(AppearancePage.path),
          icon: const Icon(Icons.palette_outlined),
        ),
      ],
      slivers: [
        SliverList.list(
          children: [
            const SizedBox(height: 24),
            if (AppTokens.of(context).printsInRed)
              const PrinterHeader(title: 'Split the bill')
            else
              Text('Split the bill', style: textTheme.displaySmall),
            const SizedBox(height: 24),
            SplitModeCard(
              icon: Icons.groups_outlined,
              title: 'Split equally',
              description: 'Everyone pays the same amount.',
              onTap: () => _start(context, SplitMode.equal),
            ),
            const SizedBox(height: 16),
            SplitModeCard(
              icon: Icons.checklist,
              title: 'Split by item',
              description: 'Everyone pays for what they had.',
              onTap: () => _start(context, SplitMode.byItem),
            ),
            if (hasDraft) ...[
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => context.push(ItemsPage.path),
                child: Text(
                  'Continue with ${draft.label}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
            if (history.bills.isEmpty)
              const SampleReceipt()
            else
              Padding(
                padding: const EdgeInsets.only(top: 32, bottom: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text('Receipts', style: textTheme.titleLarge),
                    ),
                    TextButton(
                      onPressed: () => context.push(HistoryPage.path),
                      style: TextButton.styleFrom(
                        foregroundColor: textTheme.titleLarge?.color,
                      ),
                      child: const Text('See all'),
                    ),
                  ],
                ),
              ),
          ],
        ),
        SliverList.separated(
          itemCount: math.min(history.bills.length, _recentCount),
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final bill = history.bills[index];
            return BillTile(
              bill: bill,
              onTap: () => context.push(ResultPage.location(bill.id)),
            );
          },
        ),
      ],
    );
  }
}
