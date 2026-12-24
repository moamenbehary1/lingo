import 'package:flutter/material.dart';

class AppColor extends ThemeExtension<AppColor> {
  const AppColor({
    required this.primary,
    required this.onPrimary,
    required this.primarySoft,
    required this.background,
    required this.card,
    required this.text,
    required this.textSecondary,
    required this.border,
  });

  final Color primary;
  final Color onPrimary;
  final Color primarySoft;
  final Color background;
  final Color card;
  final Color text;
  final Color textSecondary;
  final Color border;

  static AppColor of(BuildContext context) =>
      Theme.of(context).extension<AppColor>()!;

  @override
  AppColor copyWith({Color? primary, Color? onPrimary, Color? primarySoft, Color? background, Color? card, Color? text, Color? textSecondary, Color? border}) => AppColor(
        primary: primary ?? this.primary,
        onPrimary: onPrimary ?? this.onPrimary,
        primarySoft: primarySoft ?? this.primarySoft,
        background: background ?? this.background,
        card: card ?? this.card,
        text: text ?? this.text,
        textSecondary: textSecondary ?? this.textSecondary,
        border: border ?? this.border,
      );

  @override
  AppColor lerp(AppColor? other, double t) {
    if (other == null) return this;
    return AppColor(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
      text: Color.lerp(text, other.text, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      border: Color.lerp(border, other.border, t)!,
    );
  }
}
