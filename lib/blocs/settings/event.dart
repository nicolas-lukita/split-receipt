part of 'bloc.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();
}

/// Selects a theme together with the style it was drawn for.
final class ThemeSelected extends SettingsEvent {
  const ThemeSelected(this.theme);

  final AppTheme theme;

  @override
  List<Object?> get props => [theme];
}

final class StyleSelected extends SettingsEvent {
  const StyleSelected(this.style);

  final UiStyle style;

  @override
  List<Object?> get props => [style];
}

final class ThemeModeSelected extends SettingsEvent {
  const ThemeModeSelected(this.themeMode);

  final ThemeMode themeMode;

  @override
  List<Object?> get props => [themeMode];
}
