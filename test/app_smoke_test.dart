import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:split_receipt/initializers/initializer_builder.dart';

import 'helpers/in_memory_storage.dart';

void main() {
  setUp(() => HydratedBloc.storage = InMemoryStorage());

  testWidgets('starts on the home page with both split modes', (tester) async {
    await tester.pumpWidget(const InitializerBuilder());
    await tester.pumpAndSettle();

    expect(find.text('Split equally'), findsOneWidget);
    expect(find.text('Split by item'), findsOneWidget);
  });
}
