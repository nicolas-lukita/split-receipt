import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/split/bloc.dart';
import 'package:split_receipt/components/app_page.dart';
import 'package:split_receipt/components/total_bar.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/pages/assign/assign_page.dart';
import 'package:split_receipt/pages/details/details_page.dart';
import 'package:split_receipt/pages/people/components/person_tile.dart';

class PeoplePage extends StatelessWidget {
  const PeoplePage({super.key});

  static const path = '/people';
  static final route = GoRoute(
    path: path,
    builder: (context, state) => const PeoplePage(),
  );

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SplitBloc>();

    return BlocBuilder<SplitBloc, Bill>(
      builder: (context, bill) {
        final isByItem = bill.mode == SplitMode.byItem;

        return AppPage(
          title: 'Who is paying?',
          bottom: TotalBar(
            bill: bill,
            actionLabel: isByItem ? 'Assign items' : 'Add details',
            onAction: () =>
                context.push(isByItem ? AssignPage.path : DetailsPage.path),
          ),
          slivers: [
            const SliverPadding(
              padding: EdgeInsets.only(top: 8, bottom: 16),
              sliver: SliverToBoxAdapter(
                child: Text('Names are optional. They appear on the receipt.'),
              ),
            ),
            SliverList.separated(
              itemCount: bill.people.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final person = bill.people[index];
                return PersonTile(
                  key: ValueKey(person.id),
                  person: person,
                  label: bill.nameOf(person),
                  placeholder: 'Person ${index + 1}',
                  onRenamed: (name) =>
                      bloc.add(PersonRenamed(personId: person.id, name: name)),
                  onRemove: bill.people.length > Bill.minPeople
                      ? () => bloc.add(PersonRemoved(person.id))
                      : null,
                );
              },
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 16),
              sliver: SliverToBoxAdapter(
                child: OutlinedButton.icon(
                  onPressed: bill.people.length < Bill.maxPeople
                      ? () => bloc.add(const PersonAdded())
                      : null,
                  icon: const Icon(Icons.add),
                  label: const Text('Add person'),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
