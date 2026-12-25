import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';

/// Renders [boundary] to a PNG with [margin] of [background] around it.
Future<Uint8List> capturePng(
  RenderRepaintBoundary boundary, {
  required Color background,
  double margin = 24,
  double pixelRatio = 3,
}) async {
  final content = await boundary.toImage(pixelRatio: pixelRatio);
  final inset = margin * pixelRatio;
  final width = content.width + inset * 2;
  final height = content.height + inset * 2;

  final recorder = ui.PictureRecorder();
  Canvas(recorder)
    ..drawRect(Rect.fromLTWH(0, 0, width, height), Paint()..color = background)
    ..drawImage(content, Offset(inset, inset), Paint());
  final picture = recorder.endRecording();
  final image = await picture.toImage(width.round(), height.round());

  try {
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  } finally {
    content.dispose();
    picture.dispose();
    image.dispose();
  }
}
