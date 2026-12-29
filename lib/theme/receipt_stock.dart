import 'package:flutter/painting.dart';

/// The paper a receipt is printed on, and the print itself. It is the same in
/// light and dark mode, as paper does not change with the lights.
class ReceiptStock {
  const ReceiptStock({
    this.paper = const Color(0xFFFBFBF8),
    this.ink = const Color(0xFF2A2A2E),
    this.inkFaded = const Color(0xFF5F5F66),
    this.font = 'IBMPlexMono',
    this.fontScale = 1,
    this.strongWeight = FontWeight.w600,
  });

  /// Digits of equal width and height, so that amounts line up.
  static const figures = [
    FontFeature.liningFigures(),
    FontFeature.tabularFigures(),
  ];

  final Color paper;
  final Color ink;
  final Color inkFaded;

  /// Monospaced font of the printer. Amounts in the app use it too.
  final String font;

  /// Evens out fonts that look smaller than the others at the same size.
  final double fontScale;

  /// Weight of emphasized print, for fonts without a bold cut.
  final FontWeight strongWeight;
}
