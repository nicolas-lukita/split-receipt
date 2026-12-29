import 'package:flutter/widgets.dart';

/// Bars derived from [data]. They are decoration: no scanner reads them.
class ReceiptBarcode extends StatelessWidget {
  const ReceiptBarcode({super.key, required this.data, required this.color});

  final String data;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CustomPaint(
        size: const Size(double.infinity, 48),
        painter: _BarcodePainter(data, color),
      ),
    );
  }
}

class _BarcodePainter extends CustomPainter {
  const _BarcodePainter(this.data, this.color);

  final String data;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // Every character becomes four stripes of 1 to 4 modules, alternating
    // between ink and paper.
    final stripes = [
      1,
      1,
      1,
      1,
      for (final unit in data.codeUnits)
        for (var shift = 0; shift < 8; shift += 2) ((unit >> shift) & 3) + 1,
      1,
      1,
      1,
    ];
    final module = size.width / stripes.reduce((a, b) => a + b);
    final paint = Paint()..color = color;

    var x = 0.0;
    for (final (index, stripe) in stripes.indexed) {
      final width = stripe * module;
      if (index.isEven) {
        canvas.drawRect(Rect.fromLTWH(x, 0, width, size.height), paint);
      }
      x += width;
    }
  }

  @override
  bool shouldRepaint(_BarcodePainter oldDelegate) =>
      oldDelegate.data != data || oldDelegate.color != color;
}
