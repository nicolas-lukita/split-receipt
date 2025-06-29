import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:split_receipt/blocs/bloc_models/bloc_state.dart';
import 'package:split_receipt/blocs/common.dart';

part 'state.g.dart';

@JsonSerializable()
class CustomSplitState extends Equatable {
  final BlocState? blocState;
  final List<Transaction> transactions;
  final int numberOfPeople;
  final List<Person> listOfPeople;

  const CustomSplitState(
      {required this.transactions,
      required this.listOfPeople,
      this.blocState,
      required this.numberOfPeople});

  factory CustomSplitState.fromJson(Map<String, dynamic> json) =>
      _$CustomSplitStateFromJson(json);

  Map<String, dynamic> toJson() => _$CustomSplitStateToJson(this);

  copyWith(
      {BlocState? blocState,
      List<Transaction>? transactions,
      List<Person>? listOfPeople,
      int? numberOfPeople}) {
    return CustomSplitState(
      blocState: blocState ?? this.blocState,
      numberOfPeople: numberOfPeople ?? this.numberOfPeople,
      transactions: transactions ?? this.transactions,
      listOfPeople: listOfPeople ?? this.listOfPeople,
    );
  }

  @override
  List<Object?> get props => [transactions, listOfPeople, numberOfPeople];

  bool get isLoading => blocState?.status == BlocStatus.isLoading;

  double get totalTransactionAmount => transactions.isNotEmpty
      ? transactions.fold(0, (prev, tx) => prev + tx.amount)
      : 0;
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
