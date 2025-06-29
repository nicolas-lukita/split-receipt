part of 'bloc.dart';

abstract class CustomSplitEvent extends Equatable {}

class AddTransaction extends CustomSplitEvent {
  final Transaction transaction;

  AddTransaction({required this.transaction});

  @override
  List<Object?> get props => [transaction];
}

class RemoveTransaction extends CustomSplitEvent {
  final String transactionId;

  RemoveTransaction({required this.transactionId});

  @override
  List<Object?> get props => [transactionId];
}

class UpdateListOfPeople extends CustomSplitEvent {
  final List<Person> listOfPeople;

  UpdateListOfPeople({required this.listOfPeople});

  @override
  List<Object?> get props => [listOfPeople];
}

class UpdateNumberOfPeople extends CustomSplitEvent {
  final int numberOfPeople;

  UpdateNumberOfPeople({required this.numberOfPeople});

  @override
  List<Object?> get props => [numberOfPeople];
}

class ClearCustomSplitState extends CustomSplitEvent {
  @override
  List<Object?> get props => [];
}
