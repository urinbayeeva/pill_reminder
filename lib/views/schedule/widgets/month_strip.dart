import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../providers/schedule_provider.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/pressable.dart';

class MonthStrip extends ConsumerWidget {
  const MonthStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedDateProvider);
    final now = DateTime.now();
    return SizedBox(
      height: 38.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: 12,
        separatorBuilder: (_, _) => Gap(8.w),
        itemBuilder: (_, i) {
          final month = i + 1;
          final active = selected.month == month && selected.year == now.year;
          return Pressable(
            onTap: () {
              final lastDay = DateTime(now.year, month + 1, 0).day;
              final day = selected.day > lastDay ? lastDay : selected.day;
              ref
                  .read(selectedDateProvider.notifier)
                  .select(DateTime(now.year, month, day));
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(GlassTokens.rSm),
                color: active ? AppColors.accent : AppColors.glassFill(0.05),
              ),
              child: Text(
                AppConstants.monthsFull[i].length > 4
                    ? AppConstants.monthsFull[i].substring(0, 3)
                    : AppConstants.monthsFull[i],
                style: AppText.label.copyWith(
                  color: active ? AppColors.white : AppColors.textMid,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
