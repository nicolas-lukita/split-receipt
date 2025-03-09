// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingState _$SettingStateFromJson(Map<String, dynamic> json) => SettingState(
      splitType: $enumDecodeNullable(_$SplitTypeEnumMap, json['splitType']),
    );

Map<String, dynamic> _$SettingStateToJson(SettingState instance) =>
    <String, dynamic>{
      'splitType': _$SplitTypeEnumMap[instance.splitType],
    };

const _$SplitTypeEnumMap = {
  SplitType.equal: 'equal',
  SplitType.custom: 'custom',
};
