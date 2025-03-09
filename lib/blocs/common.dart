import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'common.g.dart';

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
