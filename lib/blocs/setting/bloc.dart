import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'state.dart';

part 'event.dart';

class SettingBloc extends HydratedBloc<SettingEvent, SettingState> {
  SettingBloc() : super(const SettingState()) {
    on<UpdateSplitType>(_onUpdateSplitType);
  }

  void _onUpdateSplitType(UpdateSplitType event, Emitter<SettingState> emit) {
    emit(state.copyWith(splitType: event.splitType));
  }

  @override
  Map<String, dynamic> toJson(SettingState state) => state.toJson();

  @override
  SettingState fromJson(Map<String, dynamic> json) =>
      SettingState.fromJson(json);

  @override
  String toString() => toJson(state).toString();

  List<Object?> get props => [state];
}
