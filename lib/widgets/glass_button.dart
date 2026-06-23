import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/glass_tokens.dart';
import '../icons/app_icons.dart';
import 'liquid_glass.dart';
import 'pressable.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.icon,
    this.color,
    this.expand = true,
    this.enabled = true,
    this.height,
    List<Color>? gradient,
  }) : _legacy = gradient;

  final String label;
  final VoidCallback? onTap;
  final AppIcon? icon;
  final Color? color;
  final bool expand;
  final bool enabled;
  final double? height;
  final List<Color>? _legacy;

  @override
  Widget build(BuildContext context) {
    final bg = !enabled
        ? AppColors.glassFill(0.06)
        : (color ??
              (_legacy != null && _legacy.isNotEmpty
                  ? _legacy.first
                  : AppColors.primary));

    final fg = !enabled ? AppColors.textLow : AppColors.on(bg);

    final br = BorderRadius.circular(GlassTokens.rSm);

    return Pressable(
      enabled: enabled,
      onTap: onTap,
      child: Container(
        height: height ?? 54.h,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 22.w),
        decoration: BoxDecoration(
          borderRadius: br,
          color: bg,
          border: bg.computeLuminance() > 0.7
              ? GlassTokens.hairline(o: 0.12)
              : null,
        ),
        child: Row(
          mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              LIcon(icon!, size: 18.sp, color: fg),
              Gap(8.w),
            ],
            Text(label, style: AppText.button.copyWith(color: fg)),
          ],
        ),
      ),
    );
  }
}

class GlassButton extends StatelessWidget {
  const GlassButton({
    super.key,
    required this.label,
    this.onTap,
    this.icon,
    this.expand = true,
    this.tone = AppColors.textHi,
    this.height,
  });

  final String label;
  final VoidCallback? onTap;
  final AppIcon? icon;
  final bool expand;
  final Color tone;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return LiquidGlass(
      radius: GlassTokens.rSm,
      onTap: onTap,
      fill: 0.06,
      strokeOpacity: 0.10,
      shadow: false,
      child: SizedBox(
        height: height ?? 54.h,
        child: Row(
          mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              LIcon(icon!, size: 18.sp, color: tone),
              Gap(8.w),
            ],
            Text(label, style: AppText.button.copyWith(color: tone)),
          ],
        ),
      ),
    );
  }
}

class GlassIconButton extends StatelessWidget {
  const GlassIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size,
    this.iconColor,
    double tintTop = 0,
  });

  final AppIcon icon;
  final VoidCallback? onTap;
  final double? size;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final d = size ?? 46.w;
    return LiquidGlass(
      radius: d / 2,
      onTap: onTap,
      fill: 0.06,
      shadow: false,
      width: d,
      height: d,
      child: Center(
        child: LIcon(
          icon,
          size: d * 0.44,
          color: iconColor ?? AppColors.textHi,
        ),
      ),
    );
  }
}

class Gap extends StatelessWidget {
  const Gap(this.size, {super.key});
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox(width: size, height: size);
}
