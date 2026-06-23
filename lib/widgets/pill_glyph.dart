import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/glass_tokens.dart';
import '../icons/app_icons.dart';

class PillGlyph extends StatelessWidget {
  const PillGlyph({
    super.key,
    required this.colorIndex,
    this.size,
    this.icon = AppIcon.capsule,
  });

  final int colorIndex;
  final double? size;
  final AppIcon icon;

  @override
  Widget build(BuildContext context) {
    final d = size ?? 52.w;
    final ink = AppColors.pill(colorIndex);
    final radius = d * 0.30 < GlassTokens.rXs ? GlassTokens.rXs : d * 0.30;
    return Container(
      width: d,
      height: d,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: ink,
      ),
      child: Center(
        child: LIcon(
          icon == AppIcon.capsule ? medIconFor(colorIndex) : icon,
          size: d * 0.46,
          color: AppColors.white,
        ),
      ),
    );
  }
}
