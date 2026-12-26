import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/blocs/history/bloc.dart';
import 'package:split_receipt/blocs/split/bloc.dart';
import 'package:split_receipt/components/app_page.dart';
import 'package:split_receipt/components/total_bar.dart';
import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/helpers/rate.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_extras.dart';
import 'package:split_receipt/pages/details/components/extra_field.dart';
import 'package:split_receipt/pages/result/result_page.dart';

/// Last step before printing. Everything here is optional.
class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  static const path = '/details';
  static final route = GoRoute(
    path: path,
    builder: (context, state) => const DetailsPage(),
  );

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late final SplitBloc _bloc = context.read();
  late final _title = TextEditingController(text: _bloc.state.title);

  /// Fields that hold something that is not a number.
  final _invalid = <AdjustmentKind>{};

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  void _change(
    AdjustmentKind kind,
    int? value,
    BillExtras Function(BillExtras extras, int value) update,
  ) {
    setState(() {
      value == null ? _invalid.add(kind) : _invalid.remove(kind);
    });
    if (value != null) {
      _bloc.add(ExtrasChanged(update(_bloc.state.extras, value)));
    }
  }

  void _print(Bill bill) {
    context.read<HistoryBloc>().add(BillSaved(bill));
    context.push(ResultPage.location(bill.id, print: true));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplitBloc, Bill>(
      builder: (context, bill) {
        final extras = bill.extras;
        final currency = bill.currency;

        Widget rateField(
          AdjustmentKind kind,
          int rate,
          BillExtras Function(BillExtras extras, int rate) update,
        ) {
          return ExtraField(
            label: '${kind.label} %',
            initialText: rate == 0 ? '' : formatRate(rate),
            hasError: _invalid.contains(kind),
            onChanged: (text) => _change(kind, parseRate(text), update),
          );
        }

        return AppPage(
          title: 'Anything to add?',
          bottom: TotalBar(
            bill: bill,
            actionLabel: 'Print receipt',
            onAction: _invalid.isEmpty ? () => _print(bill) : null,
          ),
          slivers: [
            SliverList.list(
              children: [
                const SizedBox(height: 8),
                TextField(
                  controller: _title,
                  maxLength: 40,
                  textCapitalization: TextCapitalization.words,
                  onChanged: (title) => _bloc.add(TitleChanged(title)),
                  decoration: const InputDecoration(
                    labelText: 'Name of the place',
                    counterText: '',
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    Expanded(
                      child: ExtraField(
                        label: 'Discount ${currency.symbol}',
                        initialText: extras.discount == 0
                            ? ''
                            : formatEditableAmount(extras.discount, currency),
                        hasError: _invalid.contains(AdjustmentKind.discount),
                        onChanged: (text) => _change(
                          AdjustmentKind.discount,
                          text.trim().isEmpty ? 0 : parseMoney(text, currency),
                          (extras, value) => extras.copyWith(discount: value),
                        ),
                      ),
                    ),
                    Expanded(
                      child: rateField(
                        AdjustmentKind.service,
                        extras.serviceRate,
                        (extras, rate) => extras.copyWith(serviceRate: rate),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    Expanded(
                      child: rateField(
                        AdjustmentKind.tax,
                        extras.taxRate,
                        (extras, rate) => extras.copyWith(taxRate: rate),
                      ),
                    ),
                    Expanded(
                      child: rateField(
                        AdjustmentKind.tip,
                        extras.tipRate,
                        (extras, rate) => extras.copyWith(tipRate: rate),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  bill.mode == SplitMode.byItem
                      ? 'Shared in proportion to what everyone ordered.'
                      : 'Shared equally, like the rest of the bill.',
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
