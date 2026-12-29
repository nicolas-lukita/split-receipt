import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme/app_tokens.dart';

/// A label and an amount with a line of dots between them, as on a receipt.
class LeaderRow extends StatelessWidget {
  const LeaderRow({
    super.key,
    required this.label,
    required this.amount,
    this.labelStyle,
    this.amountStyle,
    this.dotColor,
  });

  final String label;
  final String amount;

  /// The medium title style by default.
  final TextStyle? labelStyle;

  /// The print of the receipt by default.
  final TextStyle? amountStyle;

  /// The muted ink by default.
  final Color? dotColor;

  @override
  Widget build(BuildContext context) {
    final style = labelStyle ?? Theme.of(context).textTheme.titleMedium!;
    final tokens = AppTokens.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Expanded(
          child: CustomPaint(
            painter: _LeaderPainter(
              text: TextSpan(text: label, style: style),
              textScaler: MediaQuery.textScalerOf(context),
              textDirection: Directionality.of(context),
              color: dotColor ?? tokens.palette.inkMuted,
            ),
            child: Text(label, style: style),
          ),
        ),
        const SizedBox(width: 6),
        Text(amount, style: amountStyle ?? tokens.amountStyle),
      ],
    );
  }
}

/// Dots from the end of the last line of [text] to the right edge.
class _LeaderPainter extends CustomPainter {
  const _LeaderPainter({
    required this.text,
    required this.textScaler,
    required this.textDirection,
    required this.color,
  });

  final TextSpan text;
  final TextScaler textScaler;
  final TextDirection textDirection;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final painter = TextPainter(
      text: text,
      textScaler: textScaler,
      textDirection: textDirection,
    )..layout(maxWidth: size.width);
    final lines = painter.computeLineMetrics();
    painter.dispose();
    if (lines.isEmpty) return;

    const gap = 6.0;
    final paint = Paint()..color = color;
    // Count from the right, so that the dots of all rows line up.
    for (var x = size.width - 1; x > lines.last.width + gap; x -= gap) {
      canvas.drawCircle(Offset(x, lines.last.baseline - 1), 0.9, paint);
    }
  }

  @override
  bool shouldRepaint(_LeaderPainter oldDelegate) =>
      oldDelegate.text != text ||
      oldDelegate.textScaler != textScaler ||
      oldDelegate.color != color;
}
