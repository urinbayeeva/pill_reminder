import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_date_utils.dart';
import '../../icons/app_icons.dart';
import '../../models/pill.dart';
import '../../providers/pill_provider.dart';
import '../../widgets/glass_button.dart';
import '../../widgets/glass_sheet.dart';
import '../../widgets/pill_glyph.dart';
import 'add_pill_screen.dart';
import 'widgets/active_chip.dart';
import 'widgets/info_row.dart';

Future<void> showPillDetail(BuildContext context, Pill pill) {
  return showGlassSheet<void>(
    context: context,
    builder: (_) => _PillDetail(pill: pill, screenContext: context),
  );
}

class _PillDetail extends ConsumerWidget {
  const _PillDetail({required this.pill, required this.screenContext});
  final Pill pill;
  final BuildContext screenContext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accent = AppColors.pill(pill.colorIndex);
    final times = pill.sortedMinutes;

    String days() {
      if (pill.frequency != AppConstants.freqCustom) return pill.frequencyLabel;
      final names = (pill.customDays.toList()..sort())
          .map((d) => AppConstants.weekdayShort[d - 1])
          .join(', ');
      return names.isEmpty ? 'Maxsus' : names;
    }

    return GlassSheet(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              PillGlyph(colorIndex: pill.colorIndex, size: 64.w),
              Gap(16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pill.name,
                      style: AppText.h2,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Gap(4.h),
                    Text(pill.dose, style: AppText.body),
                  ],
                ),
              ),
              ActiveChip(active: pill.isActive),
            ],
          ),
          Gap(20.h),
          InfoRow(
            icon: AppIcon.repeat,
            label: 'Chastota',
            value: days(),
            accent: accent,
          ),
          Gap(12.h),
          InfoRow(
            icon: AppIcon.clock,
            label: 'Vaqtlar',
            value: times.map(AppDate.fromMinutes).join('  ·  '),
            accent: accent,
          ),
          if (pill.note != null && pill.note!.isNotEmpty) ...[
            Gap(12.h),
            InfoRow(
              icon: AppIcon.pencil,
              label: 'Eslatma',
              value: pill.note!,
              accent: accent,
            ),
          ],
          Gap(24.h),
          Row(
            children: [
              Expanded(
                child: GlassButton(
                  label: 'Tahrirlash',
                  icon: AppIcon.pencil,
                  onTap: () {
                    Navigator.of(context).pop();
                    showAddPillSheet(screenContext, existing: pill);
                  },
                ),
              ),
              Gap(12.w),
              Expanded(
                child: GlassButton(
                  label: pill.isActive ? 'To\'xtatish' : 'Faollashtirish',
                  icon: pill.isActive ? AppIcon.pause : AppIcon.play,
                  tone: pill.isActive ? AppColors.warning : AppColors.success,
                  onTap: () {
                    ref.read(pillsProvider.notifier).toggleActive(pill.id);
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
          Gap(12.h),
          PrimaryButton(
            label: 'O\'chirish',
            icon: AppIcon.trash,
            color: AppColors.danger,
            onTap: () async {
              final ok = await showConfirmSheet(
                context: context,
                title: 'Dorini o\'chirish',
                message:
                    '${pill.name} va uning barcha tarixini o\'chirmoqchimisiz?',
                confirmLabel: 'O\'chirish',
              );
              if (!ok) return;
              await ref.read(pillsProvider.notifier).deletePill(pill.id);
              if (context.mounted) Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
