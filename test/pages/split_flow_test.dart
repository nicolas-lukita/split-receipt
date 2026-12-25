import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/initializers/initializer_builder.dart';

import '../helpers/in_memory_storage.dart';

void main() {
  setUp(() => HydratedBloc.storage = InMemoryStorage());

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text));
    await tester.pumpAndSettle();
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  Future<void> addItem(WidgetTester tester, String name, String price) async {
    await tester.enterText(find.widgetWithText(TextFormField, 'Item'), name);
    await tester.enterText(find.widgetWithText(TextFormField, 'Price'), price);
    await tapText(tester, 'Add item');
  }

  testWidgets('splits a bill equally', (tester) async {
    await tester.pumpWidget(const InitializerBuilder());
    await tapText(tester, 'Split equally');
    await addItem(tester, 'Pizza', '25.01');
    await tapText(tester, 'Add people');
    await tapText(tester, 'Print receipt');

    expect(find.text(r'$12.51'), findsOneWidget);
    expect(find.text(r'$12.50'), findsOneWidget);
  });

  testWidgets('splits a bill by item', (tester) async {
    await tester.pumpWidget(const InitializerBuilder());
    await tapText(tester, 'Split by item');
    await addItem(tester, 'Pizza', '20');
    await addItem(tester, 'Beer', '6,50');
    await tapText(tester, 'Add people');
    await tapText(tester, 'Assign items');

    await tester.tap(find.text('Person 1').first);
    await tester.pumpAndSettle();
    await tapText(tester, 'Share the last item with everyone');
    await tapText(tester, 'Print receipt');

    expect(find.text(r'$23.25'), findsOneWidget);
    expect(find.text(r'$3.25'), findsWidgets);
  });

  testWidgets('does not add an item without a valid price', (tester) async {
    await tester.pumpWidget(const InitializerBuilder());
    await tapText(tester, 'Split equally');
    await addItem(tester, 'Pizza', '');

    expect(find.text('Enter an amount'), findsOneWidget);
    final next = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(next.onPressed, isNull);
  });

  testWidgets('removes an item in split by item, and undoes it', (
    tester,
  ) async {
    await tester.pumpWidget(const InitializerBuilder());
    await tapText(tester, 'Split by item');
    await addItem(tester, 'Pizza', '20');

    await tester.tap(find.byTooltip('Remove Pizza'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Remove Pizza'), findsNothing);

    await tapText(tester, 'Undo');
    expect(find.byTooltip('Remove Pizza'), findsOneWidget);
  });
}
