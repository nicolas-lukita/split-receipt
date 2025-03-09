import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:split_receipt/blocs/equal_split/bloc.dart';
import 'package:split_receipt/blocs/equal_split/state.dart';
import 'package:split_receipt/components/bottom_button.dart';
import 'package:split_receipt/components/page_container.dart';
import 'package:split_receipt/extensions/num.dart';
import 'package:split_receipt/pages/home/home_page.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});
  static String path = '/result';
  static GoRoute get route {
    return GoRoute(
      path: ResultPage.path,
      builder: (context, state) => const ResultPage(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageContainer(child: BlocBuilder<EqualSplitBloc, EqualSplitState>(
      builder: (context, state) {
        final double totalAmount = state.totalTransactionAmount;
        final int numberOfPeople = state.numberOfPeople;
        return Column(
          children: [
            Expanded(
              child: Center(
                child: Text(
                    (totalAmount / numberOfPeople).toCommasAndDecimalNumber()),
              ),
            ),
            BottomButton(
              title: "Done",
              onPressed: () {
                context.go(HomePage.path);
              },
            )
          ],
        );
      },
    ));
  }
}
