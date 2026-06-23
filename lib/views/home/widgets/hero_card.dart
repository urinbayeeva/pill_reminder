import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../icons/app_icons.dart';
import '../../../providers/stats_provider.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/liquid_glass.dart';
import '../../../widgets/progress_ring.dart';
import 'mini_stat.dart';

class HeroCard extends StatelessWidget {
  const HeroCard({super.key, required this.stats});
  final PillStats stats;

  @override
  Widget build(BuildContext context) {
    return LiquidGlass(
      radius: GlassTokens.rLg,
      glow: AppColors.auroraViolet,
      tintTop: 0.18,
      padding: EdgeInsets.all(18.w),
      child: Row(
        children: [
          ProgressRing(
            progress: stats.todayProgress,
            size: 116.w,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${stats.todayTaken}/${stats.todayTotal}',
                  style: AppText.numMd,
                ),
                Text('bugun', style: AppText.caption),
              ],
            ),
          ),
          Gap(20.w),
          Expanded(
            child: Column(
              children: [
                MiniStat(
                  icon: AppIcon.flame,
                  value: '${stats.currentStreak} kun',
                  label: 'Ketma-ketlik',
                  color: AppColors.auroraAmber,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Container(height: 1, color: AppColors.strokeAt(0.10)),
                ),
                MiniStat(
                  icon: AppIcon.heart,
                  value: '${stats.weeklyAdherence}%',
                  label: 'Haftalik muvofiqlik',
                  color: AppColors.auroraTeal,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
