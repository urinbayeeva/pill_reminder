import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../icons/app_icons.dart';
import '../../../widgets/glass_button.dart';
import '../../../widgets/glass_text_field.dart';
import '../../../widgets/select_chip.dart';

class StepInfo extends StatelessWidget {
  const StepInfo({
    super.key,
    required this.nameCtrl,
    required this.doseCtrl,
    required this.colorIndex,
    required this.onColor,
  });
  final TextEditingController nameCtrl;
  final TextEditingController doseCtrl;
  final int colorIndex;
  final ValueChanged<int> onColor;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        GlassTextField(
          controller: nameCtrl,
          label: 'Dori nomi',
          hint: 'Masalan, Metformin',
          icon: AppIcon.capsule,
          textInputAction: TextInputAction.next,
        ),
        Gap(18.h),
        GlassTextField(
          controller: doseCtrl,
          label: 'Dozasi',
          hint: 'Masalan, 500mg',
          icon: AppIcon.droplet,
        ),
        Gap(22.h),
        Text('Rang', style: AppText.label),
        Gap(12.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            AppColors.pillSolid.length,
            (i) => PillColorSwatch(
              colorIndex: i,
              selected: colorIndex == i,
              onTap: () => onColor(i),
            ),
          ),
        ),
      ],
    );
  }
}
