import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:split_receipt/blocs/common.dart';

import 'state.dart';

part 'event.dart';

class CustomSplitBloc extends HydratedBloc<CustomSplitEvent, CustomSplitState> {
  CustomSplitBloc()
      : super(const CustomSplitState(
            transactions: [], listOfPeople: [], numberOfPeople: 0)) {
    on<AddTransaction>(_onAddTransaction);
    on<RemoveTransaction>(_onRemoveTransaction);
    on<UpdateListOfPeople>(_onUpdateListOfPeople);
    on<ClearCustomSplitState>(_onClearCustomSplitState);
    on<UpdateNumberOfPeople>(_onUpdateNumberOfPeople);
  }

  void _onUpdateNumberOfPeople(
      UpdateNumberOfPeople event, Emitter<CustomSplitState> emit) {
    emit(state.copyWith(numberOfPeople: event.numberOfPeople));
  }

  void _onAddTransaction(AddTransaction event, Emitter<CustomSplitState> emit) {
    final transactions = List<Transaction>.from(state.transactions)
      ..add(event.transaction);
    emit(state.copyWith(transactions: transactions));
  }

  void _onRemoveTransaction(
      RemoveTransaction event, Emitter<CustomSplitState> emit) {
    final transactions = List<Transaction>.from(state.transactions)
      ..removeWhere((element) => element.id == event.transactionId);
    emit(state.copyWith(transactions: transactions));
  }

  void _onUpdateListOfPeople(
      UpdateListOfPeople event, Emitter<CustomSplitState> emit) {
    emit(state.copyWith(listOfPeople: event.listOfPeople));
  }

  void _onClearCustomSplitState(
      ClearCustomSplitState event, Emitter<CustomSplitState> emit) {
    emit(const CustomSplitState(
        transactions: [], listOfPeople: [], numberOfPeople: 0));
  }

  @override
  Map<String, dynamic> toJson(CustomSplitState state) => state.toJson();

  @override
  CustomSplitState fromJson(Map<String, dynamic> json) =>
      CustomSplitState.fromJson(json);

  @override
  String toString() => toJson(state).toString();

  List<Object?> get props => [state];
}
