import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/glass_tokens.dart';
import '../icons/app_icons.dart';
import 'pressable.dart';

class NavDestination {
  const NavDestination(this.icon, this.label);
  final AppIcon icon;
  final String label;
}

class GlassBottomNav extends StatelessWidget {
  const GlassBottomNav({
    super.key,
    required this.items,
    required this.index,
    required this.onTap,
    required this.onAdd,
  });

  final List<NavDestination> items;
  final int index;
  final ValueChanged<int> onTap;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final br = BorderRadius.circular(GlassTokens.rXl);
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 10.h + bottomInset * 0.4),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          ClipRRect(
            borderRadius: br,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                height: 70.h,
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                decoration: BoxDecoration(
                  borderRadius: br,
                  color: AppColors.bg1,
                  border: GlassTokens.hairline(o: 0.08),
                ),
                child: Row(
                  children: [
                    Expanded(child: _item(0)),
                    Expanded(child: _item(1)),
                    SizedBox(width: 58.w),
                    Expanded(child: _item(2)),
                    Expanded(child: _item(3)),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: -16.h,
            child: Pressable(
              scale: 0.9,
              onTap: onAdd,
              child: Container(
                width: 56.w,
                height: 56.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.accent,
                  border: Border.all(color: AppColors.bg, width: 4),
                ),
                child: Center(
                  child: LIcon(
                    AppIcon.plus,
                    size: 26.sp,
                    color: AppColors.white,
                    stroke: 2.4,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(int i) =>
      _NavItem(dest: items[i], active: i == index, onTap: () => onTap(i));
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.dest,
    required this.active,
    required this.onTap,
  });

  final NavDestination dest;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.accent : AppColors.textLow;
    return Pressable(
      scale: 0.9,
      onTap: onTap,
      child: SizedBox(
        height: 70.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LIcon(dest.icon, size: 23.sp, color: color, filled: active),
            SizedBox(height: 5.h),
            Text(
              dest.label,
              style: AppText.caption.copyWith(
                color: color,
                fontSize: 10.5.sp,
                fontWeight: active ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
