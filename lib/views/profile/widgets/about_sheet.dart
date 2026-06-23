import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../icons/app_icons.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/glass_sheet.dart';
import '../../../widgets/liquid_glass.dart';

Future<void> showAboutSheet(BuildContext context) {
  return showGlassSheet<void>(
    context: context,
    builder: (ctx) => GlassSheet(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          LiquidGlass(
            radius: GlassTokens.rLg,
            width: 76.w,
            height: 76.w,
            glow: AppColors.auroraTeal,
            child: Center(
              child: LIcon(
                AppIcon.capsule,
                size: 36.sp,
                color: AppColors.auroraTeal,
              ),
            ),
          ),
          Gap(16.h),
          Text('Pillab', style: AppText.h1),
          Gap(4.h),
          Text('Dori eslatuvchi · 1.0.0', style: AppText.label),
          Gap(14.h),
          Text(
            'Salomatligingiz uchun ishlangan offline dori eslatuvchi. '
            'Barcha maʼlumotlar faqat shu qurilmada saqlanadi.',
            style: AppText.body,
            textAlign: TextAlign.center,
          ),
          Gap(22.h),
          PrimaryButton(label: 'Yopish', onTap: () => Navigator.of(ctx).pop()),
        ],
      ),
    ),
  );
}
