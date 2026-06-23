import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/glass_tokens.dart';
import '../icons/app_icons.dart';
import '../models/schedule_entry.dart';

class SlotVisual {
  const SlotVisual(this.color, this.label, this.icon);
  final Color color;
  final String label;
  final AppIcon icon;

  static const Color _gray = Color(0xFF7C8AA0);

  static SlotVisual of(SlotStatus s) => switch (s) {
    SlotStatus.taken => const SlotVisual(
      AppColors.blueDeep,
      'Ichildi',
      AppIcon.check,
    ),
    SlotStatus.skipped => const SlotVisual(_gray, 'O\'tkazildi', AppIcon.close),
    SlotStatus.missed => const SlotVisual(
      AppColors.textMid,
      'Qoldirildi',
      AppIcon.clock,
    ),
    SlotStatus.next => const SlotVisual(
      AppColors.accent,
      'Keyingi',
      AppIcon.bolt,
    ),
    SlotStatus.upcoming => const SlotVisual(_gray, 'Kutilmoqda', AppIcon.clock),
  };
}

class StatusChip extends StatelessWidget {
  const StatusChip(this.status, {super.key});
  final SlotStatus status;

  @override
  Widget build(BuildContext context) {
    final v = SlotVisual.of(status);
    final fg = AppColors.on(v.color);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(GlassTokens.rXs),
        color: v.color,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          LIcon(v.icon, size: 13.sp, color: fg, stroke: 2.4),
          SizedBox(width: 5.w),
          Text(
            v.label,
            style: AppText.caption.copyWith(color: fg, fontSize: 10.5.sp),
          ),
        ],
      ),
    );
  }
}
