import 'package:material_ui/material_ui.dart';

class TextStyles {
  static const TextStyle heading01 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 40,
  );

  static const TextStyle heading02 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 32,
  );

  static const TextStyle heading03 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 24,
  );

  static const TextStyle heading04 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 20,
  );

  static const TextStyle title01 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 16,
  );

  static const TextStyle title02 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
  );

  static const TextStyle title03 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 12,
  );

  static const TextStyle title04 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 10,
  );

  static const TextStyle body01 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 16,
  );

  static const TextStyle body02 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14,
  );

  static const TextStyle body03 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 12,
  );

  static const TextStyle body04 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 10,
  );

  static const TextStyle metric01 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 32,
  );

  static const TextStyle metric02 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 24,
  );

  static const TextStyle metric03 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 20,
  );

  static const TextStyle label = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 8,
  );

  static const TextStyle caption = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 8,
  );
}

extension ThemeDataExtension on BuildContext {
  get themeData {
    return ThemeData(
        elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(4))),
                minimumSize: const Size.fromHeight(46),
                foregroundColor: Colors.white,
                backgroundColor: Colors.black,
                disabledBackgroundColor: Colors.grey,
                disabledForegroundColor: Colors.white,
                shadowColor: Colors.transparent,
                splashFactory: NoSplash.splashFactory)),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(46),
            splashFactory: NoSplash.splashFactory,
            textStyle: TextStyles.title02,
            side: BorderSide(color: Colors.black),
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(4))),
          ),
        ));
  }
}
