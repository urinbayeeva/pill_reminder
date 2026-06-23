import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/glass_tokens.dart';
import 'pressable.dart';

class GlassToggle extends StatelessWidget {
  const GlassToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeColor = AppColors.auroraTeal,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    final w = 54.w;
    final h = 32.h;
    final knob = 24.w;
    return Pressable(
      scale: 0.92,
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
        width: w,
        height: h,
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(GlassTokens.rPill),
          color: value ? activeColor : AppColors.glassFill(0.14),
          border: Border.all(
            color: value ? const Color(0x00000000) : AppColors.strokeAt(0.10),
            width: 1,
          ),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutBack,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: knob,
            height: knob,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
              border: value
                  ? null
                  : Border.all(color: AppColors.strokeAt(0.14), width: 1),
            ),
          ),
        ),
      ),
    );
  }
}
