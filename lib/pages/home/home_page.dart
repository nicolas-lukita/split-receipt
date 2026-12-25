import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/split/bloc.dart';
import 'package:split_receipt/components/app_page.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/pages/appearance/appearance_page.dart';
import 'package:split_receipt/pages/home/components/split_mode_card.dart';
import 'package:split_receipt/pages/items/items_page.dart';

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

  @override
  Widget build(BuildContext context) {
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
            Text(
              'Split the bill',
              style: Theme.of(context).textTheme.displaySmall,
            ),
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
          ],
        ),
      ],
    );
  }
}
