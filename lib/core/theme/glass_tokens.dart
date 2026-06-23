import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

class GlassTokens {
  GlassTokens._();

  static double get rXs => 12.r;
  static double get rSm => 14.r;
  static double get rMd => 18.r;
  static double get rLg => 22.r;
  static double get rXl => 26.r;
  static double get rPill => 100.r;

  static const double blur = 18;
  static const double blurStrong = 30;

  static const double fillBase = 0.05;
  static const double fillRaised = 0.075;
  static const double fillStrong = 0.10;

  static Color surface([double o = fillBase]) => AppColors.glassFill(o);

  static Border hairline({double o = 0.09}) =>
      Border.all(color: AppColors.strokeAt(o), width: 1);

  static List<BoxShadow> softShadow({double opacity = 0.35}) =>
      const <BoxShadow>[];
}
