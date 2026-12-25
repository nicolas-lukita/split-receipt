import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/settings/bloc.dart';
import 'package:split_receipt/initializers/initializer_builder.dart';
import 'package:split_receipt/pages/home/home_page.dart';
import 'package:split_receipt/theme/app_theme.dart';
import 'package:split_receipt/theme/ui_style.dart';

import '../helpers/in_memory_storage.dart';

void main() {
  setUp(() => HydratedBloc.storage = InMemoryStorage());

  testWidgets('selecting a theme and a style restyles the app', (tester) async {
    await tester.pumpWidget(const InitializerBuilder());
    final bloc = tester.element(find.byType(HomePage)).read<SettingsBloc>();
    await tester.tap(find.byTooltip('Appearance'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Night market'));
    await tester.pumpAndSettle();
    expect(bloc.state.theme, AppTheme.nightMarket);

    await tester.scrollUntilVisible(
      find.text('Block'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Block'));
    await tester.pumpAndSettle();
    expect(bloc.state.style, UiStyle.block);
    expect(
      Theme.of(tester.element(find.text('Block'))).brightness,
      Brightness.light,
    );
  });
}
