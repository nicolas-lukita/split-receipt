// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_extras.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillExtras _$BillExtrasFromJson(Map<String, dynamic> json) => BillExtras(
  discount: (json['discount'] as num?)?.toInt() ?? 0,
  serviceRate: (json['serviceRate'] as num?)?.toInt() ?? 0,
  taxRate: (json['taxRate'] as num?)?.toInt() ?? 0,
  tipRate: (json['tipRate'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$BillExtrasToJson(BillExtras instance) =>
    <String, dynamic>{
      'discount': instance.discount,
      'serviceRate': instance.serviceRate,
      'taxRate': instance.taxRate,
      'tipRate': instance.tipRate,
    };
