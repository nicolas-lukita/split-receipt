import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/split/bloc.dart';
import 'package:split_receipt/components/app_page.dart';
import 'package:split_receipt/components/total_bar.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/pages/items/components/currency_button.dart';
import 'package:split_receipt/pages/items/components/item_form.dart';
import 'package:split_receipt/pages/items/components/item_tile.dart';
import 'package:split_receipt/pages/people/people_page.dart';

class ItemsPage extends StatelessWidget {
  const ItemsPage({super.key});

  static const path = '/items';
  static final route = GoRoute(
    path: path,
    builder: (context, state) => const ItemsPage(),
  );

  void _add(BuildContext context, String name, int amount) {
    context.read<SplitBloc>().add(ItemAdded(name: name, amount: amount));
  }

  void _remove(BuildContext context, Bill bill, BillItem item) {
    final bloc = context.read<SplitBloc>()..add(ItemRemoved(item.id));
    final index = bill.items.indexOf(item);

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          persist: false,
          content: Text('Removed ${item.name}'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => bloc.add(ItemRestored(item: item, index: index)),
          ),
        ),
      );
  }

  Future<void> _edit(BuildContext context, Bill bill, BillItem item) {
    final bloc = context.read<SplitBloc>();
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          0,
          20,
          24 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SafeArea(
          child: ItemForm(
            currency: bill.currency,
            item: item,
            onSubmit: (name, amount) {
              bloc.add(
                ItemUpdated(itemId: item.id, name: name, amount: amount),
              );
              Navigator.pop(context);
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplitBloc, Bill>(
      builder: (context, bill) => AppPage(
        title: 'What did you order?',
        actions: [
          CurrencyButton(
            currency: bill.currency,
            onSelected: (currency) =>
                context.read<SplitBloc>().add(CurrencyChanged(currency)),
          ),
        ],
        bottom: TotalBar(
          bill: bill,
          actionLabel: 'Add people',
          onAction: bill.items.isEmpty
              ? null
              : () => context.push(PeoplePage.path),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.only(top: 8, bottom: 24),
            sliver: SliverToBoxAdapter(
              child: ItemForm(
                currency: bill.currency,
                onSubmit: (name, amount) => _add(context, name, amount),
              ),
            ),
          ),
          if (bill.items.isEmpty)
            const SliverToBoxAdapter(
              child: Text(
                'Items you add show up here. No time to list them all? '
                'Add one item with the full amount.',
              ),
            ),
          SliverList.separated(
            itemCount: bill.items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = bill.items[index];
              return ItemTile(
                key: ValueKey(item.id),
                item: item,
                currency: bill.currency,
                onEdit: () => _edit(context, bill, item),
                onRemove: () => _remove(context, bill, item),
              );
            },
          ),
        ],
      ),
    );
  }
}
