import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:split_receipt/components/receipt/torn_edge_clipper.dart';

/// Colors of the paper and its print. A receipt is white in every theme.
abstract final class ReceiptColors {
  static const paper = Color(0xFFFBFBF8);
  static const ink = Color(0xFF2A2A2E);
  static const inkFaded = Color(0xFF5F5F66);
}

/// A strip of thermal paper, torn at both ends, that [child] is printed on.
class ReceiptPaper extends StatelessWidget {
  const ReceiptPaper({super.key, required this.seed, required this.child});

  final int seed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final clipper = TornEdgeClipper(seed: seed);

    return CustomPaint(
      painter: _ShadowPainter(clipper),
      child: ClipPath(
        clipper: clipper,
        child: CustomPaint(
          painter: _PaperPainter(seed),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: TornEdgeClipper.depth,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _ShadowPainter extends CustomPainter {
  const _ShadowPainter(this.clipper);

  final TornEdgeClipper clipper;

  @override
  void paint(Canvas canvas, Size size) {
    final path = clipper.getClip(size);
    void shadow(double alpha, double blur, double dy) {
      canvas.drawPath(
        path.shift(Offset(0, dy)),
        Paint()
          ..color = Color.fromRGBO(0, 0, 0, alpha)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur),
      );
    }

    shadow(0.18, 1.5, 1);
    shadow(0.16, 14, 10);
  }

  @override
  bool shouldRepaint(_ShadowPainter oldDelegate) =>
      oldDelegate.clipper.seed != clipper.seed;
}

/// Paper with the marks of a real one: it curls along its length, has specks
/// in the pulp and a few soft creases from being folded into a pocket.
class _PaperPainter extends CustomPainter {
  const _PaperPainter(this.seed);

  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final random = math.Random(seed);

    canvas.drawRect(rect, Paint()..color = ReceiptColors.paper);
    _paintCreases(canvas, size, random);
    _paintSpecks(canvas, size, random);

    // The curl: darker towards both long edges, with a soft highlight.
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          colors: [
            Color(0x1C000000),
            Color(0x05000000),
            Color(0x00FFFFFF),
            Color(0x04000000),
            Color(0x16000000),
          ],
          stops: [0, 0.10, 0.36, 0.86, 1],
        ).createShader(rect),
    );
  }

  void _paintCreases(Canvas canvas, Size size, math.Random random) {
    final count = 2 + size.height ~/ 260;
    for (var i = 0; i < count; i++) {
      final y = size.height * (i + 0.25 + random.nextDouble() * 0.5) / count;
      final tilt = (random.nextDouble() - 0.5) * 36;
      const reach = 26.0;

      // One side of a crease catches the light, the other is in its shade.
      final band = Path()
        ..moveTo(0, y)
        ..lineTo(size.width, y + tilt)
        ..lineTo(size.width, y + tilt + reach)
        ..lineTo(0, y + reach)
        ..close();
      canvas
        ..drawPath(
          band,
          Paint()
            ..shader =
                const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x12000000), Color(0x00000000)],
                ).createShader(
                  Rect.fromLTWH(0, y + math.min(0, tilt), size.width, reach),
                ),
        )
        ..drawLine(
          Offset(0, y - 0.8),
          Offset(size.width, y + tilt - 0.8),
          Paint()
            ..color = const Color(0xCCFFFFFF)
            ..strokeWidth = 1.2,
        );
    }
  }

  void _paintSpecks(Canvas canvas, Size size, math.Random random) {
    final paint = Paint()..color = const Color(0x14000000);
    final count = (size.width * size.height / 900).round();
    for (var i = 0; i < count; i++) {
      canvas.drawCircle(
        Offset(
          random.nextDouble() * size.width,
          random.nextDouble() * size.height,
        ),
        0.3 + random.nextDouble() * 0.5,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_PaperPainter oldDelegate) => oldDelegate.seed != seed;
}
