// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoryState _$HistoryStateFromJson(Map<String, dynamic> json) => HistoryState(
  bills:
      (json['bills'] as List<dynamic>?)
          ?.map((e) => Bill.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$HistoryStateToJson(HistoryState instance) =>
    <String, dynamic>{'bills': instance.bills.map((e) => e.toJson()).toList()};
