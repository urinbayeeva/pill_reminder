import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../core/utils/app_date_utils.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/pressable.dart';

class DayCell extends StatelessWidget {
  const DayCell({
    super.key,
    required this.day,
    required this.selected,
    required this.isToday,
    required this.dots,
    required this.onTap,
  });
  final DateTime day;
  final bool selected;
  final bool isToday;
  final List<Color> dots;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      scale: 0.92,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 58.w,
        padding: EdgeInsets.symmetric(vertical: 9.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(GlassTokens.rMd),
          color: selected ? AppColors.accent : AppColors.glassFill(0.05),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 7.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (final c in dots)
                    Container(
                      width: 5.w,
                      height: 5.w,
                      margin: EdgeInsets.symmetric(horizontal: 1.2.w),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: selected ? AppColors.white : c,
                      ),
                    ),
                ],
              ),
            ),
            Gap(6.h),
            Text(
              '${day.day}'.padLeft(2, '0'),
              style: AppText.numMd.copyWith(
                fontSize: 19.sp,
                color: selected ? AppColors.white : AppColors.textHi,
              ),
            ),
            Gap(3.h),
            Text(
              AppDate.weekdayShort(day),
              style: AppText.caption.copyWith(
                color: selected
                    ? AppColors.white
                    : (isToday ? AppColors.accent : AppColors.textLow),
                fontWeight: isToday ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
