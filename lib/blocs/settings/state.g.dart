// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingsState _$SettingsStateFromJson(Map<String, dynamic> json) =>
    SettingsState(
      theme:
          $enumDecodeNullable(
            _$AppThemeEnumMap,
            json['theme'],
            unknownValue: AppTheme.thermal,
          ) ??
          AppTheme.thermal,
      style:
          $enumDecodeNullable(
            _$UiStyleEnumMap,
            json['style'],
            unknownValue: UiStyle.ticket,
          ) ??
          UiStyle.ticket,
      themeMode:
          $enumDecodeNullable(_$ThemeModeEnumMap, json['themeMode']) ??
          ThemeMode.system,
    );

Map<String, dynamic> _$SettingsStateToJson(SettingsState instance) =>
    <String, dynamic>{
      'theme': _$AppThemeEnumMap[instance.theme]!,
      'style': _$UiStyleEnumMap[instance.style]!,
      'themeMode': _$ThemeModeEnumMap[instance.themeMode]!,
    };

const _$AppThemeEnumMap = {
  AppTheme.thermal: 'thermal',
  AppTheme.nightMarket: 'nightMarket',
  AppTheme.trattoria: 'trattoria',
  AppTheme.lagoon: 'lagoon',
  AppTheme.riso: 'riso',
};

const _$UiStyleEnumMap = {
  UiStyle.ticket: 'ticket',
  UiStyle.soft: 'soft',
  UiStyle.block: 'block',
  UiStyle.ledger: 'ledger',
};

const _$ThemeModeEnumMap = {
  ThemeMode.system: 'system',
  ThemeMode.light: 'light',
  ThemeMode.dark: 'dark',
};
