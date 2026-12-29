import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme/app_theme.dart';
import 'package:split_receipt/theme/ui_style.dart';

part 'state.g.dart';

@JsonSerializable()
class SettingsState extends Equatable {
  const SettingsState({
    this.theme = AppTheme.thermal,
    this.style = UiStyle.tearOff,
    this.themeMode = ThemeMode.system,
  });

  factory SettingsState.fromJson(Map<String, dynamic> json) =>
      _$SettingsStateFromJson(json);

  // Fall back to the default when a later version drops a value.
  @JsonKey(unknownEnumValue: AppTheme.thermal)
  final AppTheme theme;
  @JsonKey(unknownEnumValue: UiStyle.tearOff)
  final UiStyle style;
  final ThemeMode themeMode;

  Map<String, dynamic> toJson() => _$SettingsStateToJson(this);

  SettingsState copyWith({
    AppTheme? theme,
    UiStyle? style,
    ThemeMode? themeMode,
  }) {
    return SettingsState(
      theme: theme ?? this.theme,
      style: style ?? this.style,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  List<Object?> get props => [theme, style, themeMode];
}
