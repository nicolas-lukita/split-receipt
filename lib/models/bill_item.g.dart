// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillItem _$BillItemFromJson(Map<String, dynamic> json) => BillItem(
  id: json['id'] as String,
  name: json['name'] as String,
  amount: (json['amount'] as num).toInt(),
  sharedBy:
      (json['sharedBy'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$BillItemToJson(BillItem instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'amount': instance.amount,
  'sharedBy': instance.sharedBy,
};
