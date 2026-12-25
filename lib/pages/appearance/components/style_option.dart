import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/app_surface.dart';
import 'package:split_receipt/theme/app_theme.dart';
import 'package:split_receipt/theme/build_theme.dart';
import 'package:split_receipt/theme/ui_style.dart';

/// A style, drawn as a sample card in the current theme.
class StyleOption extends StatelessWidget {
  const StyleOption({
    super.key,
    required this.theme,
    required this.style,
    required this.selected,
    required this.onTap,
  });

  final AppTheme theme;
  final UiStyle style;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final data = buildTheme(theme, style, Theme.of(context).brightness);

    return Semantics(
      button: true,
      selected: selected,
      child: Theme(
        data: data,
        child: AppSurface(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(style.label, style: data.textTheme.titleLarge),
                  ),
                  Icon(
                    selected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    size: 20,
                    color: data.colorScheme.onSurface,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Expanded(
                child: Text(style.description, style: data.textTheme.bodySmall),
              ),
              if (style == theme.suggestedStyle)
                Text(
                  'Made for ${theme.label}',
                  style: data.textTheme.bodySmall!.copyWith(
                    color: data.colorScheme.secondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
