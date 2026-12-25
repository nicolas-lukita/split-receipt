import 'package:material_ui/material_ui.dart';

/// The person's initials in a circle.
class PersonAvatar extends StatelessWidget {
  const PersonAvatar({super.key, required this.name, this.size = 40});

  final String name;
  final double size;

  /// First letters of the first two words: "Person 2" gives "P2".
  static String initialsOf(String name) {
    return name
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .take(2)
        .map((word) => word.characters.first.toUpperCase())
        .join();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ExcludeSemantics(
      child: CircleAvatar(
        radius: size / 2,
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        child: Text(
          initialsOf(name),
          textScaler: TextScaler.noScaling,
          style: TextStyle(fontSize: size * 0.36, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
