import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'bill_item.g.dart';

/// One line on the bill. [amount] is in minor units (cents), never a double,
/// so that shares always add up to the total.
@JsonSerializable()
class BillItem extends Equatable {
  const BillItem({
    required this.id,
    required this.name,
    required this.amount,
    this.sharedBy = const [],
  });

  factory BillItem.fromJson(Map<String, dynamic> json) =>
      _$BillItemFromJson(json);

  final String id;
  final String name;
  final int amount;

  /// Ids of the people who share this item. Only used when splitting by item.
  final List<String> sharedBy;

  Map<String, dynamic> toJson() => _$BillItemToJson(this);

  BillItem copyWith({String? name, int? amount, List<String>? sharedBy}) {
    return BillItem(
      id: id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      sharedBy: sharedBy ?? this.sharedBy,
    );
  }

  @override
  List<Object?> get props => [id, name, amount, sharedBy];
}
