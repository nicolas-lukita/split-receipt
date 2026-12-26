import 'package:flutter/painting.dart';

/// The colors of one theme at one brightness.
class AppPalette {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.ink,
    required this.inkMuted,
    required this.outline,
    required this.accent,
    required this.onAccent,
    required this.support,
  });

  /// Behind everything.
  final Color background;

  /// Cards, fields and sheets.
  final Color surface;

  /// Text and icons.
  final Color ink;
  final Color inkMuted;

  /// Hairlines and quiet borders.
  final Color outline;

  /// Main actions and selected things.
  final Color accent;
  final Color onAccent;

  /// Second color, for small highlights. Readable as text on [surface].
  final Color support;

  static AppPalette lerp(AppPalette a, AppPalette b, double t) {
    Color mix(Color Function(AppPalette) pick) =>
        Color.lerp(pick(a), pick(b), t)!;

    return AppPalette(
      background: mix((p) => p.background),
      surface: mix((p) => p.surface),
      ink: mix((p) => p.ink),
      inkMuted: mix((p) => p.inkMuted),
      outline: mix((p) => p.outline),
      accent: mix((p) => p.accent),
      onAccent: mix((p) => p.onAccent),
      support: mix((p) => p.support),
    );
  }
}
