import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme/app_palette.dart';
import 'package:split_receipt/theme/app_theme.dart';
import 'package:split_receipt/theme/app_tokens.dart';
import 'package:split_receipt/theme/till_borders.dart';
import 'package:split_receipt/theme/ui_style.dart';

const _bodyFont = 'Barlow';

/// Builds the Material theme for one combination of theme, style and
/// brightness.
ThemeData buildTheme(AppTheme theme, UiStyle style, Brightness brightness) {
  final palette = theme.palette(brightness);
  final tokens = AppTokens(
    palette: palette,
    style: style,
    pattern: theme.pattern,
    stock: theme.stock,
    printsInRed: theme.printsInRed,
  );
  final textTheme = _textTheme(theme, palette);

  final buttonSide = BorderSide(
    color: palette.ink,
    width: style == UiStyle.stamp ? 2 : 1.25,
  );
  const buttonSize = Size.fromHeight(54);
  final isKeys = style == UiStyle.keys;
  // Centers the label on the face of the key.
  final buttonPadding = EdgeInsets.fromLTRB(
    16,
    0,
    16,
    isKeys ? KeycapBorder.lip : 0,
  );

  return ThemeData(
    brightness: brightness,
    fontFamily: _bodyFont,
    textTheme: textTheme,
    scaffoldBackgroundColor: palette.background,
    iconTheme: IconThemeData(color: palette.ink),
    extensions: [tokens],
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: palette.accent,
      onPrimary: palette.onAccent,
      secondary: palette.support,
      onSecondary: palette.surface,
      error: palette.support,
      onError: palette.surface,
      surface: palette.surface,
      onSurface: palette.ink,
      onSurfaceVariant: palette.inkMuted,
      outline: palette.outline,
      outlineVariant: palette.outline,
      inverseSurface: palette.ink,
      onInverseSurface: palette.background,
      inversePrimary: palette.background,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: palette.background,
      foregroundColor: palette.ink,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: textTheme.headlineSmall,
      shape: PerforatedBorder(color: palette.outline),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style:
          FilledButton.styleFrom(
            minimumSize: buttonSize,
            textStyle: textTheme.titleMedium,
            disabledBackgroundColor: palette.outline,
            disabledForegroundColor: palette.inkMuted,
            padding: buttonPadding,
            shape: tokens.buttonShape,
          ).copyWith(
            shape: isKeys
                ? WidgetStateProperty.resolveWith(
                    (states) => KeycapBorder(
                      lipColor: AppTokens.lipOf(
                        states.contains(WidgetState.disabled)
                            ? palette.outline
                            : palette.accent,
                      ),
                    ),
                  )
                : null,
          ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: buttonSize,
        textStyle: textTheme.titleMedium,
        foregroundColor: palette.ink,
        backgroundColor: isKeys ? palette.surface : null,
        padding: buttonPadding,
        side: isKeys ? BorderSide.none : buttonSide,
        shape: isKeys
            ? KeycapBorder(lipColor: palette.outline)
            : tokens.buttonShape,
      ),
    ),
    chipTheme: ChipThemeData(
      showCheckmark: false,
      // Not backgroundColor and selectedColor: with those, a chip flashes in
      // the secondary color while it is being selected.
      color: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? palette.accent
            : palette.accent.withValues(alpha: 0),
      ),
      side: WidgetStateBorderSide.resolveWith(
        (states) => BorderSide(
          color: states.contains(WidgetState.selected)
              ? palette.accent
              : palette.inkMuted,
          width: style == UiStyle.stamp ? 2 : 1,
        ),
      ),
      shape: tokens.buttonShape,
      labelStyle: textTheme.titleSmall!.copyWith(
        color: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? palette.onAccent
              : palette.ink,
        ),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: SegmentedButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        textStyle: textTheme.titleSmall,
        foregroundColor: palette.ink,
        selectedForegroundColor: palette.onAccent,
        selectedBackgroundColor: palette.accent,
        side: buttonSide,
        shape: tokens.buttonShape,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: palette.surface,
      dragHandleColor: palette.outline,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(isKeys ? 16 : tokens.cornerRadius),
        ),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: palette.ink,
      contentTextStyle: textTheme.bodyLarge!.copyWith(
        color: palette.background,
      ),
      actionTextColor: palette.background,
      shape: tokens.buttonShape,
    ),
    inputDecorationTheme: _inputTheme(tokens),
  );
}

TextTheme _textTheme(AppTheme theme, AppPalette palette) {
  TextStyle display(double size, double height) => TextStyle(
    fontFamily: theme.displayFont,
    fontWeight: theme.displayWeight,
    fontSize: size * theme.displayScale,
    height: height,
    color: palette.ink,
  );
  TextStyle body(double size, FontWeight weight, Color color) => TextStyle(
    fontFamily: _bodyFont,
    fontWeight: weight,
    fontSize: size,
    height: 1.35,
    color: color,
  );

  return TextTheme(
    displaySmall: display(40, 1.05),
    headlineSmall: display(22, 1.2),
    titleLarge: display(20, 1.2),
    titleMedium: body(17, FontWeight.w600, palette.ink),
    titleSmall: body(15, FontWeight.w600, palette.ink),
    bodyLarge: body(17, FontWeight.w400, palette.ink),
    bodyMedium: body(16, FontWeight.w400, palette.inkMuted),
    bodySmall: body(14, FontWeight.w400, palette.inkMuted),
    labelLarge: body(15, FontWeight.w600, palette.ink),
  );
}

InputDecorationTheme _inputTheme(AppTokens tokens) {
  final AppTokens(:palette, :style) = tokens;

  InputBorder border(Color color, double width) {
    final side = BorderSide(color: color, width: width);
    return switch (style) {
      UiStyle.ledger ||
      UiStyle.form ||
      UiStyle.menuCard => UnderlineInputBorder(borderSide: side),
      UiStyle.tearOff ||
      UiStyle.ticket ||
      UiStyle.keys ||
      UiStyle.stamp => OutlineInputBorder(
        borderRadius: BorderRadius.circular(tokens.cornerRadius),
        borderSide: side,
      ),
    };
  }

  final idle = switch (style) {
    UiStyle.ledger || UiStyle.form || UiStyle.stamp => palette.ink,
    UiStyle.tearOff ||
    UiStyle.ticket ||
    UiStyle.keys ||
    UiStyle.menuCard => palette.outline,
  };
  final label = TextStyle(fontFamily: _bodyFont, color: palette.inkMuted);

  return InputDecorationTheme(
    filled: style != UiStyle.ledger,
    fillColor: palette.surface,
    labelStyle: label,
    floatingLabelStyle: label,
    hintStyle: label,
    prefixStyle: label,
    errorStyle: label.copyWith(color: palette.support),
    border: border(idle, 1),
    enabledBorder: border(idle, 1),
    focusedBorder: border(palette.accent, 2),
    errorBorder: border(palette.support, 1.5),
    focusedErrorBorder: border(palette.support, 2),
  );
}
