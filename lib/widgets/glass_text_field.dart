import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/glass_tokens.dart';
import '../icons/app_icons.dart';
import 'glass_button.dart';
import 'liquid_glass.dart';

class GlassTextField extends StatelessWidget {
  const GlassTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.icon,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.autofocus = false,
    this.maxLength,
    this.suffix,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final AppIcon? icon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;
  final int? maxLength;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Padding(
            padding: EdgeInsets.only(left: 4.w, bottom: 8.h),
            child: Text(label!, style: AppText.label),
          ),
        ],
        LiquidGlass(
          radius: GlassTokens.rSm,
          tintTop: 0.12,
          tintBottom: 0.03,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              if (icon != null) ...[
                LIcon(icon!, size: 19.sp, color: AppColors.textMid),
                Gap(12.w),
              ],
              Expanded(
                child: Material(
                  type: MaterialType.transparency,
                  child: TextField(
                    controller: controller,
                    autofocus: autofocus,
                    keyboardType: keyboardType,
                    textInputAction: textInputAction,
                    onChanged: onChanged,
                    onSubmitted: onSubmitted,
                    maxLength: maxLength,
                    cursorColor: AppColors.auroraTeal,
                    cursorRadius: const Radius.circular(4),
                    style: AppText.bodyHi.copyWith(fontWeight: FontWeight.w600),
                    decoration: InputDecoration(
                      isDense: true,
                      counterText: '',
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 18.h),
                      hintText: hint,
                      hintStyle: AppText.body.copyWith(
                        color: AppColors.textLow,
                      ),
                    ),
                  ),
                ),
              ),
              if (suffix != null) ...[Gap(8.w), suffix!],
            ],
          ),
        ),
      ],
    );
  }
}
