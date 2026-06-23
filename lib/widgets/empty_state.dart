import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/glass_tokens.dart';
import '../icons/app_icons.dart';
import 'glass_button.dart';
import 'liquid_glass.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final AppIcon icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 36.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LiquidGlass(
              radius: GlassTokens.rLg,
              width: 96.w,
              height: 96.w,
              tintTop: 0.18,
              glow: AppColors.auroraViolet,
              child: Center(
                child: LIcon(icon, size: 42.sp, color: AppColors.textMid),
              ),
            ),
            Gap(22.h),
            Text(title, style: AppText.h2, textAlign: TextAlign.center),
            Gap(8.h),
            Text(message, style: AppText.body, textAlign: TextAlign.center),
            if (action != null) ...[Gap(24.h), action!],
          ],
        ),
      ),
    );
  }
}
