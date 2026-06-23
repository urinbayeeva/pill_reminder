import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../core/utils/app_date_utils.dart';
import '../../../icons/app_icons.dart';
import '../../../models/schedule_entry.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/liquid_glass.dart';
import '../../../widgets/pill_glyph.dart';

class NextPillCard extends StatelessWidget {
  const NextPillCard({super.key, required this.entry, required this.onOpen});
  final ScheduleEntry entry;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.pill(entry.pill.colorIndex);
    return LiquidGlass(
      radius: GlassTokens.rLg,
      glow: color,
      tintTop: 0.20,
      strokeOpacity: 0.26,
      padding: EdgeInsets.all(18.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('KEYINGI DORI', style: AppText.overline),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(GlassTokens.rXs),
                  color: AppColors.pillCardOf(entry.pill.colorIndex),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    LIcon(
                      AppIcon.clock,
                      size: 12.sp,
                      color: color,
                      stroke: 2.4,
                    ),
                    Gap(5.w),
                    Text(
                      AppDate.relative(entry.scheduledAt),
                      style: AppText.caption.copyWith(color: color),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Gap(16.h),
          Row(
            children: [
              PillGlyph(colorIndex: entry.pill.colorIndex, size: 56.w),
              Gap(14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.pill.name,
                      style: AppText.h2,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Gap(3.h),
                    Text(
                      '${entry.pill.dose} · ${AppDate.fromMinutes(entry.minutes)}',
                      style: AppText.label,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Gap(18.h),
          Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  label: 'Ichdim',
                  icon: AppIcon.check,
                  height: 50.h,
                  color: AppColors.success,
                  onTap: onOpen,
                ),
              ),
              Gap(12.w),
              Expanded(
                child: GlassButton(
                  label: 'Boshqa',
                  height: 50.h,
                  onTap: onOpen,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
