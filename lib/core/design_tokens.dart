import 'package:flutter/material.dart';

/// Every color, size and text style of the app lives in this file.
/// Widgets never use "magic numbers": they ask the tokens.
abstract final class AppColors {
  static const background = Color(0xFF05060F);
  static const cyan = Color(0xFF22D3EE);
  static const violet = Color(0xFF8B5CF6);
  static const violetLight = Color(0xFFC4B5FD);
  static const pink = Color(0xFFF472B6);
  static const glassFill = Color(0x14FFFFFF);
  static const glassFillStrong = Color(0x29FFFFFF);
  static const glassBorder = Color(0x33FFFFFF);
  static const textPrimary = Color(0xFFF8FAFC);
  static const textMuted = Color(0x99F8FAFC);
}

abstract final class AppSpacing {
  static const double small = 8;
  static const double medium = 14;
  static const double large = 24;
}

abstract final class AppRadius {
  static const double key = 30;
  static const double panel = 40;
}

abstract final class AppText {
  static const display = TextStyle(
    fontSize: 84,
    fontWeight: FontWeight.w200,
    color: AppColors.textPrimary,
    fontFeatures: [FontFeature.tabularFigures()],
  );
  static const expression = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w300,
    color: AppColors.textMuted,
  );
  static const key = TextStyle(fontSize: 30, fontWeight: FontWeight.w300);
}
