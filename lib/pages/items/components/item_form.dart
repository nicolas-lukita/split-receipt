import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/models/currency.dart';

/// Adds an item, or edits [item] when one is given.
class ItemForm extends StatefulWidget {
  const ItemForm({
    super.key,
    required this.currency,
    required this.onSubmit,
    this.item,
  });

  final Currency currency;
  final BillItem? item;
  final void Function(String name, int amount) onSubmit;

  @override
  State<ItemForm> createState() => _ItemFormState();
}

class _ItemFormState extends State<ItemForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameFocus = FocusNode();
  late final _name = TextEditingController(text: widget.item?.name);
  late final _amount = TextEditingController(
    text: switch (widget.item) {
      final item? => formatEditableAmount(item.amount, widget.currency),
      null => null,
    },
  );

  @override
  void dispose() {
    _nameFocus.dispose();
    _name.dispose();
    _amount.dispose();
    super.dispose();
  }

  String? _validateAmount(String? value) {
    return parseMoney(value ?? '', widget.currency) == null
        ? 'Enter an amount'
        : null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final name = _name.text.trim();
    widget.onSubmit(
      name.isEmpty ? 'Item' : name,
      parseMoney(_amount.text, widget.currency)!,
    );

    if (widget.item != null) return;
    // Reset first, so that the cleared fields do not show an error.
    _formKey.currentState!.reset();
    _name.clear();
    _amount.clear();
    _nameFocus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: TextFormField(
                  controller: _name,
                  focusNode: _nameFocus,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(labelText: 'Item'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: _amount,
                  validator: _validateAmount,
                  keyboardType: TextInputType.numberWithOptions(
                    decimal: widget.currency.decimalDigits > 0,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
                  ],
                  onFieldSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    labelText: 'Price',
                    prefixText: '${widget.currency.symbol} ',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: _submit,
            child: Text(widget.item == null ? 'Add item' : 'Save item'),
          ),
        ],
      ),
    );
  }
}
