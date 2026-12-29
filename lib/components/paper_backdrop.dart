import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme/app_tokens.dart';
import 'package:split_receipt/theme/paper_pattern.dart';

/// The paper of the current theme, behind the content of a page.
class PaperBackdrop extends StatelessWidget {
  const PaperBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tokens = AppTokens.of(context);

    return CustomPaint(
      painter: PaperPatternPainter(
        pattern: tokens.pattern,
        ink: tokens.palette.accent,
        highlight: tokens.palette.support,
      ),
      child: child,
    );
  }
}

/// Draws a [PaperPattern], faint enough to read text on.
class PaperPatternPainter extends CustomPainter {
  const PaperPatternPainter({
    required this.pattern,
    required this.ink,
    required this.highlight,
  });

  final PaperPattern pattern;
  final Color ink;
  final Color highlight;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    switch (pattern) {
      case PaperPattern.plain:
        break;
      case PaperPattern.rollEnd:
        _paintBackPrint(canvas, size);
        final paint = Paint()..color = highlight.withValues(alpha: 0.8);
        canvas
          ..drawRect(Rect.fromLTWH(0, 0, 5, size.height), paint)
          ..drawRect(Rect.fromLTWH(size.width - 5, 0, 5, size.height), paint);
      case PaperPattern.margin:
        final paint = Paint()..color = highlight.withValues(alpha: 0.5);
        for (final x in [8.0, 11.0]) {
          canvas.drawRect(Rect.fromLTWH(x, 0, 1, size.height), paint);
        }
      case PaperPattern.damask:
        _paintDamask(canvas, size);
      case PaperPattern.fibres:
        _paintFibres(canvas, size);
      case PaperPattern.bars:
        const height = 28.0;
        final paint = Paint()..color = ink.withValues(alpha: 0.07);
        for (var y = 0.0; y < size.height; y += height * 2) {
          canvas.drawRect(Rect.fromLTWH(0, y, size.width, height), paint);
        }
    }
  }

  /// Slanted rows of the app name and a division sign.
  void _paintBackPrint(Canvas canvas, Size size) {
    TextPainter print(String text, double fontSize) => TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: 'IBMPlexMono',
          fontWeight: FontWeight.w600,
          fontSize: fontSize,
          height: 1,
          color: highlight.withValues(alpha: 0.09),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final name = print('SPLIT BILLS', 15);
    final sign = print('\u00F7', 40);

    final step = name.width + sign.width + 36;
    final reach = size.width + size.height;
    canvas
      ..save()
      ..rotate(-0.32);
    var row = 0;
    for (var y = 0.0; y < reach; y += 62, row++) {
      for (var x = -reach / 2 - row % 2 * step / 2; x < reach; x += step) {
        name.paint(canvas, Offset(x, y - name.height / 2));
        sign.paint(canvas, Offset(x + name.width + 18, y - sign.height / 2));
      }
    }
    canvas.restore();
    name.dispose();
    sign.dispose();
  }

  /// Offset rows of a four-petalled ornament.
  void _paintDamask(Canvas canvas, Size size) {
    const step = 46.0;
    final petal = Path()
      ..moveTo(0, -3)
      ..cubicTo(-9, -9, -5, -15, 0, -20)
      ..cubicTo(5, -15, 9, -9, 0, -3)
      ..close();
    final paint = Paint()..color = highlight.withValues(alpha: 0.09);
    var row = 0;
    for (var y = 0.0; y < size.height + step; y += step / 2, row++) {
      for (
        var x = row.isOdd ? step / 2 : 0.0;
        x < size.width + step;
        x += step
      ) {
        canvas
          ..save()
          ..translate(x, y);
        for (var i = 0; i < 4; i++) {
          canvas
            ..drawPath(petal, paint)
            ..rotate(math.pi / 2);
        }
        canvas
          ..drawCircle(Offset.zero, 1.8, paint)
          ..restore();
      }
    }
  }

  void _paintFibres(Canvas canvas, Size size) {
    final random = math.Random(7);
    final count = (size.width * size.height / 1400).round();
    for (var i = 0; i < count; i++) {
      final start = Offset(
        random.nextDouble() * size.width,
        random.nextDouble() * size.height,
      );
      final angle = random.nextDouble() * math.pi;
      final length = 3 + random.nextDouble() * 9;
      canvas.drawLine(
        start,
        start + Offset(math.cos(angle), math.sin(angle)) * length,
        Paint()
          ..color = (random.nextBool() ? Colors.black : Colors.white)
              .withValues(alpha: 0.09)
          ..strokeWidth = 0.8,
      );
    }
  }

  @override
  bool shouldRepaint(PaperPatternPainter oldDelegate) =>
      oldDelegate.pattern != pattern ||
      oldDelegate.ink != ink ||
      oldDelegate.highlight != highlight;
}
