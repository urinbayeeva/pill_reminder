import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../icons/app_icons.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/icon_badge.dart';
import '../../../widgets/liquid_glass.dart';
import '../../../widgets/pressable.dart';

class LinkCard extends StatelessWidget {
  const LinkCard({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LiquidGlass(
    radius: GlassTokens.rLg,
    child: Column(children: children),
  );
}

class LinkTile extends StatelessWidget {
  const LinkTile({
    super.key,
    required this.icon,
    required this.accent,
    required this.title,
    required this.value,
    this.onTap,
  });
  final AppIcon icon;
  final Color accent;
  final String title;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            IconBadge(icon: icon, color: accent, size: 40.w),
            Gap(14.w),
            Expanded(child: Text(title, style: AppText.title)),
            Text(value, style: AppText.label),
            if (onTap != null) ...[
              Gap(8.w),
              LIcon(
                AppIcon.chevronRight,
                size: 18.sp,
                color: AppColors.textLow,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class LinkDivider extends StatelessWidget {
  const LinkDivider({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Container(height: 1, color: AppColors.strokeAt(0.08)),
  );
}
