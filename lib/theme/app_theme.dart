import 'package:flutter/widgets.dart';
import 'package:split_receipt/theme/app_palette.dart';
import 'package:split_receipt/theme/paper_pattern.dart';
import 'package:split_receipt/theme/receipt_stock.dart';
import 'package:split_receipt/theme/ui_style.dart';

/// Color, type and paper of the app, each taken from a real kind of receipt.
/// Combine it with any [UiStyle].
enum AppTheme {
  /// White thermal paper with the red stripes of a roll that runs out.
  thermal(
    label: 'Thermal roll',
    description: 'Black print, red end-of-roll stripes',
    displayFont: 'IBMPlexMono',
    displayWeight: FontWeight.w600,
    suggestedStyle: UiStyle.tearOff,
    pattern: PaperPattern.rollEnd,
    printsInRed: true,
    stock: ReceiptStock(),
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

  /// The yellow sheet of a carbon copy set, and in the dark the carbon sheet.
  carbonCopy(
    label: 'Carbon copy',
    description: 'The yellow sheet, pressed in blue',
    displayFont: 'CourierPrime',
    displayWeight: FontWeight.w700,
    suggestedStyle: UiStyle.ticket,
    pattern: PaperPattern.plain,
    stock: ReceiptStock(
      paper: Color(0xFFFCEFA4),
      ink: Color(0xFF1E2A78),
      inkFaded: Color(0xFF4A4F80),
      font: 'CourierPrime',
      strongWeight: FontWeight.w700,
    ),
    light: AppPalette(
      background: Color(0xFFF5DC6B),
      surface: Color(0xFFFFF8D6),
      ink: Color(0xFF1E2A78),
      inkMuted: Color(0xFF454A7C),
      outline: Color(0xFFCDB03C),
      accent: Color(0xFF2A3A9E),
      onAccent: Color(0xFFFFF8D6),
      support: Color(0xFFA3103F),
    ),
    dark: AppPalette(
      background: Color(0xFF10142E),
      surface: Color(0xFF1D2450),
      ink: Color(0xFFFAEB9E),
      inkMuted: Color(0xFFB4B6D6),
      outline: Color(0xFF3E4780),
      accent: Color(0xFFF5DC6B),
      onAccent: Color(0xFF10142E),
      support: Color(0xFFFF93B0),
    ),
  ),

  /// The green order pad of a diner.
  guestCheck(
    label: 'Guest check',
    description: 'A diner order pad, table for four',
    displayFont: 'DMSerifDisplay',
    displayWeight: FontWeight.w400,
    suggestedStyle: UiStyle.ledger,
    pattern: PaperPattern.margin,
    stock: ReceiptStock(
      paper: Color(0xFFE9F4E1),
      ink: Color(0xFF14321F),
      inkFaded: Color(0xFF45614D),
    ),
    light: AppPalette(
      background: Color(0xFFD3E7D0),
      surface: Color(0xFFF3FAEE),
      ink: Color(0xFF14321F),
      inkMuted: Color(0xFF3F5C48),
      outline: Color(0xFF8DB596),
      accent: Color(0xFF1F5B38),
      onAccent: Color(0xFFF3FAEE),
      support: Color(0xFFB0202C),
    ),
    dark: AppPalette(
      background: Color(0xFF0C1A12),
      surface: Color(0xFF17291E),
      ink: Color(0xFFE3F3E2),
      inkMuted: Color(0xFF9DBBA3),
      outline: Color(0xFF35553F),
      accent: Color(0xFF8FD3A0),
      onAccent: Color(0xFF0C1A12),
      support: Color(0xFFFF8C86),
    ),
  ),

  /// The machine itself: putty plastic, a red total key and a lit display.
  register(
    label: 'Cash register',
    description: 'Putty plastic and a red total key',
    displayFont: 'BarlowCondensed',
    displayScale: 1.2,
    displayWeight: FontWeight.w600,
    suggestedStyle: UiStyle.keys,
    pattern: PaperPattern.plain,
    stock: ReceiptStock(),
    light: AppPalette(
      background: Color(0xFFD8D1C1),
      surface: Color(0xFFF7F3E8),
      ink: Color(0xFF23211C),
      inkMuted: Color(0xFF565040),
      outline: Color(0xFFA89F8B),
      accent: Color(0xFFC2371B),
      onAccent: Color(0xFFFFFFFF),
      support: Color(0xFF0A5C52),
    ),
    dark: AppPalette(
      background: Color(0xFF161513),
      surface: Color(0xFF2B2926),
      ink: Color(0xFFF2EDE0),
      inkMuted: Color(0xFFB5AD9B),
      outline: Color(0xFF4D4941),
      accent: Color(0xFFFF8A5C),
      onAccent: Color(0xFF23120A),
      support: Color(0xFF5FE3C0),
    ),
  ),

  /// Brown paper bag with the bill stapled to it.
  takeAway(
    label: 'Take-away',
    description: 'Brown paper bag, stamped in red',
    displayFont: 'ArchivoBlack',
    displayWeight: FontWeight.w400,
    suggestedStyle: UiStyle.stamp,
    pattern: PaperPattern.fibres,
    stock: ReceiptStock(
      paper: Color(0xFFFBF4E4),
      ink: Color(0xFF2E1C0E),
      inkFaded: Color(0xFF6B5238),
    ),
    light: AppPalette(
      background: Color(0xFFD8B689),
      surface: Color(0xFFF6E9D3),
      ink: Color(0xFF2E1C0E),
      inkMuted: Color(0xFF5A3B1F),
      outline: Color(0xFFA67F50),
      accent: Color(0xFF9C2415),
      onAccent: Color(0xFFFFF3DE),
      support: Color(0xFF861A10),
    ),
    dark: AppPalette(
      background: Color(0xFF1D130A),
      surface: Color(0xFF2F2114),
      ink: Color(0xFFF6E7CF),
      inkMuted: Color(0xFFC2A98A),
      outline: Color(0xFF5D4630),
      accent: Color(0xFFE8A15C),
      onAccent: Color(0xFF1D130A),
      support: Color(0xFFFF8F78),
    ),
  ),

  /// Continuous paper from an old printer with a violet ribbon.
  dotMatrix(
    label: 'Dot matrix',
    description: 'Violet ribbon on striped paper',
    displayFont: 'VT323',
    displayScale: 1.3,
    displayWeight: FontWeight.w400,
    suggestedStyle: UiStyle.form,
    pattern: PaperPattern.bars,
    stock: ReceiptStock(
      paper: Color(0xFFFAF9FD),
      ink: Color(0xFF3B1F78),
      inkFaded: Color(0xFF6A579A),
      font: 'VT323',
      fontScale: 1.25,
      strongWeight: FontWeight.w400,
    ),
    light: AppPalette(
      background: Color(0xFFF1EEF8),
      surface: Color(0xFFFFFFFF),
      ink: Color(0xFF3B1F78),
      inkMuted: Color(0xFF5F4C8C),
      outline: Color(0xFFB9ADDA),
      accent: Color(0xFF5B2DB0),
      onAccent: Color(0xFFFFFFFF),
      support: Color(0xFFB0124F),
    ),
    dark: AppPalette(
      background: Color(0xFF150F24),
      surface: Color(0xFF231A3A),
      ink: Color(0xFFEFE8FF),
      inkMuted: Color(0xFFB3A4D8),
      outline: Color(0xFF463869),
      accent: Color(0xFFB79BFF),
      onAccent: Color(0xFF150F24),
      support: Color(0xFFFF86B4),
    ),
  ),

  /// The card of a fine restaurant, and in the dark its leather bill folder.
  fineDining(
    label: 'Fine dining',
    description: 'Ivory card, gold rules, burgundy ink',
    displayFont: 'CormorantSC',
    displayScale: 1.2,
    displayWeight: FontWeight.w700,
    suggestedStyle: UiStyle.menuCard,
    pattern: PaperPattern.damask,
    stock: ReceiptStock(
      paper: Color(0xFFFFFBF0),
      ink: Color(0xFF4A1020),
      inkFaded: Color(0xFF6E5250),
      font: 'CormorantSC',
      fontScale: 1.22,
      strongWeight: FontWeight.w700,
    ),
    light: AppPalette(
      background: Color(0xFFF1E9DA),
      surface: Color(0xFFFFFCF5),
      ink: Color(0xFF33141C),
      inkMuted: Color(0xFF69534F),
      outline: Color(0xFFC2A565),
      accent: Color(0xFF5E1527),
      onAccent: Color(0xFFF9EBCB),
      support: Color(0xFF775714),
    ),
    dark: AppPalette(
      background: Color(0xFF1C0D12),
      surface: Color(0xFF2E171E),
      ink: Color(0xFFF7EBD6),
      inkMuted: Color(0xFFC4ACA2),
      outline: Color(0xFF8F713D),
      accent: Color(0xFFDDBB70),
      onAccent: Color(0xFF1C0D12),
      support: Color(0xFFE3C27C),
    ),
  );

  const AppTheme({
    required this.label,
    required this.description,
    required this.displayFont,
    required this.displayWeight,
    required this.suggestedStyle,
    required this.pattern,
    required this.stock,
    required this.light,
    required this.dark,
    this.displayScale = 1,
    this.printsInRed = false,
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

  final PaperPattern pattern;

  /// Two-color print: the total is a red band, and the home page opens with a
  /// printer that feeds out the title.
  final bool printsInRed;

  /// What receipts are printed on.
  final ReceiptStock stock;

  final AppPalette light;
  final AppPalette dark;

  AppPalette palette(Brightness brightness) {
    return brightness == Brightness.dark ? dark : light;
  }
}
