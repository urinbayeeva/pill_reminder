import 'package:flutter/widgets.dart';

import '../core/theme/glass_tokens.dart';
import 'pressable.dart';

class LiquidGlass extends StatelessWidget {
  const LiquidGlass({
    super.key,
    required this.child,
    this.radius,
    this.padding,
    this.fill,
    this.strokeOpacity = 0.09,
    this.onTap,
    this.onLongPress,
    this.shadow = true,
    this.width,
    this.height,
    double blur = 0,
    double tintTop = 0,
    double tintBottom = 0,
    Color? glow,
    bool sheen = false,
  });

  final Widget child;
  final double? radius;
  final EdgeInsetsGeometry? padding;

  final double? fill;
  final double strokeOpacity;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool shadow;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final r = radius ?? GlassTokens.rMd;
    final br = BorderRadius.circular(r);

    Widget result = Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: br,
        color: GlassTokens.surface(fill ?? GlassTokens.fillBase),
        border: GlassTokens.hairline(o: strokeOpacity),
        boxShadow: shadow ? GlassTokens.softShadow() : null,
      ),
      child: child,
    );

    if (onTap != null || onLongPress != null) {
      result = Pressable(onTap: onTap, onLongPress: onLongPress, child: result);
    }

    return result;
  }
}
