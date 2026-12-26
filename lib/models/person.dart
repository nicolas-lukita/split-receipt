import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'person.g.dart';

/// Someone who takes part in a bill. An empty [name] means the user has not
/// named them yet; use `Bill.nameOf` to get a label to show.
@JsonSerializable()
class Person extends Equatable {
  const Person({required this.id, this.name = ''});

  factory Person.fromJson(Map<String, dynamic> json) => _$PersonFromJson(json);

  final String id;
  final String name;

  Map<String, dynamic> toJson() => _$PersonToJson(this);

  @override
  List<Object?> get props => [id, name];
}
