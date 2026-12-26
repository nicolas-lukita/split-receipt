import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/split/bloc.dart';
import 'package:split_receipt/components/app_page.dart';
import 'package:split_receipt/components/total_bar.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/pages/assign/components/assign_item_card.dart';
import 'package:split_receipt/pages/details/details_page.dart';

class AssignPage extends StatelessWidget {
  const AssignPage({super.key});

  static const path = '/assign';
  static final route = GoRoute(
    path: path,
    builder: (context, state) => const AssignPage(),
  );

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SplitBloc>();

    return BlocBuilder<SplitBloc, Bill>(
      builder: (context, bill) {
        final unassigned = bill.unassignedItems.length;

        return AppPage(
          title: 'Who had what?',
          bottom: TotalBar(
            bill: bill,
            actionLabel: 'Add details',
            // Going on with unclaimed items would leave part of the bill
            // unpaid.
            onAction: unassigned == 0
                ? () => context.push(DetailsPage.path)
                : null,
          ),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(top: 8, bottom: 16),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'Tap everyone who shared an item. '
                  'Its price is split between them.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ),
            SliverList.separated(
              itemCount: bill.items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = bill.items[index];
                return AssignItemCard(
                  key: ValueKey(item.id),
                  bill: bill,
                  item: item,
                  onToggle: (person) => bloc.add(
                    ItemShareToggled(itemId: item.id, personId: person.id),
                  ),
                );
              },
            ),
            if (unassigned > 0)
              SliverPadding(
                padding: const EdgeInsets.only(top: 16),
                sliver: SliverToBoxAdapter(
                  child: OutlinedButton(
                    onPressed: () => bloc.add(const UnassignedItemsShared()),
                    child: Text(
                      unassigned == 1
                          ? 'Share the last item with everyone'
                          : 'Share the other $unassigned items with everyone',
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
