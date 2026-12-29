import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme/app_palette.dart';
import 'package:split_receipt/theme/paper_pattern.dart';
import 'package:split_receipt/theme/receipt_stock.dart';
import 'package:split_receipt/theme/ticket_border.dart';
import 'package:split_receipt/theme/till_borders.dart';
import 'package:split_receipt/theme/ui_style.dart';

/// Design tokens that [ThemeData] has no slot for.
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    required this.palette,
    required this.style,
    this.pattern = PaperPattern.plain,
    this.stock = const ReceiptStock(),
    this.printsInRed = false,
  });

  final AppPalette palette;
  final UiStyle style;
  final PaperPattern pattern;
  final ReceiptStock stock;
  final bool printsInRed;

  static AppTokens of(BuildContext context) {
    return Theme.of(context).extension<AppTokens>()!;
  }

  /// Print for amounts, in the font of the receipt.
  TextStyle get amountStyle => TextStyle(
    fontFamily: stock.font,
    fontSize: 16 * stock.fontScale,
    fontWeight: stock.strongWeight,
    fontFeatures: ReceiptStock.figures,
    height: 1.2,
    color: palette.ink,
  );

  /// The front of a colored key with a face in [color].
  static Color lipOf(Color color) => Color.lerp(color, Colors.black, 0.32)!;

  /// Outline of cards and other surfaces.
  ShapeBorder get surfaceShape {
    return switch (style) {
      UiStyle.tearOff => const TearOffBorder(),
      UiStyle.ticket => const TicketBorder(),
      UiStyle.ledger => Border(bottom: BorderSide(color: palette.ink)),
      UiStyle.keys => KeycapBorder(lipColor: palette.outline),
      UiStyle.stamp => StampBorder(color: palette.support),
      UiStyle.form => FormBorder(color: palette.outline),
      UiStyle.menuCard => MenuCardBorder(color: palette.outline),
    };
  }

  /// Room that [surfaceShape] takes from the content.
  EdgeInsets get surfaceInsets {
    return switch (style) {
      UiStyle.tearOff => const EdgeInsets.only(bottom: TearOffBorder.depth),
      UiStyle.keys => const EdgeInsets.only(bottom: KeycapBorder.lip),
      UiStyle.stamp || UiStyle.menuCard => const EdgeInsets.all(4),
      UiStyle.form => const EdgeInsets.symmetric(horizontal: FormBorder.strip),
      UiStyle.ticket || UiStyle.ledger => EdgeInsets.zero,
    };
  }

  double get cornerRadius {
    return switch (style) {
      UiStyle.tearOff || UiStyle.ledger || UiStyle.menuCard => 2,
      UiStyle.ticket || UiStyle.stamp => 6,
      UiStyle.keys => 10,
      UiStyle.form => 0,
    };
  }

  /// Outline of chips, segments and flat buttons.
  OutlinedBorder get buttonShape =>
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(cornerRadius));

  /// Ruled draws straight on the page; the others fill their surfaces.
  Color get surfaceColor =>
      style == UiStyle.ledger ? Colors.transparent : palette.surface;

  List<BoxShadow> get surfaceShadows {
    BoxShadow shadow(double alpha, double blur, double dy) => BoxShadow(
      color: Colors.black.withValues(alpha: alpha),
      blurRadius: blur,
      offset: Offset(0, dy),
    );
    return switch (style) {
      UiStyle.tearOff => [shadow(0.14, 2, 1), shadow(0.08, 10, 5)],
      UiStyle.keys => [shadow(0.28, 3, 2)],
      UiStyle.ticket ||
      UiStyle.ledger ||
      UiStyle.stamp ||
      UiStyle.form ||
      UiStyle.menuCard => const [],
    };
  }

  @override
  AppTokens copyWith({
    AppPalette? palette,
    UiStyle? style,
    PaperPattern? pattern,
    ReceiptStock? stock,
    bool? printsInRed,
  }) {
    return AppTokens(
      palette: palette ?? this.palette,
      style: style ?? this.style,
      pattern: pattern ?? this.pattern,
      stock: stock ?? this.stock,
      printsInRed: printsInRed ?? this.printsInRed,
    );
  }

  @override
  AppTokens lerp(AppTokens? other, double t) {
    if (other == null) return this;
    final nearest = t < 0.5 ? this : other;
    return nearest.copyWith(
      palette: AppPalette.lerp(palette, other.palette, t),
    );
  }
}
