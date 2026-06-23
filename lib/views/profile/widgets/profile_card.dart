import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../icons/app_icons.dart';
import '../../../providers/user_provider.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/liquid_glass.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.name, required this.onEdit});
  final String name;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return LiquidGlass(
      radius: GlassTokens.rXl,
      glow: AppColors.auroraViolet,
      tintTop: 0.18,
      padding: EdgeInsets.all(20.w),
      child: Row(
        children: [
          Container(
            width: 70.w,
            height: 70.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.accent,
            ),
            child: Center(
              child: Text(
                UserNameNotifier.initialsOf(name),
                style: AppText.h2.copyWith(color: AppColors.onPrimary),
              ),
            ),
          ),
          Gap(16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name.isEmpty ? 'Foydalanuvchi' : name,
                  style: AppText.h2,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Gap(4.h),
                Text('Salomatlik hammadan muhim', style: AppText.label),
              ],
            ),
          ),
          GlassIconButton(icon: AppIcon.pencil, onTap: onEdit, size: 44.w),
        ],
      ),
    );
  }
}
