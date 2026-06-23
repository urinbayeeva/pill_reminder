import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/app_date_utils.dart';
import '../icons/app_icons.dart';
import '../models/schedule_entry.dart';
import 'glass_button.dart';
import 'glass_sheet.dart';
import 'pill_glyph.dart';

Future<void> showSlotActions(
  BuildContext context, {
  required ScheduleEntry entry,
  required Future<void> Function() onTaken,
  required Future<void> Function() onSkipped,
  Future<void> Function()? onClear,
}) {
  final pill = entry.pill;
  return showGlassSheet<void>(
    context: context,
    builder: (ctx) => GlassSheet(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              PillGlyph(colorIndex: pill.colorIndex, size: 56.w),
              Gap(14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pill.name,
                      style: AppText.h3,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Gap(3.h),
                    Text(
                      '${pill.dose} · ${AppDate.fromMinutes(entry.minutes)}',
                      style: AppText.label,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Gap(22.h),
          PrimaryButton(
            label: 'Ichdim',
            icon: AppIcon.check,
            color: AppColors.success,
            onTap: () async {
              Navigator.of(ctx).pop();
              await onTaken();
            },
          ),
          Gap(12.h),
          GlassButton(
            label: 'O\'tkazib yuboraman',
            icon: AppIcon.close,
            onTap: () async {
              Navigator.of(ctx).pop();
              await onSkipped();
            },
          ),
          if (onClear != null &&
              entry.status != SlotStatus.next &&
              entry.status != SlotStatus.upcoming) ...[
            Gap(12.h),
            GlassButton(
              label: 'Belgilashni bekor qilish',
              icon: AppIcon.repeat,
              tone: AppColors.textMid,
              onTap: () async {
                Navigator.of(ctx).pop();
                await onClear();
              },
            ),
          ],
        ],
      ),
    ),
  );
}
