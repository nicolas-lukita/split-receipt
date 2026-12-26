import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:split_receipt/blocs/custom_split/bloc.dart'
    as custom_split_bloc;
import 'package:split_receipt/blocs/equal_split/bloc.dart' as equal_split_bloc;
import 'package:split_receipt/blocs/setting/bloc.dart';
import 'package:split_receipt/blocs/setting/state.dart';
import 'package:split_receipt/components/bottom_button.dart';
import 'package:split_receipt/components/page_container.dart';
import 'package:split_receipt/pages/assignment_page/assignment_page.dart';
import 'package:split_receipt/pages/result_page/result_page.dart';

class NumPeoplePage extends StatefulWidget {
  const NumPeoplePage({super.key});

  static String path = '/num-people';
  static GoRoute get route {
    return GoRoute(
      path: NumPeoplePage.path,
      builder: (context, state) => const NumPeoplePage(),
    );
  }

  @override
  State<NumPeoplePage> createState() => _NumPeoplePageState();
}

class _NumPeoplePageState extends State<NumPeoplePage> {
  int noOfPeople = 2;
  _onDecrement() {
    if (noOfPeople > 2) {
      setState(() {
        noOfPeople -= 1;
      });
    }
  }

  _onIncrement() {
    if (noOfPeople <= 50) {
      setState(() {
        noOfPeople += 1;
      });
    }
  }

  _onPressContinue() {
    context
        .read<equal_split_bloc.EqualSplitBloc>()
        .add(equal_split_bloc.UpdateNumberOfPeople(numberOfPeople: noOfPeople));
    context.read<custom_split_bloc.CustomSplitBloc>().add(
        custom_split_bloc.UpdateNumberOfPeople(numberOfPeople: noOfPeople));

    final isEqualSplit =
        context.read<SettingBloc>().state.splitType == SplitType.equal;
    if (isEqualSplit) {
      context.push(ResultPage.path);
    } else {
      context.push(AssignmentPage.path,
          extra: AssignmentPageProps(personNo: 0));
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      child: Column(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  noOfPeople.toString(),
                  style: TextStyle(fontSize: 92),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          border: Border.all(width: 2),
                          borderRadius: BorderRadius.circular(24)),
                      child: InkWell(
                          onTap: _onDecrement,
                          borderRadius: BorderRadius.circular(24),
                          child: Icon(
                            Icons.remove,
                            size: 100,
                          )),
                    ),
                    const SizedBox(
                      width: 30,
                    ),
                    Container(
                      decoration: BoxDecoration(
                          border: Border.all(width: 2),
                          borderRadius: BorderRadius.circular(24)),
                      child: InkWell(
                          onTap: _onIncrement,
                          borderRadius: BorderRadius.circular(24),
                          child: Icon(
                            Icons.add,
                            size: 100,
                          )),
                    )
                  ],
                )
              ],
            ),
          ),
          BottomButton(
            title: "Continue",
            onPressed: _onPressContinue,
          )
        ],
      ),
    );
  }
}
