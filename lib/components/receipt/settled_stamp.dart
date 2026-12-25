import 'package:flutter/widgets.dart';

/// Rubber stamp for a bill that everyone has paid.
class SettledStamp extends StatelessWidget {
  const SettledStamp({super.key});

  static const _color = Color(0xD9C81E33);

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.08,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        decoration: BoxDecoration(
          border: Border.all(color: _color, width: 3),
          borderRadius: BorderRadius.circular(6),
        ),
        child: const Text(
          'SETTLED',
          style: TextStyle(
            fontFamily: 'IBMPlexMono',
            fontWeight: FontWeight.w600,
            fontSize: 30,
            height: 1.2,
            letterSpacing: 3,
            color: _color,
          ),
        ),
      ),
    );
  }
}
