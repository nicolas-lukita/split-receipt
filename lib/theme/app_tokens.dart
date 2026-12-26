import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme/app_palette.dart';
import 'package:split_receipt/theme/ticket_border.dart';
import 'package:split_receipt/theme/ui_style.dart';

/// Design tokens that [ThemeData] has no slot for.
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({required this.palette, required this.style});

  final AppPalette palette;
  final UiStyle style;

  static AppTokens of(BuildContext context) {
    return Theme.of(context).extension<AppTokens>()!;
  }

  /// Outline of cards and other surfaces.
  ShapeBorder get surfaceShape {
    return switch (style) {
      UiStyle.ticket => const TicketBorder(),
      UiStyle.soft => const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(24)),
      ),
      UiStyle.block => RoundedRectangleBorder(
        side: BorderSide(color: palette.ink, width: 2.5),
      ),
      UiStyle.ledger => Border(bottom: BorderSide(color: palette.ink)),
    };
  }

  /// Outline of buttons.
  OutlinedBorder get buttonShape {
    return switch (style) {
      UiStyle.ticket => const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(6)),
      ),
      UiStyle.soft => const StadiumBorder(),
      UiStyle.block => const RoundedRectangleBorder(),
      UiStyle.ledger => const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(2)),
      ),
    };
  }

  /// Ledger draws straight on the page; the others fill their surfaces.
  Color get surfaceColor =>
      style == UiStyle.ledger ? Colors.transparent : palette.surface;

  List<BoxShadow> get surfaceShadows {
    return switch (style) {
      UiStyle.soft => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.10),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ],
      UiStyle.block => [
        BoxShadow(color: palette.ink, offset: const Offset(4, 4)),
      ],
      UiStyle.ticket || UiStyle.ledger => const [],
    };
  }

  @override
  AppTokens copyWith({AppPalette? palette, UiStyle? style}) {
    return AppTokens(
      palette: palette ?? this.palette,
      style: style ?? this.style,
    );
  }

  @override
  AppTokens lerp(AppTokens? other, double t) {
    if (other == null) return this;
    return AppTokens(
      palette: AppPalette.lerp(palette, other.palette, t),
      style: t < 0.5 ? style : other.style,
    );
  }
}
