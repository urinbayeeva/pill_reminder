import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../icons/app_icons.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/icon_badge.dart';
import '../../../widgets/liquid_glass.dart';

class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });
  final AppIcon icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return LiquidGlass(
      radius: GlassTokens.rLg,
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconBadge(icon: icon, color: color, size: 40.w, filled: true),
          Gap(14.h),
          Text(value, style: AppText.numLg.copyWith(fontSize: 24.sp)),
          Gap(3.h),
          Text(label, style: AppText.caption, maxLines: 2),
        ],
      ),
    );
  }
}
