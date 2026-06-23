import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';

class ActiveChip extends StatelessWidget {
  const ActiveChip({super.key, required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.success : AppColors.textLow;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 7.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(GlassTokens.rXs),
        color: color,
      ),
      child: Text(
        active ? 'Faol' : 'To\'xtatilgan',
        style: AppText.caption.copyWith(color: AppColors.white),
      ),
    );
  }
}
