import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:split_receipt/blocs/common.dart';
import 'package:split_receipt/blocs/custom_split/bloc.dart' as custom_split;
import 'package:split_receipt/blocs/custom_split/state.dart';
import 'package:split_receipt/blocs/equal_split/bloc.dart' as equal_split;
import 'package:split_receipt/blocs/equal_split/state.dart';
import 'package:split_receipt/blocs/setting/bloc.dart';
import 'package:split_receipt/blocs/setting/state.dart';
import 'package:split_receipt/components/bottom_button.dart';
import 'package:split_receipt/components/page_container.dart';
import 'package:split_receipt/pages/num_people/num_people_page.dart';
import 'package:split_receipt/pages/transactions/components/transaction_item.dart';
import 'package:split_receipt/pages/transactions/components/transaction_textfield.dart';

class TransactionsPage extends StatefulWidget {
  static String path = '/transactions';
  static GoRoute get route {
    return GoRoute(
      path: TransactionsPage.path,
      builder: (context, state) => const TransactionsPage(),
    );
  }

  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  TextEditingController transactionNameController = TextEditingController();
  TextEditingController transactionAmountController = TextEditingController();
  String transactionName = '';
  double transactionAmount = 0;
  SplitType? splitType;

  _onChangeTransactionName(String value) {
    setState(() {
      transactionName = value;
    });
  }

  _onChangeTransactionAmount(String value) {
    setState(() {
      transactionAmount = double.parse(value);
    });
  }

  _onPressClear() {
    setState(() {
      transactionAmountController.clear();
      transactionNameController.clear();
    });
  }

  _onPressAddTransaction() {
    // TODO: add validator here
    if (splitType == null) return;

    if (splitType == SplitType.equal) {
      context.read<equal_split.EqualSplitBloc>().add(equal_split.AddTransaction(
            transaction: Transaction(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              name: transactionName,
              amount: transactionAmount,
            ),
          ));
    } else if (splitType == SplitType.custom) {
      context
          .read<custom_split.CustomSplitBloc>()
          .add(custom_split.AddTransaction(
            transaction: Transaction(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              name: transactionName,
              amount: transactionAmount,
            ),
          ));
    }

    setState(() {
      transactionNameController.clear();
      transactionAmountController.clear();
    });

    FocusScope.of(context).unfocus();
  }

  _onRemoveTransaction(String transactionId) {
    context
        .read<equal_split.EqualSplitBloc>()
        .add(equal_split.RemoveTransaction(transactionId: transactionId));
  }

  _onPressContinue() {
    //TODO: validate transactions first
    context.push(NumPeoplePage.path);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    splitType = context.read<SettingBloc>().state.splitType;
  }

  @override
  Widget build(BuildContext context) {
    return PageContainer(
        child: Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Text("Transactions"),
                TransactionTextfield(
                  title: "Transaction Name",
                  prefix: Text("Name"),
                  controller: transactionNameController,
                  keyboardType: TextInputType.text,
                  onChanged: _onChangeTransactionName,
                ),
                const SizedBox(height: 8),
                TransactionTextfield(
                  title: "Amount",
                  prefix: Text("\$"),
                  controller: transactionAmountController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  onChanged: _onChangeTransactionAmount,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                    onPressed: _onPressAddTransaction,
                    child: Text("Add Transaction")),
                const SizedBox(height: 8),
                OutlinedButton(
                    onPressed: _onPressClear,
                    child: Text(
                      "Clear",
                      style: TextStyle(color: Colors.black),
                    )),
                const SizedBox(height: 16),
                if (splitType == SplitType.equal)
                  Expanded(
                    child: BlocBuilder<equal_split.EqualSplitBloc,
                        EqualSplitState>(
                      builder: (context, state) {
                        return Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              color: Colors.blueGrey.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4)),
                          child: SingleChildScrollView(
                            child: Column(
                              children: state.transactions.map((transaction) {
                                return TransactionItem(
                                  transaction: transaction,
                                  onRemoveTransaction: _onRemoveTransaction,
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                if (splitType == SplitType.custom)
                  Expanded(
                    child: BlocBuilder<custom_split.CustomSplitBloc,
                        CustomSplitState>(
                      builder: (context, state) {
                        return Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              color: Colors.blueGrey.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4)),
                          child: SingleChildScrollView(
                            child: Column(
                              children: state.transactions.map((transaction) {
                                return TransactionItem(
                                  transaction: transaction,
                                  onRemoveTransaction: _onRemoveTransaction,
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      },
                    ),
                  )
              ],
            ),
          ),
        ),
        BottomButton(
          title: "Continue",
          onPressed: _onPressContinue,
        )
      ],
    ));
  }
}
