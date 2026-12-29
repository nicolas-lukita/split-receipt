import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/receipt/receipt.dart';
import 'package:split_receipt/main.dart' as app;

/// Goes through the whole app on a real device or simulator, with the real
/// storage and the full printing animation:
///
///     flutter test integration_test -d <device>
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('restyles the app, splits a bill and settles it', (tester) async {
    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    Future<void> addItem(String name, String price) async {
      await tester.enterText(find.widgetWithText(TextFormField, 'Item'), name);
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Price'),
        price,
      );
      await tap(find.text('Add item'));
    }

    await app.main();
    await tester.pumpAndSettle();

    await tap(find.byTooltip('Appearance'));
    await tap(find.text('Cash register'));
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tap(find.text('Split by item'));
    await addItem('Margherita pizza', '18.50');
    await addItem('House red, bottle', '39,00');
    await tap(find.text('Add people'));
    await tester.enterText(find.byType(TextField).first, 'Maya');
    await tap(find.text('Assign items'));
    await tap(find.text('Maya').first);
    await tap(find.text('Share the last item with everyone'));
    await tap(find.text('Add details'));

    await tester.enterText(find.byType(TextField).first, 'Trattoria da Enzo');
    await tester.enterText(find.widgetWithText(TextFormField, 'Tip %'), '10');
    await SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
    await tap(find.text('Print receipt'));

    expect(find.byType(Receipt), findsOneWidget);
    expect(find.text(r'$63.25'), findsOneWidget);
    expect(find.text(r'$41.80'), findsOneWidget);
    expect(find.text(r'$21.45'), findsOneWidget);

    await tap(find.text('Who paid?'));
    await tap(find.widgetWithText(CheckboxListTile, 'Maya'));
    await tap(find.widgetWithText(CheckboxListTile, 'Person 2'));
    await tester.tapAt(const Offset(20, 80));
    await tester.pumpAndSettle();
    expect(find.text('SETTLED'), findsOneWidget);

    await tap(find.text('Done'));
    expect(find.text('Trattoria da Enzo'), findsWidgets);
  });
}
