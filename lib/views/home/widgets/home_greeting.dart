import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/app_date_utils.dart';
import '../../../icons/app_icons.dart';
import '../../../widgets/glass_button.dart';

class HomeGreeting extends StatelessWidget {
  const HomeGreeting({
    super.key,
    required this.name,
    required this.now,
    required this.onSettings,
  });
  final String name;
  final DateTime now;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${AppDate.greeting(now.hour).toUpperCase()}  ·  ${AppDate.dayMonth(now)}',
                style: AppText.overline,
              ),
              Gap(5.h),
              Text(
                name.isEmpty ? 'Salom' : name,
                style: AppText.h1,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        Gap(12.w),
        GlassIconButton(
          icon: AppIcon.gear,
          onTap: onSettings,
          size: 46.w,
          iconColor: AppColors.accent,
        ),
      ],
    );
  }
}
