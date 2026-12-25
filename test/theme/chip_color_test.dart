import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme/app_theme.dart';
import 'package:split_receipt/theme/build_theme.dart';

void main() {
  testWidgets('a chip fades straight to the accent color', (tester) async {
    const theme = AppTheme.lagoon;
    final key = GlobalKey();

    Widget chip({required bool selected}) => MaterialApp(
      theme: buildTheme(theme, theme.suggestedStyle, Brightness.light),
      home: Scaffold(
        body: Center(
          child: RepaintBoundary(
            key: key,
            child: FilterChip(
              label: const SizedBox(width: 40),
              selected: selected,
              onSelected: (_) {},
            ),
          ),
        ),
      ),
    );

    Future<Color> centerColor() async {
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final color = await tester.runAsync(() async {
        final image = await boundary.toImage();
        final data = await image.toByteData(
          format: ui.ImageByteFormat.rawStraightRgba,
        );
        final offset = (image.height ~/ 2 * image.width + image.width ~/ 2) * 4;
        return Color.fromARGB(
          data!.getUint8(offset + 3),
          data.getUint8(offset),
          data.getUint8(offset + 1),
          data.getUint8(offset + 2),
        );
      });
      return color!;
    }

    await tester.pumpWidget(chip(selected: false));
    await tester.pumpWidget(chip(selected: true));

    // The accent has no red in it at all, unlike the secondary color.
    for (var frame = 0; frame < 8; frame++) {
      await tester.pump(const Duration(milliseconds: 30));
      final color = await centerColor();
      if (color.a > 0.2) expect(color.r, lessThan(0.05));
    }
    await tester.pumpAndSettle();
    expect(await centerColor(), theme.light.accent);
  });
}
