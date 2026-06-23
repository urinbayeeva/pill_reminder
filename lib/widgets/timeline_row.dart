import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/glass_tokens.dart';
import '../core/utils/app_date_utils.dart';
import '../icons/app_icons.dart';
import '../models/schedule_entry.dart';
import 'glass_button.dart';
import 'pressable.dart';

class TimelineRow extends StatelessWidget {
  const TimelineRow({super.key, required this.entry, this.onTap});

  final ScheduleEntry entry;
  final VoidCallback? onTap;

  String _periodShort(int m) {
    final h = m ~/ 60;
    if (h < 5) return 'Tun';
    if (h < 12) return 'Erta';
    if (h < 17) return 'Kun';
    if (h < 21) return 'Kech';
    return 'Tun';
  }

  @override
  Widget build(BuildContext context) {
    final done =
        entry.status == SlotStatus.taken || entry.status == SlotStatus.skipped;
    final isNext = entry.status == SlotStatus.next;
    final ci = entry.pill.colorIndex;
    final ink = AppColors.pill(ci);
    final card = AppColors.pillCardOf(ci);
    final start = entry.minutes;
    final end = (start + 30) % (24 * 60);

    return Pressable(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 15.h),
            child: SizedBox(
              width: 56.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppDate.fromMinutes(start),
                    style: AppText.title.copyWith(fontSize: 15.sp),
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.visible,
                  ),
                  Text(_periodShort(start), style: AppText.caption),
                ],
              ),
            ),
          ),
          Gap(10.w),
          Expanded(
            child: Opacity(
              opacity: done ? 0.55 : 1,
              child: Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: card,
                  borderRadius: BorderRadius.circular(GlassTokens.rMd),
                  border: isNext ? Border.all(color: ink, width: 1.6) : null,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46.w,
                      height: 46.w,
                      decoration: BoxDecoration(
                        color: ink,
                        borderRadius: BorderRadius.circular(GlassTokens.rXs),
                      ),
                      child: Center(
                        child: LIcon(
                          medIconFor(ci),
                          size: 22.sp,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    Gap(12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.pill.name,
                            style: AppText.title.copyWith(
                              decoration: done
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              decorationColor: AppColors.textMid,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Gap(2.h),
                          Text(
                            entry.pill.dose,
                            style: AppText.caption,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Gap(7.h),
                          Row(
                            children: [
                              LIcon(
                                AppIcon.clock,
                                size: 12.sp,
                                color: ink,
                                stroke: 2.2,
                              ),
                              Gap(5.w),
                              Text(
                                '${AppDate.fromMinutes(start)} - ${AppDate.fromMinutes(end)}',
                                style: AppText.caption,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
