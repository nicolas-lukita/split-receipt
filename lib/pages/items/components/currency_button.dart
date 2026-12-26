import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/models/currency.dart';

/// Shows the currency of the bill and lets the user pick another.
class CurrencyButton extends StatelessWidget {
  const CurrencyButton({
    super.key,
    required this.currency,
    required this.onSelected,
  });

  final Currency currency;
  final ValueChanged<Currency> onSelected;

  Future<void> _pick(BuildContext context) async {
    final picked = await showModalBottomSheet<Currency>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.7,
      ),
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final option in Currency.values)
              ListTile(
                title: Text(option.label),
                subtitle: Text('${option.code}  ${option.symbol}'),
                selected: option == currency,
                selectedColor: Theme.of(context).colorScheme.onSurface,
                trailing: option == currency ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(context, option),
              ),
          ],
        ),
      ),
    );
    if (picked != null) onSelected(picked);
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => _pick(context),
      style: TextButton.styleFrom(
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(currency.code, semanticsLabel: 'Currency: ${currency.label}'),
          const Icon(Icons.expand_more, size: 20),
        ],
      ),
    );
  }
}
