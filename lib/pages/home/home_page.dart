import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:split_receipt/blocs/custom_split/bloc.dart';
import 'package:split_receipt/blocs/equal_split/bloc.dart';
import 'package:split_receipt/blocs/setting/bloc.dart';
import 'package:split_receipt/blocs/setting/state.dart';
import 'package:split_receipt/components/page_container.dart';
import 'package:split_receipt/pages/transactions/transactions_page.dart';

class HomePage extends StatelessWidget {
  static String path = '/home';
  static GoRoute get route {
    return GoRoute(
      path: HomePage.path,
      builder: (context, state) => const HomePage(),
    );
  }

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    onPressEqualSplit() {
      context.read<EqualSplitBloc>().add(ClearEqualSplitState());
      context
          .read<SettingBloc>()
          .add(UpdateSplitType(splitType: SplitType.equal));
      context.push(TransactionsPage.path);
    }

    onPressCustomSplit() {
      context.read<CustomSplitBloc>().add(ClearCustomSplitState());
      context
          .read<SettingBloc>()
          .add(UpdateSplitType(splitType: SplitType.custom));
      context.push(TransactionsPage.path);
    }

    return PageContainer(
        child: Center(
            child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
              onPressed: onPressEqualSplit, child: Text("Equal Split")),
          const SizedBox(height: 16),
          ElevatedButton(
              onPressed: onPressCustomSplit, child: Text("Custom Split"))
        ],
      ),
    )));
  }
}
