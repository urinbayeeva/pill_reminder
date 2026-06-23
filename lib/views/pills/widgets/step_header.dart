import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../widgets/glass_button.dart';

class StepHeader extends StatelessWidget {
  const StepHeader({
    super.key,
    required this.step,
    required this.title,
    required this.subtitle,
  });
  final int step;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppText.h2),
                  Text('${step + 1}-qadam · $subtitle', style: AppText.label),
                ],
              ),
            ),
          ],
        ),
        Gap(14.h),
        Row(
          children: List.generate(3, (i) {
            final active = i <= step;
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 5.h,
                margin: EdgeInsets.only(right: i < 2 ? 6.w : 0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(GlassTokens.rXs),
                  color: active ? AppColors.accent : AppColors.glassFill(0.10),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
