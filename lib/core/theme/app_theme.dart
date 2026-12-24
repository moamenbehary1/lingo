import 'package:flutter/material.dart';
import 'app_color.dart';
import 'light_colors.dart';

abstract class AppTheme {
  static final light = _build(lightColors, Brightness.light);

  static ThemeData _build(AppColor c, Brightness brightness) => ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: c.primary,
          brightness: brightness,
        ).copyWith(
          primary: c.primary,
          onPrimary: c.onPrimary,
          surface: c.background,
          onSurface: c.text,
        ),
        scaffoldBackgroundColor: c.background,
        extensions: [c],
      );
}
