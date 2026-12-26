import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/settings/bloc.dart';
import 'package:split_receipt/blocs/settings/state.dart';
import 'package:split_receipt/components/app_page.dart';
import 'package:split_receipt/pages/appearance/components/style_option.dart';
import 'package:split_receipt/pages/appearance/components/theme_option.dart';
import 'package:split_receipt/theme/app_theme.dart';
import 'package:split_receipt/theme/ui_style.dart';

/// Lets the user combine any theme with any style. A choice applies to the
/// whole app at once, so this page doubles as the preview.
class AppearancePage extends StatelessWidget {
  const AppearancePage({super.key});

  static const path = '/appearance';
  static final route = GoRoute(
    path: path,
    builder: (context, state) => const AppearancePage(),
  );

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SettingsBloc>();
    final textTheme = Theme.of(context).textTheme;

    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 12),
      child: Text(text, style: textTheme.titleLarge),
    );

    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) => AppPage(
        title: 'Appearance',
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                expandedInsets: EdgeInsets.zero,
                segments: const [
                  ButtonSegment(value: ThemeMode.system, label: Text('Auto')),
                  ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                  ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                ],
                selected: {settings.themeMode},
                onSelectionChanged: (selection) =>
                    bloc.add(ThemeModeSelected(selection.single)),
              ),
            ),
          ),
          SliverToBoxAdapter(child: heading('Theme')),
          SliverList.separated(
            itemCount: AppTheme.values.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final theme = AppTheme.values[index];
              return ThemeOption(
                theme: theme,
                selected: theme == settings.theme,
                onTap: () => bloc.add(ThemeSelected(theme)),
              );
            },
          ),
          SliverToBoxAdapter(child: heading('Style')),
          SliverGrid.builder(
            itemCount: UiStyle.values.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              mainAxisExtent: MediaQuery.textScalerOf(context).scale(112) + 32,
            ),
            itemBuilder: (context, index) {
              final style = UiStyle.values[index];
              return StyleOption(
                theme: settings.theme,
                style: style,
                selected: style == settings.style,
                onTap: () => bloc.add(StyleSelected(style)),
              );
            },
          ),
        ],
      ),
    );
  }
}
