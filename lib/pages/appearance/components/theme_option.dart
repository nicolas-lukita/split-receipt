import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme/app_theme.dart';
import 'package:split_receipt/theme/build_theme.dart';

/// A theme, drawn in its own colors and type.
class ThemeOption extends StatelessWidget {
  const ThemeOption({
    super.key,
    required this.theme,
    required this.selected,
    required this.onTap,
  });

  final AppTheme theme;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final palette = theme.palette(brightness);
    final textTheme = buildTheme(
      theme,
      theme.suggestedStyle,
      brightness,
    ).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: palette.background,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: selected ? palette.ink : palette.outline,
            width: selected ? 2.5 : 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(theme.label, style: textTheme.headlineSmall),
                      const SizedBox(height: 2),
                      Text(theme.description, style: textTheme.bodySmall),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                for (final color in [
                  palette.surface,
                  palette.accent,
                  palette.support,
                ])
                  Align(
                    widthFactor: 0.7,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(color: palette.background, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
