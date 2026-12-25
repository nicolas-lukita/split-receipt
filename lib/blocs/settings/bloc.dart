import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/settings/state.dart';
import 'package:split_receipt/theme/app_theme.dart';
import 'package:split_receipt/theme/ui_style.dart';

part 'event.dart';

/// Remembers how the user wants the app to look.
class SettingsBloc extends HydratedBloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(const SettingsState()) {
    on<ThemeSelected>(
      (event, emit) => emit(
        state.copyWith(theme: event.theme, style: event.theme.suggestedStyle),
      ),
    );
    on<StyleSelected>(
      (event, emit) => emit(state.copyWith(style: event.style)),
    );
    on<ThemeModeSelected>(
      (event, emit) => emit(state.copyWith(themeMode: event.themeMode)),
    );
  }

  @override
  SettingsState fromJson(Map<String, dynamic> json) =>
      SettingsState.fromJson(json);

  @override
  Map<String, dynamic> toJson(SettingsState state) => state.toJson();
}
