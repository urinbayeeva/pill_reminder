import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../icons/app_icons.dart';
import '../../providers/stats_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/glass_button.dart';
import '../../widgets/glass_scaffold.dart';
import 'widgets/about_sheet.dart';
import 'widgets/edit_name_sheet.dart';
import 'widgets/link_tile.dart';
import 'widgets/profile_card.dart';
import 'widgets/stat_tile.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(userNameProvider);
    final stats = ref.watch(statsProvider);

    return GlassScaffold(
      bottomPadding: true,
      child: ListView(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 120.h),
        children: [
          const AppHeader(title: 'Profil', subtitle: 'Hisob va sozlamalar'),
          Gap(20.h),
          ProfileCard(
            name: name,
            onEdit: () => showEditNameSheet(context, name),
          ),
          Gap(22.h),
          Text('STATISTIKA', style: AppText.overline),
          Gap(12.h),
          Row(
            children: [
              Expanded(
                child: StatTile(
                  icon: AppIcon.check,
                  value: '${stats.totalTaken}',
                  label: 'Jami ichilgan',
                  color: AppColors.success,
                ),
              ),
              Gap(12.w),
              Expanded(
                child: StatTile(
                  icon: AppIcon.flame,
                  value: '${stats.bestStreak}',
                  label: 'Eng uzun ketma-ketlik',
                  color: AppColors.auroraAmber,
                ),
              ),
            ],
          ),
          Gap(12.h),
          Row(
            children: [
              Expanded(
                child: StatTile(
                  icon: AppIcon.capsule,
                  value: '${stats.activeCount}',
                  label: 'Faol dorilar',
                  color: AppColors.auroraViolet,
                ),
              ),
              Gap(12.w),
              Expanded(
                child: StatTile(
                  icon: AppIcon.heart,
                  value: '${stats.weeklyAdherence}%',
                  label: 'Haftalik muvofiqlik',
                  color: AppColors.auroraTeal,
                ),
              ),
            ],
          ),
          Gap(22.h),
          Text('SOZLAMALAR', style: AppText.overline),
          Gap(12.h),
          LinkCard(
            children: [
              LinkTile(
                icon: AppIcon.globe,
                accent: AppColors.auroraIndigo,
                title: 'Til',
                value: 'O\'zbekcha',
              ),
              const LinkDivider(),
              LinkTile(
                icon: AppIcon.clock,
                accent: AppColors.auroraTeal,
                title: 'Vaqt zonasi',
                value: 'Avtomatik',
              ),
              const LinkDivider(),
              LinkTile(
                icon: AppIcon.shield,
                accent: AppColors.success,
                title: 'Maxfiylik',
                value: 'Offline',
              ),
            ],
          ),
          Gap(16.h),
          LinkCard(
            children: [
              LinkTile(
                icon: AppIcon.info,
                accent: AppColors.auroraViolet,
                title: 'Ilova haqida',
                value: 'Pillab 1.0',
                onTap: () => showAboutSheet(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
