import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme/app_tokens.dart';
import 'package:split_receipt/theme/ui_style.dart';

/// The container that groups related content, drawn in the current [UiStyle].
class AppSurface extends StatelessWidget {
  const AppSurface({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final tokens = AppTokens.of(context);

    return DecoratedBox(
      decoration: ShapeDecoration(
        shape: tokens.surfaceShape,
        color: tokens.surfaceColor,
        shadows: tokens.surfaceShadows,
      ),
      child: Material(
        type: MaterialType.transparency,
        // Border has no inner path to clip to; a ruled row is a plain
        // rectangle anyway.
        shape: tokens.style == UiStyle.ledger ? null : tokens.surfaceShape,
        clipBehavior: tokens.style == UiStyle.ledger
            ? Clip.none
            : Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: padding.add(tokens.surfaceInsets),
            child: child,
          ),
        ),
      ),
    );
  }
}
