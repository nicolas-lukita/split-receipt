import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Cuts the top and bottom of a receipt the way a printer's tear bar does:
/// small teeth of slightly uneven size, on a line that is not quite straight.
class TornEdgeClipper extends CustomClipper<Path> {
  const TornEdgeClipper({required this.seed});

  /// Distance from the edge within which the paper may be torn away.
  static const depth = 12.0;

  static const _toothWidth = 7.0;

  /// Receipts with the same seed are torn in the same way.
  final int seed;

  @override
  Path getClip(Size size) {
    final random = math.Random(seed);
    final top = _tear(size.width, random);
    final bottom = _tear(size.width, random);

    final path = Path()..moveTo(top.first.dx, top.first.dy);
    for (final point in top.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }
    for (final point in bottom.reversed) {
      path.lineTo(point.dx, size.height - point.dy);
    }
    return path..close();
  }

  /// Points of one torn edge from left to right. `dy` is the distance from
  /// the edge of the paper, between 0 and [depth].
  List<Offset> _tear(double width, math.Random random) {
    final teeth = math.max(2, (width / _toothWidth).round());
    final phase = random.nextDouble() * math.pi * 2;

    return [
      for (var i = 0; i <= teeth * 2; i++)
        Offset(
          width * i / (teeth * 2),
          // A slow wave, as the paper is pulled more on one side ...
          2.5 * (1 + math.sin(phase + i / (teeth * 2) * math.pi * 2.4)) +
              // ... the teeth themselves ...
              (i.isEven ? 4.5 : 0) +
              // ... and fibres that did not tear cleanly.
              random.nextDouble() * 2,
        ),
    ];
  }

  @override
  bool shouldReclip(TornEdgeClipper oldClipper) => oldClipper.seed != seed;
}
