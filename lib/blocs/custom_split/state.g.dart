// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomSplitState _$CustomSplitStateFromJson(Map<String, dynamic> json) =>
    CustomSplitState(
      transactions: (json['transactions'] as List<dynamic>)
          .map((e) => Transaction.fromJson(e as Map<String, dynamic>))
          .toList(),
      listOfPeople: (json['listOfPeople'] as List<dynamic>)
          .map((e) => Person.fromJson(e as Map<String, dynamic>))
          .toList(),
      blocState: json['blocState'] == null
          ? null
          : BlocState.fromJson(json['blocState'] as Map<String, dynamic>),
      numberOfPeople: (json['numberOfPeople'] as num).toInt(),
    );

Map<String, dynamic> _$CustomSplitStateToJson(CustomSplitState instance) =>
    <String, dynamic>{
      'blocState': instance.blocState,
      'transactions': instance.transactions,
      'numberOfPeople': instance.numberOfPeople,
      'listOfPeople': instance.listOfPeople,
    };

Person _$PersonFromJson(Map<String, dynamic> json) => Person(
      id: json['id'] as String,
      name: json['name'] as String,
      transactions: (json['transactions'] as List<dynamic>)
          .map((e) => Transaction.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PersonToJson(Person instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'transactions': instance.transactions,
    };
