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
    await tapText(tester, 'Add details');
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
    await tapText(tester, 'Add details');
    await tapText(tester, 'Print receipt');

    expect(find.text(r'$23.25'), findsOneWidget);
    expect(find.text(r'$3.25'), findsWidgets);
  });

  testWidgets('adds tax and prints the bill name', (tester) async {
    await tester.pumpWidget(const InitializerBuilder());
    await tapText(tester, 'Split equally');
    await addItem(tester, 'Pizza', '20');
    await tapText(tester, 'Add people');
    await tapText(tester, 'Add details');

    await tester.enterText(find.byType(TextField).first, 'Luigi');
    final tax = find.widgetWithText(TextFormField, 'Tax %');
    await tester.enterText(tax, '1.2.3');
    await tester.pump();
    expect(find.text('Check this'), findsOneWidget);
    await tester.enterText(tax, '10');
    await tapText(tester, 'Print receipt');

    expect(find.text('LUIGI'), findsOneWidget);
    expect(find.text('Tax 10%'), findsOneWidget);
    expect(find.text(r'$11.00'), findsNWidgets(2));
  });

  testWidgets('keeps the receipt and tracks who has paid', (tester) async {
    await tester.pumpWidget(const InitializerBuilder());
    await tapText(tester, 'Split equally');
    await addItem(tester, 'Pizza', '20');
    await tapText(tester, 'Add people');
    await tapText(tester, 'Add details');
    await tapText(tester, 'Print receipt');
    await tapText(tester, 'Done');

    expect(find.text('0 of 2 paid'), findsOneWidget);
    await tapText(tester, 'Pizza');
    await tapText(tester, 'Who paid?');
    await tapText(tester, 'Person 1');
    await tapText(tester, 'Person 2');
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    expect(find.text('SETTLED'), findsOneWidget);
    await tapText(tester, 'Done');
    expect(find.text('Settled'), findsOneWidget);

    await tapText(tester, 'See all');
    await tester.drag(find.text('Pizza'), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.text('Pizza'), findsNothing);
    await tapText(tester, 'Undo');
    expect(find.text('Pizza'), findsOneWidget);
    expect(find.text('Settled'), findsOneWidget);
  });

  testWidgets('starts a new bill with the same people', (tester) async {
    await tester.pumpWidget(const InitializerBuilder());
    await tapText(tester, 'Split equally');
    await addItem(tester, 'Pizza', '20');
    await tapText(tester, 'Add people');
    await tester.enterText(find.byType(TextField).first, 'Maya');
    await tapText(tester, 'Add details');
    await tapText(tester, 'Print receipt');
    await tester.tap(find.byTooltip('New bill with these people'));
    await tester.pumpAndSettle();

    await addItem(tester, 'Coffee', '5');
    await tapText(tester, 'Add people');
    expect(find.text('Maya'), findsOneWidget);
  });

  testWidgets('offers to continue an unfinished bill', (tester) async {
    await tester.pumpWidget(const InitializerBuilder());
    await tapText(tester, 'Split by item');
    await addItem(tester, 'Pizza', '20');
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tapText(tester, 'Continue with Pizza');
    expect(find.byTooltip('Remove Pizza'), findsOneWidget);
  });

  testWidgets('the edit sheet fits its content below the status bar', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(1206, 2622)
      ..devicePixelRatio = 3
      ..padding = const FakeViewPadding(top: 186, bottom: 102)
      ..viewPadding = const FakeViewPadding(top: 186, bottom: 102);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const InitializerBuilder());
    await tapText(tester, 'Split equally');
    await addItem(tester, 'Pizza', '20');
    await tapText(tester, 'Pizza');
    expect(find.text('Save item'), findsOneWidget);
    expect(tester.getSize(find.byType(BottomSheet)).height, lessThan(300));

    // With the keyboard open, the form moves up but stays on the screen.
    tester.view.viewInsets = const FakeViewPadding(bottom: 1000);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(BottomSheet)).dy, greaterThan(62));
    expect(
      tester.getBottomLeft(find.text('Save item')).dy,
      lessThan((2622 - 1000) / 3),
    );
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
