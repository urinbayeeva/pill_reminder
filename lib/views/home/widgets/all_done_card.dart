import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../icons/app_icons.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/liquid_glass.dart';

class AllDoneCard extends StatelessWidget {
  const AllDoneCard({super.key});

  @override
  Widget build(BuildContext context) {
    return LiquidGlass(
      radius: GlassTokens.rLg,
      glow: AppColors.success,
      tintTop: 0.18,
      padding: EdgeInsets.all(20.w),
      child: Row(
        children: [
          LiquidGlass(
            radius: GlassTokens.rMd,
            width: 56.w,
            height: 56.w,
            shadow: false,
            tintTop: 0.18,
            child: Center(
              child: LIcon(
                AppIcon.check,
                size: 28.sp,
                color: AppColors.success,
                stroke: 2.6,
              ),
            ),
          ),
          Gap(16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Barakalla', style: AppText.h3),
                Gap(4.h),
                Text('Bugungi barcha dorilar ichildi.', style: AppText.body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
