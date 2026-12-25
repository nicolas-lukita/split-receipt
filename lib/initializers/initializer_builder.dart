import 'package:flutter/widgets.dart';
import 'package:split_receipt/initializers/bloc_initializer.dart';
import 'package:split_receipt/initializers/router_initializer.dart';

/// Chains everything that has to wrap the app, outermost first.
class InitializerBuilder extends StatelessWidget {
  const InitializerBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return const BlocInitializer(child: RouterInitializer());
  }
}
