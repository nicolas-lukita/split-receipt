import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// A number field for one of the extras. Empty means that it does not apply.
class ExtraField extends StatelessWidget {
  const ExtraField({
    super.key,
    required this.label,
    required this.initialText,
    required this.hasError,
    required this.onChanged,
  });

  final String label;
  final String initialText;
  final bool hasError;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialText,
      onChanged: onChanged,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9.,]'))],
      decoration: InputDecoration(
        labelText: label,
        errorText: hasError ? 'Check this' : null,
      ),
    );
  }
}
