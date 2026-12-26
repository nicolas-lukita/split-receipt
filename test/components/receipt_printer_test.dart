import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/receipt/receipt_printer.dart';

void main() {
  Widget app({
    required double receiptHeight,
    bool reduceMotion = false,
    VoidCallback? onPrinted,
  }) {
    return MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: reduceMotion),
        child: Scaffold(
          body: ReceiptPrinter(
            lineCount: 20,
            onPrinted: onPrinted,
            receipt: SizedBox(
              height: receiptHeight,
              width: 300,
              child: const Align(
                alignment: Alignment.topCenter,
                child: Text('First line'),
              ),
            ),
            bottom: const Text('Done'),
          ),
        ),
      ),
    );
  }

  testWidgets('shows the bottom bar only after the paper is torn off', (
    tester,
  ) async {
    var printed = 0;
    await tester.pumpWidget(
      app(receiptHeight: 300, onPrinted: () => printed++),
    );
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('Done'), findsNothing);
    expect(printed, 0);

    await tester.pumpAndSettle();
    expect(find.text('Done'), findsOneWidget);
    expect(printed, 1);
  });

  testWidgets('a tap skips the animation', (tester) async {
    var printed = 0;
    await tester.pumpWidget(
      app(receiptHeight: 300, onPrinted: () => printed++),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tapAt(const Offset(200, 200));
    await tester.pump();
    expect(find.text('Done'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(printed, 1);
  });

  testWidgets('prints at once when motion is reduced', (tester) async {
    await tester.pumpWidget(app(receiptHeight: 300, reduceMotion: true));
    expect(find.text('Done'), findsOneWidget);
    await tester.pumpAndSettle();
  });

  testWidgets('a long receipt ends up scrolled to its first line', (
    tester,
  ) async {
    await tester.pumpWidget(app(receiptHeight: 3000));
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.text('First line')).dy,
      inInclusiveRange(0, 100),
    );
  });

  testWidgets('can be closed while printing', (tester) async {
    await tester.pumpWidget(app(receiptHeight: 300));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
