import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/leader_row.dart';
import 'package:split_receipt/theme/app_tokens.dart';
import 'package:split_receipt/theme/till_borders.dart';
import 'package:split_receipt/theme/ui_style.dart';

/// The running total: a printed line, a red band in themes that print in red,
/// or the lit display of a register in the [UiStyle.keys] style.
class TotalDisplay extends StatelessWidget {
  const TotalDisplay({super.key, required this.amount});

  final String amount;

  static const _glass = Color(0xFF0D1C1A);
  static const _digits = Color(0xFF74F7D6);

  @override
  Widget build(BuildContext context) {
    final tokens = AppTokens.of(context);
    final textTheme = Theme.of(context).textTheme;

    if (tokens.style != UiStyle.keys && tokens.printsInRed) {
      final color = Theme.of(context).colorScheme.onSecondary;
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: tokens.palette.support,
          borderRadius: BorderRadius.circular(tokens.cornerRadius),
        ),
        child: LeaderRow(
          label: 'Total',
          amount: amount,
          labelStyle: textTheme.titleLarge!.copyWith(color: color),
          amountStyle: tokens.amountStyle.copyWith(
            fontSize: 24 * tokens.stock.fontScale,
            color: color,
          ),
          dotColor: color,
        ),
      );
    }

    if (tokens.style != UiStyle.keys) {
      return DecoratedBox(
        decoration: ShapeDecoration(
          shape: PerforatedBorder(color: tokens.palette.inkMuted),
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: LeaderRow(
            label: 'Total',
            amount: amount,
            labelStyle: textTheme.titleLarge,
            amountStyle: tokens.amountStyle.copyWith(
              fontSize: 22 * tokens.stock.fontScale,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: _glass,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF3B3A36), width: 3),
      ),
      child: Row(
        children: [
          Text('Total', style: textTheme.titleSmall!.copyWith(color: _digits)),
          const SizedBox(width: 12),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  amount,
                  style: const TextStyle(
                    fontFamily: 'VT323',
                    fontSize: 40,
                    height: 1.1,
                    letterSpacing: 2,
                    color: _digits,
                    shadows: [Shadow(color: _digits, blurRadius: 12)],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
