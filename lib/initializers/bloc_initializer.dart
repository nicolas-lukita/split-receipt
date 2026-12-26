import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:split_receipt/blocs/history/bloc.dart';
import 'package:split_receipt/blocs/settings/bloc.dart';
import 'package:split_receipt/blocs/split/bloc.dart';

/// Provides the app-wide blocs.
class BlocInitializer extends StatelessWidget {
  const BlocInitializer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SplitBloc()),
        BlocProvider(create: (_) => HistoryBloc()),
        BlocProvider(create: (_) => SettingsBloc()),
      ],
      child: child,
    );
  }
}
