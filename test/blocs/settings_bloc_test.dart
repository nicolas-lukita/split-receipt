import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/settings/bloc.dart';
import 'package:split_receipt/blocs/settings/state.dart';
import 'package:split_receipt/theme/app_theme.dart';
import 'package:split_receipt/theme/ui_style.dart';

import '../helpers/in_memory_storage.dart';

void main() {
  setUp(() => HydratedBloc.storage = InMemoryStorage());

  blocTest<SettingsBloc, SettingsState>(
    'a theme brings its suggested style, which can then be changed',
    build: SettingsBloc.new,
    act: (bloc) => bloc
      ..add(const ThemeSelected(AppTheme.takeAway))
      ..add(const StyleSelected(UiStyle.ledger)),
    expect: () => const [
      SettingsState(theme: AppTheme.takeAway, style: UiStyle.stamp),
      SettingsState(theme: AppTheme.takeAway, style: UiStyle.ledger),
    ],
  );

  test('restores the appearance after a restart', () async {
    final first = SettingsBloc()
      ..add(const ThemeSelected(AppTheme.register))
      ..add(const ThemeModeSelected(ThemeMode.dark));
    await pumpEventQueue();
    await first.close();

    expect(SettingsBloc().state, first.state);
  });

  test('falls back to the default for a theme that no longer exists', () {
    final json = const SettingsState().toJson()..['theme'] = 'gone';
    expect(SettingsState.fromJson(json).theme, AppTheme.thermal);
  });
}
