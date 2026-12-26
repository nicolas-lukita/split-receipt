import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/receipt/torn_edge_clipper.dart';

/// Prints [receipt] line by line out of a printer at the bottom, then tears
/// it off and replaces the printer with [bottom].
///
/// Tapping skips to the end. Nothing moves when the user has asked the system
/// to reduce motion.
class ReceiptPrinter extends StatefulWidget {
  const ReceiptPrinter({
    super.key,
    required this.receipt,
    required this.lineCount,
    required this.bottom,
    this.animate = true,
    this.onPrinted,
  });

  final Widget receipt;

  /// Roughly how many lines are printed. Sets the length of the animation.
  final int lineCount;

  /// Shown once the receipt has been torn off.
  final Widget bottom;
  final VoidCallback? onPrinted;

  /// Whether to print the receipt, rather than show it right away.
  final bool animate;

  @override
  State<ReceiptPrinter> createState() => _ReceiptPrinterState();
}

class _ReceiptPrinterState extends State<ReceiptPrinter>
    with TickerProviderStateMixin {
  static const _printerHeight = 92.0;

  // The tear: a beat after the last line, a pull from one side, and release.
  static const _pull = Interval(0.18, 0.38, curve: Curves.easeIn);
  static const _release = Interval(0.38, 1, curve: Curves.elasticOut);
  static const _leave = Interval(0.38, 0.75, curve: Curves.easeInCubic);

  late final _print = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: (widget.lineCount * 95).clamp(1400, 4200)),
  )..addListener(_printFeedback);
  late final _tear = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..addListener(_tearFeedback);
  final _scroll = ScrollController();

  int _printedLines = 0;
  bool _started = false;
  bool _torn = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (!widget.animate || MediaQuery.disableAnimationsOf(context)) {
      _print.value = 1;
      _tear.value = 1;
      WidgetsBinding.instance.addPostFrameCallback((_) => _finish());
    } else {
      unawaited(_run());
    }
  }

  @override
  void dispose() {
    _print.dispose();
    _tear.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _run() async {
    try {
      await _print.forward().orCancel;
      await _tear.forward().orCancel;
      _finish();
    } on TickerCanceled {
      // Skipped or disposed; _skip finishes the animation itself.
    }
  }

  void _skip() {
    if (_tear.isCompleted) return;
    _print.value = 1;
    _tear.value = 1;
    _finish();
  }

  void _finish() {
    if (!mounted) return;
    widget.onPrinted?.call();
    // Wait for the layout with the bottom bar.
    WidgetsBinding.instance.addPostFrameCallback((_) => _showFirstLine());
  }

  /// A long receipt ends at its last line; brings the first one back.
  void _showFirstLine() {
    if (mounted && _scroll.hasClients && _scroll.position.maxScrollExtent > 0) {
      final top = _scroll.position.maxScrollExtent;
      if (!widget.animate || MediaQuery.disableAnimationsOf(context)) {
        _scroll.jumpTo(top);
      } else {
        unawaited(
          _scroll.animateTo(
            top,
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeInOutCubic,
          ),
        );
      }
    }
  }

  void _tearFeedback() {
    if (_torn || _pull.transform(_tear.value) < 1) return;
    _torn = true;
    if (_tear.isAnimating) unawaited(HapticFeedback.mediumImpact());
  }

  void _printFeedback() {
    final line = (_print.value * widget.lineCount).floor();
    if (line == _printedLines) return;
    _printedLines = line;
    if (line.isEven && _print.isAnimating) {
      unawaited(HapticFeedback.selectionClick());
    }
  }

  /// Share of the paper that is out of the printer. The feed roller moves in
  /// steps: it advances one line quickly, then waits for the next.
  double get _fed {
    final position = _print.value * widget.lineCount;
    final line = position.floorToDouble();
    final step = Curves.easeOut.transform(math.min(1, (position - line) * 1.7));
    return ((line + step) / widget.lineCount).clamp(0, 1);
  }

  /// Rotation of the paper: pulled from one side against the tear bar, then
  /// free and swinging back.
  double get _angle {
    final pull = _pull.transform(_tear.value);
    final release = _release.transform(_tear.value);
    return 0.022 * (pull - release);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_print, _tear]),
      child: RepaintBoundary(child: widget.receipt),
      builder: (context, receipt) {
        final done = _tear.isCompleted;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: done ? null : _skip,
          child: Column(
            children: [
              Expanded(
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Positioned.fill(child: _paper(receipt!, scrollable: done)),
                    if (!done)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: FractionalTranslation(
                          translation: Offset(0, _leave.transform(_tear.value)),
                          child: const _Printer(height: _printerHeight),
                        ),
                      ),
                  ],
                ),
              ),
              if (done) widget.bottom,
            ],
          ),
        );
      },
    );
  }

  Widget _paper(Widget receipt, {required bool scrollable}) {
    // Hide the lower torn edge in the slot until the paper is torn off.
    const hidden = TornEdgeClipper.depth + 2;
    final slot = _printerHeight - _Printer.slotInset - hidden;
    final settled = _leave.transform(_tear.value);

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        controller: _scroll,
        // Follow the newest line while printing.
        reverse: true,
        physics: scrollable ? null : const NeverScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Align(
            alignment: Alignment.lerp(
              Alignment.bottomCenter,
              Alignment.center,
              settled,
            )!,
            child: Padding(
              padding: EdgeInsets.only(
                top: 16,
                bottom: slot + (24 - slot) * settled,
              ),
              child: Transform.rotate(
                angle: _angle,
                alignment: Alignment.bottomLeft,
                child: ClipRect(
                  clipper: const _FeedClipper(),
                  child: Align(
                    alignment: Alignment.topCenter,
                    heightFactor: _fed,
                    child: receipt,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Clips the part of the paper that is still inside the printer, but keeps
/// the shadow around the rest.
class _FeedClipper extends CustomClipper<Rect> {
  const _FeedClipper();

  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(-40, -40, size.width + 40, size.height + 30);

  @override
  bool shouldReclip(_FeedClipper oldClipper) => false;
}

/// The front of the printer, with the slot the paper comes out of.
class _Printer extends StatelessWidget {
  const _Printer({required this.height});

  /// Distance from the top of the printer to the slot.
  static const slotInset = 18.0;

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: const CustomPaint(painter: _PrinterPainter()),
    );
  }
}

class _PrinterPainter extends CustomPainter {
  const _PrinterPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const slot = _Printer.slotInset;
    // The case in front of the paper. It starts at the slot, so that the
    // paper disappears behind it.
    final body = RRect.fromRectAndCorners(
      Rect.fromLTRB(0, slot, size.width, size.height),
      topLeft: const Radius.circular(14),
      topRight: const Radius.circular(14),
    );
    canvas
      ..drawRRect(
        body.shift(const Offset(0, -3)),
        Paint()
          ..color = const Color(0x59000000)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      )
      ..drawRRect(
        body,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4A4A50), Color(0xFF2C2C31), Color(0xFF232327)],
            stops: [0, 0.18, 1],
          ).createShader(body.outerRect),
      );

    // The tear bar: a row of metal teeth along the slot.
    final teeth = Path()..moveTo(14, slot + 7);
    const tooth = 7.0;
    final count = (size.width - 28) ~/ tooth;
    for (var i = 0; i < count; i++) {
      teeth
        ..lineTo(14 + tooth * (i + 0.5), slot + 1)
        ..lineTo(14 + tooth * (i + 1), slot + 7);
    }
    canvas
      ..drawPath(teeth..close(), Paint()..color = const Color(0xFFB9BCC2))
      ..drawRect(
        Rect.fromLTRB(14, slot + 7, 14 + tooth * count, slot + 11),
        Paint()..color = const Color(0xFF8D9097),
      )
      ..drawCircle(
        Offset(size.width - 30, slot + 40),
        4,
        Paint()..color = const Color(0xFF6BE38B),
      );
  }

  @override
  bool shouldRepaint(_PrinterPainter oldDelegate) => false;
}
