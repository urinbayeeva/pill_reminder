import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final base = ThemeData.light(useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.bg0,
      colorScheme:
          ColorScheme.fromSeed(
            seedColor: AppColors.accent,
            brightness: Brightness.light,
          ).copyWith(
            surface: AppColors.bg0,
            primary: AppColors.accent,
            secondary: AppColors.blueDeep,
          ),
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      textTheme: base.textTheme.apply(
        fontFamily: AppText.family,
        bodyColor: AppColors.textHi,
        displayColor: AppColors.textHi,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.accent,
        selectionColor: Color(0x334988C4),
        selectionHandleColor: AppColors.accent,
      ),
    );
  }
}
