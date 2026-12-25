import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/router.dart';
import 'package:split_receipt/theme.dart';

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
    return MaterialApp.router(
      title: 'Split Bills',
      theme: buildTheme(),
      routerConfig: _router,
    );
  }
}
