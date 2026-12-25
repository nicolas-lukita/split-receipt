import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:split_receipt/blocs/common.dart';
import 'package:split_receipt/blocs/custom_split/bloc.dart';
import 'package:split_receipt/blocs/custom_split/state.dart';
import 'package:split_receipt/components/bottom_button.dart';
import 'package:split_receipt/components/page_container.dart';
import 'package:split_receipt/pages/result_page/result_page.dart';

class AssignmentPageProps {
  final int personNo;

  AssignmentPageProps({required this.personNo});
}

class AssignmentPage extends StatefulWidget {
  const AssignmentPage({super.key, required this.props});
  final AssignmentPageProps props;

  static String basePath = '/assignment-page';
  static String path = '$basePath/:person';
  static GoRoute get route {
    return GoRoute(
      path: AssignmentPage.path,
      builder: (context, state) {
        AssignmentPageProps props = state.extra as AssignmentPageProps;
        return AssignmentPage(props: props);
      },
    );
  }

  @override
  State<AssignmentPage> createState() => _AssignmentPageState();
}

class _AssignmentPageState extends State<AssignmentPage> {
  final personNameController = TextEditingController();
  final List<Transaction> selectedTransactions = [];
  late int _numberOfPeople;

  _onPressContinue() {
    // Use placeholder name if no name is entered
    String personName = personNameController.text.trim();
    if (personName.isEmpty) {
      personName = "Person ${widget.props.personNo + 1}";
    }

    // Create person and add to the bloc
    final person = Person(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: personName,
      transactions: List.from(selectedTransactions),
    );

    // Get current list of people and add the new person
    final currentState = context.read<CustomSplitBloc>().state;
    final updatedPeople = List<Person>.from(currentState.listOfPeople)
      ..add(person);

    context
        .read<CustomSplitBloc>()
        .add(UpdateListOfPeople(listOfPeople: updatedPeople));

    if (widget.props.personNo + 1 < _numberOfPeople) {
      context.push(AssignmentPage.path,
          extra: AssignmentPageProps(personNo: widget.props.personNo + 1));
    } else {
      context.push(ResultPage.path);
    }
  }

  void _handleBackPress() {
    // Remove the last person that was added to prevent duplication
    final currentState = context.read<CustomSplitBloc>().state;
    final currentPeople = currentState.listOfPeople;

    if (currentPeople.isNotEmpty && widget.props.personNo > 0) {
      // Remove the last person added (which would be the current person being assigned)
      final updatedPeople = List<Person>.from(currentPeople);
      updatedPeople.removeLast();

      context
          .read<CustomSplitBloc>()
          .add(UpdateListOfPeople(listOfPeople: updatedPeople));
    }

    // Navigate back
    context.pop();
  }

  @override
  void initState() {
    super.initState();
    _numberOfPeople = context.read<CustomSplitBloc>().state.numberOfPeople;
  }

  @override
  Widget build(BuildContext context) {
    final transactions = context.read<CustomSplitBloc>().state.transactions;

    return WillPopScope(
      onWillPop: () async {
        _handleBackPress();
        return false; // Return false since we're handling navigation manually
      },
      child: PageContainer(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.person,
                          size: 62,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: personNameController,
                            decoration: InputDecoration(
                              hintText: "Person ${widget.props.personNo + 1}",
                              hintStyle: TextStyle(
                                color: Colors.black.withOpacity(0.5),
                              ),
                              border: InputBorder.none,
                            ),
                            style: const TextStyle(
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    Text(
                      "Select transactions to contribute to:",
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "(Each transaction will be split equally among contributors)",
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView.builder(
                        itemCount: transactions.length,
                        itemBuilder: (context, index) {
                          final transaction = transactions[index];
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (selectedTransactions
                                    .contains(transaction)) {
                                  selectedTransactions.remove(transaction);
                                } else {
                                  selectedTransactions.add(transaction);
                                }
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color:
                                      selectedTransactions.contains(transaction)
                                          ? Colors.black
                                          : Colors.grey,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ListTile(
                                leading: Radio<Transaction>(
                                  value: transaction,
                                  groupValue:
                                      selectedTransactions.contains(transaction)
                                          ? transaction
                                          : null,
                                  onChanged: (Transaction? value) {
                                    setState(() {
                                      if (selectedTransactions
                                          .contains(transaction)) {
                                        selectedTransactions
                                            .remove(transaction);
                                      } else {
                                        selectedTransactions.add(transaction);
                                      }
                                    });
                                  },
                                ),
                                title: Text(transaction.name),
                                subtitle: Text("\$${transaction.amount}"),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          color: Colors.blueGrey.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(4)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Selected Transactions:",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          ...selectedTransactions
                              .map((transaction) => Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    child: Text(
                                      "• ${transaction.name}: \$${transaction.amount}",
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ))
                              .toList(),
                          if (selectedTransactions.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              "Total transactions to contribute: ${selectedTransactions.length}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            BottomButton(
              title: widget.props.personNo + 1 < _numberOfPeople
                  ? "Continue"
                  : "Finish",
              onPressed: _onPressContinue,
            )
          ],
        ),
      ),
    );
  }
}
