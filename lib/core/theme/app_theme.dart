import 'package:flutter/material.dart';
import 'app_color.dart';

abstract class AppTheme {
  static final light = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.primary,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColor.primary,
      onPrimary: AppColor.onPrimary,
      surface: AppColor.background,
      onSurface: AppColor.text,
    ),
    scaffoldBackgroundColor: AppColor.background,
  );
}
