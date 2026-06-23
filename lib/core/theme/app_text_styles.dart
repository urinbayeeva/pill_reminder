import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

class AppText {
  AppText._();

  static const String family = 'Sora';

  static TextStyle _s(
    double size,
    FontWeight weight, {
    double? height,
    double? spacing,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: family,
      fontSize: size.sp,
      fontWeight: weight,
      height: height,
      letterSpacing: spacing,
      color: color ?? AppColors.textHi,
    );
  }

  static TextStyle get displayXL =>
      _s(42, FontWeight.w800, height: 1.0, spacing: -1.2);
  static TextStyle get display =>
      _s(34, FontWeight.w800, height: 1.04, spacing: -0.8);
  static TextStyle get h1 =>
      _s(26, FontWeight.w700, height: 1.1, spacing: -0.4);
  static TextStyle get h2 =>
      _s(21, FontWeight.w700, height: 1.14, spacing: -0.3);
  static TextStyle get h3 =>
      _s(18, FontWeight.w600, height: 1.18, spacing: -0.2);

  static TextStyle get title => _s(16, FontWeight.w600, height: 1.25);
  static TextStyle get body =>
      _s(15, FontWeight.w500, height: 1.4, color: AppColors.textMid);
  static TextStyle get bodyHi => _s(15, FontWeight.w500, height: 1.4);
  static TextStyle get label =>
      _s(13, FontWeight.w600, spacing: 0.1, color: AppColors.textMid);
  static TextStyle get caption =>
      _s(11.5, FontWeight.w600, spacing: 0.6, color: AppColors.textLow);
  static TextStyle get overline =>
      _s(10.5, FontWeight.w700, spacing: 1.6, color: AppColors.textLow);

  static TextStyle get numXL =>
      _s(40, FontWeight.w800, height: 1.0, spacing: -1.4);
  static TextStyle get numLg =>
      _s(28, FontWeight.w700, height: 1.0, spacing: -0.6);
  static TextStyle get numMd =>
      _s(20, FontWeight.w700, height: 1.0, spacing: -0.3);

  static TextStyle get button => _s(15, FontWeight.w700, spacing: 0.2);
}
