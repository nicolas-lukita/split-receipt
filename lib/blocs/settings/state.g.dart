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
            unknownValue: UiStyle.tearOff,
          ) ??
          UiStyle.tearOff,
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
  AppTheme.carbonCopy: 'carbonCopy',
  AppTheme.guestCheck: 'guestCheck',
  AppTheme.register: 'register',
  AppTheme.takeAway: 'takeAway',
  AppTheme.dotMatrix: 'dotMatrix',
  AppTheme.fineDining: 'fineDining',
};

const _$UiStyleEnumMap = {
  UiStyle.tearOff: 'tearOff',
  UiStyle.ticket: 'ticket',
  UiStyle.ledger: 'ledger',
  UiStyle.keys: 'keys',
  UiStyle.stamp: 'stamp',
  UiStyle.form: 'form',
  UiStyle.menuCard: 'menuCard',
};

const _$ThemeModeEnumMap = {
  ThemeMode.system: 'system',
  ThemeMode.light: 'light',
  ThemeMode.dark: 'dark',
};
