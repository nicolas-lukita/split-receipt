part of 'bloc.dart';

abstract class SettingEvent extends Equatable {}

class UpdateSplitType extends SettingEvent {
  final SplitType splitType;

  UpdateSplitType({required this.splitType});

  @override
  List<Object?> get props => [splitType];
}
