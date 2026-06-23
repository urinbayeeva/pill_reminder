import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/glass_tokens.dart';
import '../icons/app_icons.dart';
import 'glass_button.dart';
import 'liquid_glass.dart';

Future<T?> showGlassSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: isScrollControlled,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0x99060410),
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
      child: builder(ctx),
    ),
  );
}

class GlassSheet extends StatelessWidget {
  const GlassSheet({super.key, required this.child, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final r = GlassTokens.rXl;
    final radius = BorderRadius.vertical(top: Radius.circular(r));
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: GlassTokens.blurStrong,
          sigmaY: GlassTokens.blurStrong,
        ),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: radius,
            color: AppColors.bg1,
            border: Border(
              top: BorderSide(color: AppColors.strokeAt(0.12), width: 1),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: padding ?? EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 44.w,
                    height: 5.h,
                    margin: EdgeInsets.only(bottom: 18.h),
                    decoration: BoxDecoration(
                      color: AppColors.strokeAt(0.25),
                      borderRadius: BorderRadius.circular(GlassTokens.rXs),
                    ),
                  ),
                  Flexible(child: child),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<bool> showConfirmSheet({
  required BuildContext context,
  required String title,
  required String message,
  String confirmLabel = 'Tasdiqlash',
  String cancelLabel = 'Bekor qilish',
  AppIcon icon = AppIcon.trash,
  bool danger = true,
}) async {
  final res = await showGlassSheet<bool>(
    context: context,
    builder: (ctx) => GlassSheet(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          LiquidGlass(
            radius: GlassTokens.rMd,
            width: 72.w,
            height: 72.w,
            glow: danger ? AppColors.danger : AppColors.auroraViolet,
            child: Center(
              child: LIcon(
                icon,
                size: 30.sp,
                color: danger ? AppColors.danger : AppColors.auroraViolet,
              ),
            ),
          ),
          Gap(18.h),
          Text(title, style: AppText.h2, textAlign: TextAlign.center),
          Gap(8.h),
          Text(message, style: AppText.body, textAlign: TextAlign.center),
          Gap(24.h),
          Row(
            children: [
              Expanded(
                child: GlassButton(
                  label: cancelLabel,
                  onTap: () => Navigator.of(ctx).pop(false),
                ),
              ),
              Gap(12.w),
              Expanded(
                child: PrimaryButton(
                  label: confirmLabel,
                  color: danger ? AppColors.danger : null,
                  onTap: () => Navigator.of(ctx).pop(true),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
  return res ?? false;
}
