import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/settings/bloc.dart';
import 'package:split_receipt/blocs/settings/state.dart';
import 'package:split_receipt/router.dart';
import 'package:split_receipt/theme/build_theme.dart';

class RouterInitializer extends StatefulWidget {
  const RouterInitializer({super.key});

  @override
  State<RouterInitializer> createState() => _RouterInitializerState();
}

class _RouterInitializerState extends State<RouterInitializer> {
  final _router = createRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) => MaterialApp.router(
        title: 'Split Bills',
        theme: buildTheme(settings.theme, settings.style, Brightness.light),
        darkTheme: buildTheme(settings.theme, settings.style, Brightness.dark),
        themeMode: settings.themeMode,
        routerConfig: _router,
      ),
    );
  }
}
