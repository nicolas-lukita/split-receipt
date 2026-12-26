import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:split_receipt/blocs/custom_split/bloc.dart';
import 'package:split_receipt/blocs/equal_split/bloc.dart';
import 'package:split_receipt/blocs/setting/bloc.dart';

class BlocInitializer extends StatefulWidget {
  const BlocInitializer({super.key, required this.child});

  final Widget child;

  @override
  State<BlocInitializer> createState() => _BlocInitializerState();
}

class _BlocInitializerState extends State<BlocInitializer> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider<EqualSplitBloc>(
        create: (context) => EqualSplitBloc(),
      ),
      BlocProvider<CustomSplitBloc>(
        create: (context) => CustomSplitBloc(),
      ),
      BlocProvider<SettingBloc>(
        create: (context) => SettingBloc(),
      ),
    ], child: widget.child);
  }
}
