import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../icons/app_icons.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/glass_text_field.dart';
import '../../../widgets/glass_toggle.dart';
import '../../../widgets/liquid_glass.dart';
import '../../../widgets/select_chip.dart';

class StepReminder extends StatelessWidget {
  const StepReminder({
    super.key,
    required this.remind,
    required this.minutesBefore,
    required this.noteCtrl,
    required this.onRemind,
    required this.onToggleBefore,
  });

  final bool remind;
  final Set<int> minutesBefore;
  final TextEditingController noteCtrl;
  final ValueChanged<bool> onRemind;
  final ValueChanged<int> onToggleBefore;

  String _label(int m) {
    if (m == 0) return 'Aniq vaqtda';
    if (m >= 60) return '${m ~/ 60} soat';
    return '$m daqiqa';
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        LiquidGlass(
          radius: GlassTokens.rMd,
          padding: EdgeInsets.all(16.w),
          child: Row(
            children: [
              LIcon(AppIcon.bell, size: 22.sp, color: AppColors.auroraTeal),
              Gap(14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Push eslatma', style: AppText.title),
                    Gap(2.h),
                    Text(
                      'Vaqti kelganda bildirishnoma',
                      style: AppText.caption,
                    ),
                  ],
                ),
              ),
              GlassToggle(value: remind, onChanged: onRemind),
            ],
          ),
        ),
        Gap(22.h),
        Text('Necha vaqt oldin eslatilsin', style: AppText.label),
        Gap(12.h),
        Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: AppConstants.minutesBeforeOptions.map((m) {
            return SelectChip(
              label: _label(m),
              selected: minutesBefore.contains(m),
              accent: AppColors.auroraViolet,
              onTap: () => onToggleBefore(m),
            );
          }).toList(),
        ),
        Gap(22.h),
        GlassTextField(
          controller: noteCtrl,
          label: 'Eslatma (ixtiyoriy)',
          hint: 'Masalan, ovqatdan keyin',
          icon: AppIcon.pencil,
        ),
      ],
    );
  }
}
