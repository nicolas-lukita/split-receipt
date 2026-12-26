import 'package:flutter/widgets.dart';
import 'package:split_receipt/theme/app_palette.dart';
import 'package:split_receipt/theme/ui_style.dart';

/// Color and type identity of the app. Combine it with any [UiStyle].
enum AppTheme {
  thermal(
    label: 'Thermal',
    description: 'Black print on white, one red line',
    displayFont: 'IBMPlexMono',
    displayWeight: FontWeight.w600,
    suggestedStyle: UiStyle.ticket,
    light: AppPalette(
      background: Color(0xFFE9E9E7),
      surface: Color(0xFFFCFCFB),
      ink: Color(0xFF1B1B1D),
      inkMuted: Color(0xFF5C5C61),
      outline: Color(0xFFC9C9C6),
      accent: Color(0xFF1B1B1D),
      onAccent: Color(0xFFFCFCFB),
      support: Color(0xFFC81E33),
    ),
    dark: AppPalette(
      background: Color(0xFF131314),
      surface: Color(0xFF212123),
      ink: Color(0xFFF1F1EE),
      inkMuted: Color(0xFFABABAE),
      outline: Color(0xFF414145),
      accent: Color(0xFFF1F1EE),
      onAccent: Color(0xFF1B1B1D),
      support: Color(0xFFFF7381),
    ),
  ),
  nightMarket(
    label: 'Night market',
    description: 'Lantern amber over deep indigo',
    displayFont: 'BarlowCondensed',
    displayScale: 1.2,
    displayWeight: FontWeight.w600,
    suggestedStyle: UiStyle.soft,
    light: AppPalette(
      background: Color(0xFFE8E5F6),
      surface: Color(0xFFFFFFFF),
      ink: Color(0xFF1D1940),
      inkMuted: Color(0xFF5B5680),
      outline: Color(0xFFC9C4E2),
      accent: Color(0xFFFFB627),
      onAccent: Color(0xFF1D1940),
      support: Color(0xFFC02260),
    ),
    dark: AppPalette(
      background: Color(0xFF131029),
      surface: Color(0xFF231F45),
      ink: Color(0xFFF5F1FF),
      inkMuted: Color(0xFFB3ACD6),
      outline: Color(0xFF433D74),
      accent: Color(0xFFFFB627),
      onAccent: Color(0xFF1D1940),
      support: Color(0xFFFF86AC),
    ),
  ),
  trattoria(
    label: 'Trattoria',
    description: 'Tomato, basil and a printed menu',
    displayFont: 'DMSerifDisplay',
    displayWeight: FontWeight.w400,
    suggestedStyle: UiStyle.ledger,
    light: AppPalette(
      background: Color(0xFFEFF3EA),
      surface: Color(0xFFFFFFFF),
      ink: Color(0xFF1E2A1F),
      inkMuted: Color(0xFF55634F),
      outline: Color(0xFFC3CEB9),
      accent: Color(0xFFBF2F1C),
      onAccent: Color(0xFFFFFFFF),
      support: Color(0xFF2B6A37),
    ),
    dark: AppPalette(
      background: Color(0xFF101711),
      surface: Color(0xFF1D281E),
      ink: Color(0xFFF0F5EA),
      inkMuted: Color(0xFFA9B8A1),
      outline: Color(0xFF3C4B3B),
      accent: Color(0xFFFF7F69),
      onAccent: Color(0xFF2B0A05),
      support: Color(0xFF8FD09A),
    ),
  ),
  lagoon(
    label: 'Lagoon',
    description: 'Clear teal water with a touch of coral',
    displayFont: 'VarelaRound',
    displayWeight: FontWeight.w400,
    suggestedStyle: UiStyle.soft,
    light: AppPalette(
      background: Color(0xFFDDF0F1),
      surface: Color(0xFFFFFFFF),
      ink: Color(0xFF0D2D35),
      inkMuted: Color(0xFF47636A),
      outline: Color(0xFFB2D3D6),
      accent: Color(0xFF00717F),
      onAccent: Color(0xFFFFFFFF),
      support: Color(0xFFBE4024),
    ),
    dark: AppPalette(
      background: Color(0xFF071E25),
      surface: Color(0xFF103039),
      ink: Color(0xFFE8F7F8),
      inkMuted: Color(0xFF9CC0C5),
      outline: Color(0xFF27505A),
      accent: Color(0xFF55D3DB),
      onAccent: Color(0xFF05262C),
      support: Color(0xFFFF9C85),
    ),
  ),
  riso(
    label: 'Riso',
    description: 'Two loud inks, fresh off the press',
    displayFont: 'ArchivoBlack',
    displayWeight: FontWeight.w400,
    suggestedStyle: UiStyle.block,
    light: AppPalette(
      background: Color(0xFFFFD6EA),
      surface: Color(0xFFFDFDFD),
      ink: Color(0xFF17206B),
      inkMuted: Color(0xFF4C548F),
      outline: Color(0xFFB9BDE3),
      accent: Color(0xFF2B46E8),
      onAccent: Color(0xFFFFFFFF),
      support: Color(0xFFA3005B),
    ),
    dark: AppPalette(
      background: Color(0xFF0D1245),
      surface: Color(0xFF1A2163),
      ink: Color(0xFFF1F2FF),
      inkMuted: Color(0xFFB4BAEE),
      outline: Color(0xFF3A438F),
      accent: Color(0xFFFF7AC3),
      onAccent: Color(0xFF0D1245),
      support: Color(0xFFA5B4FF),
    ),
  );

  const AppTheme({
    required this.label,
    required this.description,
    required this.displayFont,
    required this.displayWeight,
    required this.suggestedStyle,
    required this.light,
    required this.dark,
    this.displayScale = 1,
  });

  final String label;
  final String description;

  /// Font for titles and large numbers.
  final String displayFont;
  final FontWeight displayWeight;

  /// Evens out fonts that look smaller than the others at the same size.
  final double displayScale;

  /// The style this theme was drawn for.
  final UiStyle suggestedStyle;

  final AppPalette light;
  final AppPalette dark;

  AppPalette palette(Brightness brightness) {
    return brightness == Brightness.dark ? dark : light;
  }
}
