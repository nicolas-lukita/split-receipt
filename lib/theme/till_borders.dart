import 'package:flutter/painting.dart';

/// A sheet torn off at the bottom, with the teeth of the tear bar.
class TearOffBorder extends ShapeBorder {
  const TearOffBorder();

  static const depth = 5.0;
  static const _toothWidth = 9.0;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    // Fit whole teeth, so that both corners look the same.
    final teeth = (rect.width / _toothWidth).round().clamp(1, 1000);
    final width = rect.width / teeth;
    final path = Path()
      ..moveTo(rect.left, rect.top)
      ..lineTo(rect.right, rect.top)
      ..lineTo(rect.right, rect.bottom - depth);
    for (var i = 0; i < teeth; i++) {
      path
        ..lineTo(rect.right - width * (i + 0.5), rect.bottom)
        ..lineTo(rect.right - width * (i + 1), rect.bottom - depth);
    }
    return path..close();
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) => this;
}

/// A sheet of continuous paper: holes for the feed along both sides, and
/// perforations to tear them off.
class FormBorder extends ShapeBorder {
  const FormBorder({required this.color});

  /// Width of the strip with the holes.
  static const strip = 16.0;
  static const _pitch = 14.0;

  final Color color;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final path = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(rect);
    final holes = rect.height ~/ _pitch;
    final first = rect.center.dy - (holes - 1) * _pitch / 2;
    for (var i = 0; i < holes; i++) {
      final y = first + i * _pitch;
      for (final x in [rect.left + strip / 2, rect.right - strip / 2]) {
        path.addOval(Rect.fromCircle(center: Offset(x, y), radius: 3));
      }
    }
    return path;
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    for (var y = rect.top + 2; y < rect.bottom - 2; y += 5) {
      for (final x in [rect.left + strip, rect.right - strip]) {
        canvas.drawLine(Offset(x, y), Offset(x, y + 2.5), paint);
      }
    }
    for (final y in [rect.top + 0.5, rect.bottom - 0.5]) {
      canvas.drawLine(Offset(rect.left, y), Offset(rect.right, y), paint);
    }
  }

  @override
  ShapeBorder scale(double t) => this;
}

/// The double frame of a rubber stamp.
class StampBorder extends ShapeBorder {
  const StampBorder({required this.color});

  final Color color;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  RRect _frame(Rect rect, double inset) =>
      RRect.fromRectAndRadius(rect, const Radius.circular(8)).deflate(inset);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      Path()..addRRect(_frame(rect, 0));

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    Paint line(double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;
    canvas
      ..drawRRect(_frame(rect, 1.25), line(2.5))
      ..drawRRect(_frame(rect, 5), line(1));
  }

  @override
  ShapeBorder scale(double t) => this;
}

/// A key of a cash register, seen from slightly above: the front of the key
/// shows as a darker lip below its face.
class KeycapBorder extends OutlinedBorder {
  const KeycapBorder({required this.lipColor, super.side});

  static const lip = 5.0;
  static const _radius = Radius.circular(10);

  final Color lipColor;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      Path()..addRRect(RRect.fromRectAndRadius(rect, _radius));

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final key = RRect.fromRectAndRadius(rect, _radius);
    final face = RRect.fromRectAndRadius(
      Rect.fromLTRB(rect.left, rect.top, rect.right, rect.bottom - lip),
      _radius,
    );
    canvas.drawDRRect(key, face, Paint()..color = lipColor);
    if (side.style != BorderStyle.none) {
      canvas.drawRRect(key.deflate(side.width / 2), side.toPaint());
    }
  }

  @override
  KeycapBorder copyWith({BorderSide? side}) =>
      KeycapBorder(lipColor: lipColor, side: side ?? this.side);

  @override
  ShapeBorder scale(double t) =>
      KeycapBorder(lipColor: lipColor, side: side.scale(t));

  @override
  bool operator ==(Object other) =>
      other is KeycapBorder && other.lipColor == lipColor && other.side == side;

  @override
  int get hashCode => Object.hash(lipColor, side);
}

/// A printed card with scooped corners and a fine double rule.
class MenuCardBorder extends ShapeBorder {
  const MenuCardBorder({required this.color});

  final Color color;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  Path _card(Rect rect, double scoop) {
    final radius = Radius.circular(scoop);
    Offset at(double x, double y) => Offset(x, y);
    final Rect(:left, :top, :right, :bottom) = rect;
    return Path()
      ..moveTo(left + scoop, top)
      ..lineTo(right - scoop, top)
      ..arcToPoint(at(right, top + scoop), radius: radius, clockwise: false)
      ..lineTo(right, bottom - scoop)
      ..arcToPoint(at(right - scoop, bottom), radius: radius, clockwise: false)
      ..lineTo(left + scoop, bottom)
      ..arcToPoint(at(left, bottom - scoop), radius: radius, clockwise: false)
      ..lineTo(left, top + scoop)
      ..arcToPoint(at(left + scoop, top), radius: radius, clockwise: false)
      ..close();
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      _card(rect, 9);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    Paint line(double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;
    canvas
      ..drawPath(_card(rect.deflate(0.75), 9), line(1.5))
      ..drawPath(_card(rect.deflate(4.5), 9), line(0.75));
  }

  @override
  ShapeBorder scale(double t) => this;
}

/// A row of perforations along the bottom, for app bars.
class PerforatedBorder extends ShapeBorder {
  const PerforatedBorder({required this.color});

  final Color color;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      Path()..addRect(rect);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5;
    final y = rect.bottom - 0.75;
    for (var x = rect.left + 3; x < rect.right; x += 10) {
      canvas.drawLine(Offset(x, y), Offset(x + 5, y), paint);
    }
  }

  @override
  ShapeBorder scale(double t) => this;
}
