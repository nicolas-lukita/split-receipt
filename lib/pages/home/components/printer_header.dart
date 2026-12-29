import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/receipt/receipt_barcode.dart';
import 'package:split_receipt/components/receipt/receipt_paper.dart';
import 'package:split_receipt/components/receipt/torn_edge_clipper.dart';
import 'package:split_receipt/theme/app_tokens.dart';

/// The title of the home page, fed out of a receipt printer line by line.
class PrinterHeader extends StatefulWidget {
  const PrinterHeader({super.key, required this.title});

  final String title;

  @override
  State<PrinterHeader> createState() => _PrinterHeaderState();
}

class _PrinterHeaderState extends State<PrinterHeader>
    with SingleTickerProviderStateMixin {
  static const _printerHeight = 44.0;
  static const _slot = 26.0;
  static const _lines = 7;

  late final _feed = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_feed.value > 0 || _feed.isAnimating) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _feed.value = 1;
    } else {
      unawaited(_feed.forward());
    }
  }

  @override
  void dispose() {
    _feed.dispose();
    super.dispose();
  }

  /// The roller moves the paper one line at a time.
  double get _fed {
    final position = _feed.value * _lines;
    final line = position.floorToDouble();
    final step = Curves.easeOut.transform(math.min(1, (position - line) * 1.6));
    return math.min(1, (line + step) / _lines);
  }

  @override
  Widget build(BuildContext context) {
    final stock = AppTokens.of(context).stock;
    final titleStyle = Theme.of(context).textTheme.displaySmall!
        .copyWith(color: stock.ink);

    final paper = ReceiptPaper(
      seed: 11,
      color: stock.paper,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(widget.title, style: titleStyle),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 26,
              child: ReceiptBarcode(data: widget.title, color: stock.ink),
            ),
          ],
        ),
      ),
    );

    return Stack(
      children: [
        const SizedBox(
          height: _printerHeight,
          width: double.infinity,
          child: CustomPaint(painter: _PrinterPainter(slot: _slot)),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, _slot, 18, 0),
          child: ClipRect(
            clipper: const _SlotClipper(),
            child: AnimatedBuilder(
              animation: _feed,
              // Hides the upper torn edge in the slot.
              child: Transform.translate(
                offset: const Offset(0, -TornEdgeClipper.depth),
                child: paper,
              ),
              builder: (context, child) => FractionalTranslation(
                translation: Offset(0, _fed - 1),
                child: child,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Cuts the paper off at the slot, but keeps its shadow at the other sides.
class _SlotClipper extends CustomClipper<Rect> {
  const _SlotClipper();

  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(-20, 0, size.width + 20, size.height + 30);

  @override
  bool shouldReclip(_SlotClipper oldClipper) => false;
}

/// The front of the printer, seen from above, with a slot and a green light.
class _PrinterPainter extends CustomPainter {
  const _PrinterPainter({required this.slot});

  final double slot;

  @override
  void paint(Canvas canvas, Size size) {
    final body = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(12),
    );
    canvas
      ..drawRRect(
        body.shift(const Offset(0, 3)),
        Paint()
          ..color = const Color(0x40000000)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      )
      ..drawRRect(
        body,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF55555C), Color(0xFF34343A), Color(0xFF26262B)],
            stops: [0, 0.25, 1],
          ).createShader(body.outerRect),
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(12, slot - 4, size.width - 12, slot + 4),
          const Radius.circular(4),
        ),
        Paint()..color = const Color(0xFF0B0B0D),
      )
      ..drawCircle(
        Offset(size.width - 22, 12),
        3.5,
        Paint()..color = const Color(0xFF6BE38B),
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(18, 9, 34, 6),
          const Radius.circular(3),
        ),
        Paint()..color = const Color(0xFFC81E33),
      );
  }

  @override
  bool shouldRepaint(_PrinterPainter oldDelegate) => oldDelegate.slot != slot;
}
