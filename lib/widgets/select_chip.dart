import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/glass_tokens.dart';
import '../icons/app_icons.dart';
import 'glass_button.dart';
import 'pressable.dart';

class SelectChip extends StatelessWidget {
  const SelectChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.accent = AppColors.accent,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final AppIcon? icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 11.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(GlassTokens.rSm),
          color: selected ? accent : AppColors.glassFill(0.05),
          border: Border.all(
            color: selected ? accent : AppColors.strokeAt(0.09),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              LIcon(
                icon!,
                size: 16.sp,
                color: selected ? AppColors.on(accent) : AppColors.textMid,
              ),
              Gap(7.w),
            ],
            Text(
              label,
              style: AppText.label.copyWith(
                color: selected ? AppColors.on(accent) : AppColors.textMid,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PillColorSwatch extends StatelessWidget {
  const PillColorSwatch({
    super.key,
    required this.colorIndex,
    required this.selected,
    required this.onTap,
  });

  final int colorIndex;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.pill(colorIndex);
    final d = selected ? 54.w : 46.w;
    return Pressable(
      scale: 0.9,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        width: d,
        height: d,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: c,
          border: Border.all(
            color: AppColors.strokeAt(selected ? 0.9 : 0.0),
            width: selected ? 2.5 : 0,
          ),
        ),
        child: selected
            ? Center(
                child: LIcon(
                  AppIcon.check,
                  size: 22.sp,
                  color: AppColors.on(c),
                  stroke: 2.8,
                ),
              )
            : null,
      ),
    );
  }
}
