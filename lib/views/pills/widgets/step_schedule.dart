import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../core/utils/app_date_utils.dart';
import '../../../icons/app_icons.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/liquid_glass.dart';
import '../../../widgets/pressable.dart';
import '../../../widgets/select_chip.dart';

class StepSchedule extends StatelessWidget {
  const StepSchedule({
    super.key,
    required this.frequency,
    required this.customDays,
    required this.times,
    required this.colorIndex,
    required this.onFrequency,
    required this.onToggleDay,
    required this.onToggleTime,
    required this.onAddTime,
  });

  final String frequency;
  final Set<int> customDays;
  final Set<int> times;
  final int colorIndex;
  final ValueChanged<String> onFrequency;
  final ValueChanged<int> onToggleDay;
  final ValueChanged<int> onToggleTime;
  final VoidCallback onAddTime;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.pill(colorIndex);
    final sorted = times.toList()..sort();
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Text('Qabul chastotasi', style: AppText.label),
        Gap(12.h),
        Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: AppConstants.freqLabels.entries.map((e) {
            return SelectChip(
              label: e.value,
              selected: frequency == e.key,
              accent: accent,
              onTap: () => onFrequency(e.key),
            );
          }).toList(),
        ),
        if (frequency == AppConstants.freqCustom) ...[
          Gap(18.h),
          Text('Hafta kunlari', style: AppText.label),
          Gap(12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: List.generate(7, (i) {
              final day = i + 1;
              return SelectChip(
                label: AppConstants.weekdayShort[i],
                selected: customDays.contains(day),
                accent: accent,
                onTap: () => onToggleDay(day),
              );
            }),
          ),
        ],
        Gap(22.h),
        Row(
          children: [
            Text('Vaqtlar', style: AppText.label),
            const Spacer(),
            Pressable(
              onTap: onAddTime,
              child: Row(
                children: [
                  LIcon(AppIcon.plus, size: 15.sp, color: accent),
                  Gap(5.w),
                  Text(
                    'Vaqt qo\'shish',
                    style: AppText.label.copyWith(color: accent),
                  ),
                ],
              ),
            ),
          ],
        ),
        Gap(12.h),
        Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: AppConstants.timePresets.entries.map((e) {
            final selected = times.contains(e.value);
            return SelectChip(
              label: '${e.key} · ${AppDate.fromMinutes(e.value)}',
              selected: selected,
              accent: accent,
              onTap: () => onToggleTime(e.value),
            );
          }).toList(),
        ),
        if (sorted.isNotEmpty) ...[
          Gap(16.h),
          LiquidGlass(
            radius: GlassTokens.rMd,
            padding: EdgeInsets.all(14.w),
            child: Wrap(
              spacing: 10.w,
              runSpacing: 10.h,
              children: sorted.map((m) {
                return Pressable(
                  onTap: () => onToggleTime(m),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(GlassTokens.rXs),
                      color: accent,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        LIcon(
                          AppIcon.clock,
                          size: 14.sp,
                          color: AppColors.white,
                        ),
                        Gap(7.w),
                        Text(
                          AppDate.fromMinutes(m),
                          style: AppText.label.copyWith(color: AppColors.white),
                        ),
                        Gap(7.w),
                        LIcon(
                          AppIcon.close,
                          size: 13.sp,
                          color: AppColors.white,
                          stroke: 2.4,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ],
    );
  }
}
