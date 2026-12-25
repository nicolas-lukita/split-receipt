import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:split_receipt/models/bill.dart';

part 'state.g.dart';

@JsonSerializable(explicitToJson: true)
class HistoryState extends Equatable {
  const HistoryState({this.bills = const []});

  factory HistoryState.fromJson(Map<String, dynamic> json) =>
      _$HistoryStateFromJson(json);

  /// Printed bills, newest first.
  final List<Bill> bills;

  Bill? billById(String id) {
    for (final bill in bills) {
      if (bill.id == id) return bill;
    }
    return null;
  }

  Map<String, dynamic> toJson() => _$HistoryStateToJson(this);

  @override
  List<Object?> get props => [bills];
}
