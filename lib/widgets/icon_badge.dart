import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/glass_tokens.dart';
import '../icons/app_icons.dart';

class IconBadge extends StatelessWidget {
  const IconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size,
    this.filled = false,
  });

  final AppIcon icon;
  final Color color;
  final double? size;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final d = size ?? 40.w;
    return Container(
      width: d,
      height: d,
      decoration: BoxDecoration(
        color: AppColors.glassFill(0.06),
        borderRadius: BorderRadius.circular(GlassTokens.rXs),
      ),
      child: Center(
        child: LIcon(icon, size: d * 0.46, color: color, filled: filled),
      ),
    );
  }
}
