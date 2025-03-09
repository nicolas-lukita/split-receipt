import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:split_receipt/blocs/bloc_models/bloc_state.dart';

part 'state.g.dart';

@JsonSerializable()
class CustomSplitState extends Equatable {
  final BlocState? blocState;
  final List<Transaction> transactions;
  final List<Person> listOfPeople;

  const CustomSplitState(
      {required this.transactions, required this.listOfPeople, this.blocState});

  factory CustomSplitState.fromJson(Map<String, dynamic> json) =>
      _$CustomSplitStateFromJson(json);

  Map<String, dynamic> toJson() => _$CustomSplitStateToJson(this);

  copyWith({
    BlocState? blocState,
    List<Transaction>? transactions,
    List<Person>? listOfPeople,
  }) {
    return CustomSplitState(
      blocState: blocState ?? this.blocState,
      transactions: transactions ?? this.transactions,
      listOfPeople: listOfPeople ?? this.listOfPeople,
    );
  }

  @override
  List<Object?> get props => [transactions, listOfPeople];

  bool get isLoading => blocState?.status == BlocStatus.isLoading;

  double get totalTransactionAmount => transactions.isNotEmpty
      ? transactions.fold(0, (prev, tx) => prev + tx.amount)
      : 0;
}

@JsonSerializable()
class Transaction extends Equatable {
  final String id;
  final String name;
  final double amount;

  const Transaction({
    required this.id,
    required this.name,
    required this.amount,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) =>
      _$TransactionFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionToJson(this);

  @override
  List<Object?> get props => [id, name, amount];
}

@JsonSerializable()
class Person extends Equatable {
  final String id;
  final String name;
  final List<Transaction> transactions;

  const Person({
    required this.id,
    required this.name,
    required this.transactions,
  });

  factory Person.fromJson(Map<String, dynamic> json) => _$PersonFromJson(json);

  Map<String, dynamic> toJson() => _$PersonToJson(this);

  @override
  List<Object?> get props => [id, name, transactions];
}
