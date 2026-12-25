part of 'bloc.dart';

sealed class HistoryEvent extends Equatable {
  const HistoryEvent();
}

/// Adds the bill, or replaces the earlier version of it.
final class BillSaved extends HistoryEvent {
  const BillSaved(this.bill);

  final Bill bill;

  @override
  List<Object?> get props => [bill];
}

final class BillDeleted extends HistoryEvent {
  const BillDeleted(this.billId);

  final String billId;

  @override
  List<Object?> get props => [billId];
}

/// Marks that a person has paid their share, or takes the mark away.
final class PaymentToggled extends HistoryEvent {
  const PaymentToggled({required this.billId, required this.personId});

  final String billId;
  final String personId;

  @override
  List<Object?> get props => [billId, personId];
}
