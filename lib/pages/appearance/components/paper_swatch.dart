import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme/app_theme.dart';
import 'package:split_receipt/theme/till_borders.dart';

/// A tiny receipt on the paper of [theme].
class PaperSwatch extends StatelessWidget {
  const PaperSwatch({super.key, required this.theme});

  final AppTheme theme;

  static const _total = Color(0xFFC81E33);

  @override
  Widget build(BuildContext context) {
    final stock = theme.stock;

    Widget line(double width, Color color, [double height = 3]) => Container(
      width: width,
      height: height,
      margin: const EdgeInsets.only(bottom: 5),
      color: color,
    );
    Widget row() => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [line(16, stock.inkFaded), line(8, stock.inkFaded)],
    );

    return Transform.rotate(
      angle: 0.07,
      child: Container(
        width: 48,
        padding: const EdgeInsets.fromLTRB(7, 8, 7, 7),
        decoration: ShapeDecoration(
          color: stock.paper,
          shape: const TearOffBorder(),
          shadows: const [
            BoxShadow(
              color: Color(0x40000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [line(20, stock.ink, 5), row(), row(), line(34, _total, 6)],
        ),
      ),
    );
  }
}
