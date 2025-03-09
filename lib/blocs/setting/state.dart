import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'state.g.dart';

enum SplitType { equal, custom }

@JsonSerializable()
class SettingState extends Equatable {
  final SplitType? splitType;

  const SettingState({
    this.splitType,
  });

  factory SettingState.fromJson(Map<String, dynamic> json) =>
      _$SettingStateFromJson(json);

  Map<String, dynamic> toJson() => _$SettingStateToJson(this);

  copyWith({
    SplitType? splitType,
  }) {
    return SettingState(
      splitType: splitType ?? this.splitType,
    );
  }

  @override
  List<Object?> get props => [splitType];
}
