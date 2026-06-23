import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../core/utils/app_date_utils.dart';
import '../../../icons/app_icons.dart';
import '../../../models/pill.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/liquid_glass.dart';
import '../../../widgets/pill_glyph.dart';

class PillListCard extends StatelessWidget {
  const PillListCard({super.key, required this.pill, required this.onTap});
  final Pill pill;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final times = pill.sortedMinutes;
    final timeText = times.isEmpty
        ? '—'
        : times.take(3).map(AppDate.fromMinutes).join(' · ') +
              (times.length > 3 ? ' +${times.length - 3}' : '');

    return LiquidGlass(
      radius: GlassTokens.rLg,
      onTap: onTap,
      padding: EdgeInsets.all(16.w),
      child: Row(
        children: [
          Opacity(
            opacity: pill.isActive ? 1 : 0.5,
            child: PillGlyph(colorIndex: pill.colorIndex, size: 54.w),
          ),
          Gap(15.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        pill.name,
                        style: AppText.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Gap(8.w),
                    if (!pill.isActive)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 3.h,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(GlassTokens.rXs),
                          color: AppColors.glassFill(0.08),
                        ),
                        child: Text('Pauza', style: AppText.caption),
                      ),
                  ],
                ),
                Gap(5.h),
                Row(
                  children: [
                    LIcon(
                      AppIcon.clock,
                      size: 13.sp,
                      color: AppColors.textLow,
                      stroke: 2.2,
                    ),
                    Gap(6.w),
                    Expanded(
                      child: Text(
                        '${pill.dose} · $timeText',
                        style: AppText.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                Gap(4.h),
                Text(_frequencyText(pill), style: AppText.caption),
              ],
            ),
          ),
          Gap(8.w),
          LIcon(AppIcon.chevronRight, size: 18.sp, color: AppColors.textLow),
        ],
      ),
    );
  }

  String _frequencyText(Pill pill) {
    if (pill.frequency != AppConstants.freqCustom) return pill.frequencyLabel;
    final names = (pill.customDays.toList()..sort())
        .map((d) => AppConstants.weekdayShort[d - 1])
        .join(', ');
    return names.isEmpty ? 'Maxsus kunlar' : names;
  }
}
