import 'package:flutter/painting.dart';

/// A rounded rectangle with a half-round notch in the middle of both sides,
/// like an admission ticket.
class TicketBorder extends ShapeBorder {
  const TicketBorder({this.radius = 8, this.notchRadius = 7});

  final double radius;
  final double notchRadius;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final corner = Radius.circular(radius);
    final notch = Radius.circular(notchRadius);
    final middle = rect.center.dy;

    return Path()
      ..moveTo(rect.left + radius, rect.top)
      ..lineTo(rect.right - radius, rect.top)
      ..arcToPoint(Offset(rect.right, rect.top + radius), radius: corner)
      ..lineTo(rect.right, middle - notchRadius)
      ..arcToPoint(
        Offset(rect.right, middle + notchRadius),
        radius: notch,
        clockwise: false,
      )
      ..lineTo(rect.right, rect.bottom - radius)
      ..arcToPoint(Offset(rect.right - radius, rect.bottom), radius: corner)
      ..lineTo(rect.left + radius, rect.bottom)
      ..arcToPoint(Offset(rect.left, rect.bottom - radius), radius: corner)
      ..lineTo(rect.left, middle + notchRadius)
      ..arcToPoint(
        Offset(rect.left, middle - notchRadius),
        radius: notch,
        clockwise: false,
      )
      ..lineTo(rect.left, rect.top + radius)
      ..arcToPoint(Offset(rect.left + radius, rect.top), radius: corner)
      ..close();
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return getOuterPath(rect, textDirection: textDirection);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) {
    return TicketBorder(radius: radius * t, notchRadius: notchRadius * t);
  }
}
