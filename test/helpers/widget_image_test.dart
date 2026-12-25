import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:split_receipt/helpers/widget_image.dart';

void main() {
  testWidgets('capturePng adds the margin on every side', (tester) async {
    final key = GlobalKey();
    await tester.pumpWidget(
      Center(
        child: RepaintBoundary(
          key: key,
          child: const SizedBox(width: 100, height: 50),
        ),
      ),
    );

    await tester.runAsync(() async {
      final png = await capturePng(
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary,
        background: const Color(0xFFFFFFFF),
        margin: 10,
        pixelRatio: 2,
      );
      final codec = await ui.instantiateImageCodec(png);
      final image = (await codec.getNextFrame()).image;
      expect((image.width, image.height), (240, 140));
    });
  });
}
