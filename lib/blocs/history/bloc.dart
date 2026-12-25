import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:split_receipt/blocs/history/state.dart';
import 'package:split_receipt/models/bill.dart';

part 'event.dart';

/// Keeps every printed bill on the device.
class HistoryBloc extends HydratedBloc<HistoryEvent, HistoryState> {
  HistoryBloc() : super(const HistoryState()) {
    on<BillSaved>(_onBillSaved);
    on<BillDeleted>(_onBillDeleted);
    on<PaymentToggled>(_onPaymentToggled);
  }

  void _onBillSaved(BillSaved event, Emitter<HistoryState> emit) {
    // A bill that is changed and printed again keeps its payments, except
    // those of people who are no longer on it.
    final earlier = state.billById(event.bill.id);
    final people = {for (final person in event.bill.people) person.id};
    final paidBy = {...?earlier?.paidBy, ...event.bill.paidBy};
    final bill = event.bill.copyWith(
      paidBy: paidBy.where(people.contains).toList(),
    );

    final bills = [
      bill,
      for (final other in state.bills)
        if (other.id != bill.id) other,
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    emit(HistoryState(bills: bills));
  }

  void _onBillDeleted(BillDeleted event, Emitter<HistoryState> emit) {
    emit(
      HistoryState(
        bills: state.bills.where((bill) => bill.id != event.billId).toList(),
      ),
    );
  }

  void _onPaymentToggled(PaymentToggled event, Emitter<HistoryState> emit) {
    emit(
      HistoryState(
        bills: [
          for (final bill in state.bills)
            if (bill.id == event.billId)
              bill.copyWith(
                paidBy: bill.paidBy.contains(event.personId)
                    ? bill.paidBy.where((id) => id != event.personId).toList()
                    : [...bill.paidBy, event.personId],
              )
            else
              bill,
        ],
      ),
    );
  }

  @override
  HistoryState fromJson(Map<String, dynamic> json) =>
      HistoryState.fromJson(json);

  @override
  Map<String, dynamic> toJson(HistoryState state) => state.toJson();
}
