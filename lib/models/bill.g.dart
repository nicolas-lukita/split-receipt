// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Bill _$BillFromJson(Map<String, dynamic> json) => Bill(
  id: json['id'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  title: json['title'] as String? ?? '',
  mode:
      $enumDecodeNullable(_$SplitModeEnumMap, json['mode']) ?? SplitMode.equal,
  currency:
      $enumDecodeNullable(_$CurrencyEnumMap, json['currency']) ?? Currency.usd,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => BillItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  people:
      (json['people'] as List<dynamic>?)
          ?.map((e) => Person.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  extras: json['extras'] == null
      ? const BillExtras()
      : BillExtras.fromJson(json['extras'] as Map<String, dynamic>),
  paidBy:
      (json['paidBy'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$BillToJson(Bill instance) => <String, dynamic>{
  'id': instance.id,
  'createdAt': instance.createdAt.toIso8601String(),
  'title': instance.title,
  'mode': _$SplitModeEnumMap[instance.mode]!,
  'currency': _$CurrencyEnumMap[instance.currency]!,
  'items': instance.items.map((e) => e.toJson()).toList(),
  'people': instance.people.map((e) => e.toJson()).toList(),
  'extras': instance.extras.toJson(),
  'paidBy': instance.paidBy,
};

const _$SplitModeEnumMap = {
  SplitMode.equal: 'equal',
  SplitMode.byItem: 'byItem',
};

const _$CurrencyEnumMap = {
  Currency.usd: 'usd',
  Currency.eur: 'eur',
  Currency.gbp: 'gbp',
  Currency.sgd: 'sgd',
  Currency.hkd: 'hkd',
  Currency.twd: 'twd',
  Currency.idr: 'idr',
  Currency.jpy: 'jpy',
  Currency.myr: 'myr',
  Currency.aud: 'aud',
};
