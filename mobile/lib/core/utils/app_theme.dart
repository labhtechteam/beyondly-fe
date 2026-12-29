import 'package:flutter/material.dart';

class AppTheme {
  static const primary = Color(0xFFA663FF);

  static ThemeData get dark => _build(Brightness.dark, Colors.black);
  static ThemeData get light => _build(Brightness.light, Colors.white);

  static ThemeData _build(Brightness b, Color bg) => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: b)
            .copyWith(primary: primary, surface: bg),
        scaffoldBackgroundColor: bg,
      );
}
