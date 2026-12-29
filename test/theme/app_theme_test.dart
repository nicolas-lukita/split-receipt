import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme/app_theme.dart';

/// WCAG contrast ratio between two opaque colors.
double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

void main() {
  for (final theme in AppTheme.values) {
    test('${theme.name} prints readable receipts', () {
      final stock = theme.stock;
      expect(_contrast(stock.ink, stock.paper), greaterThan(7));
      expect(_contrast(stock.inkFaded, stock.paper), greaterThan(4.5));
    });

    for (final brightness in Brightness.values) {
      test('${theme.name} ${brightness.name} has readable text', () {
        final palette = theme.palette(brightness);

        for (final behind in [palette.background, palette.surface]) {
          expect(_contrast(palette.ink, behind), greaterThan(7));
          expect(_contrast(palette.inkMuted, behind), greaterThan(4.5));
          expect(_contrast(palette.support, behind), greaterThan(4.5));
        }
        expect(_contrast(palette.onAccent, palette.accent), greaterThan(4.5));
      });
    }
  }
}
