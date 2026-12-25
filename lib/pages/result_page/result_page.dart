import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:split_receipt/blocs/common.dart';
import 'package:split_receipt/blocs/custom_split/bloc.dart';
import 'package:split_receipt/blocs/custom_split/state.dart';
import 'package:split_receipt/blocs/equal_split/bloc.dart';
import 'package:split_receipt/blocs/equal_split/state.dart';
import 'package:split_receipt/blocs/setting/bloc.dart';
import 'package:split_receipt/blocs/setting/state.dart';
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
    return PageContainer(
      hideAppbar: true,
      child: BlocBuilder<SettingBloc, SettingState>(
        builder: (context, settingState) {
          if (settingState.splitType == SplitType.equal) {
            return _buildEqualSplitResult(context);
          } else {
            return _buildCustomSplitResult(context);
          }
        },
      ),
    );
  }

  Widget _buildEqualSplitResult(BuildContext context) {
    return BlocBuilder<EqualSplitBloc, EqualSplitState>(
      builder: (context, state) {
        final double totalAmount = state.totalTransactionAmount;
        final int numberOfPeople = state.numberOfPeople;
        final double amountPerPerson = totalAmount / numberOfPeople;

        return Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Equal Split Result",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blue.withOpacity(0.3)),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Each person pays:",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "\$${amountPerPerson.toCommasAndDecimalNumber()}",
                            style: const TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Total Amount: \$${totalAmount.toCommasAndDecimalNumber()}",
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Number of People: $numberOfPeople",
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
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
    );
  }

  Widget _buildCustomSplitResult(BuildContext context) {
    return BlocBuilder<CustomSplitBloc, CustomSplitState>(
      builder: (context, state) {
        final List<Transaction> allTransactions = state.transactions;
        final List<Person> people = state.listOfPeople;

        // Calculate contribution for each person
        Map<String, double> personContributions = {};
        Map<String, List<String>> personTransactionDetails = {};

        // Initialize person contributions
        for (var person in people) {
          personContributions[person.id] = 0.0;
          personTransactionDetails[person.id] = [];
        }

        // Calculate how much each person contributes to each transaction
        for (var transaction in allTransactions) {
          // Find how many people selected this transaction
          final contributors = people
              .where((person) =>
                  person.transactions.any((t) => t.id == transaction.id))
              .toList();

          if (contributors.isNotEmpty) {
            // Split transaction amount equally among contributors
            final amountPerContributor =
                transaction.amount / contributors.length;

            for (var contributor in contributors) {
              personContributions[contributor.id] =
                  (personContributions[contributor.id] ?? 0.0) +
                      amountPerContributor;
              personTransactionDetails[contributor.id]!.add(
                  "${transaction.name}: \$${amountPerContributor.toCommasAndDecimalNumber()} (${contributors.length} contributors)");
            }
          }
        }

        // Find unassigned transactions
        final assignedTransactionIds = people
            .expand((person) => person.transactions)
            .map((t) => t.id)
            .toSet();
        final unassignedTransactions = allTransactions
            .where((transaction) =>
                !assignedTransactionIds.contains(transaction.id))
            .toList();

        return Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      "Custom Split Result",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Total Amount: \$${state.totalTransactionAmount.toCommasAndDecimalNumber()}",
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Number of People: ${people.length}",
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView(
                        children: [
                          // People contributions
                          ...people.map((person) {
                            final contribution =
                                personContributions[person.id] ?? 0.0;
                            final details =
                                personTransactionDetails[person.id] ?? [];

                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey[300]!),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 3,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        person.name,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        "Total: \$${contribution.toCommasAndDecimalNumber()}",
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue,
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (details.isNotEmpty) ...[
                                    const SizedBox(height: 8),
                                    const Text(
                                      "Contributions:",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    ...details.map((detail) => Padding(
                                          padding: const EdgeInsets.only(
                                              left: 8, top: 2),
                                          child: Text(
                                            "• $detail",
                                            style:
                                                const TextStyle(fontSize: 14),
                                          ),
                                        )),
                                  ],
                                ],
                              ),
                            );
                          }),

                          // Unassigned transactions
                          if (unassignedTransactions.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.orange.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: Colors.orange.withOpacity(0.3)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Unassigned Transactions:",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.orange,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ...unassignedTransactions
                                      .map((transaction) => Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8, top: 2),
                                            child: Text(
                                              "• ${transaction.name}: \$${transaction.amount.toCommasAndDecimalNumber()}",
                                              style:
                                                  const TextStyle(fontSize: 14),
                                            ),
                                          )),
                                ],
                              ),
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
              title: "Done",
              onPressed: () {
                context.go(HomePage.path);
              },
            )
          ],
        );
      },
    );
  }
}
