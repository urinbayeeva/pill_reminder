import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';

class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.progress,
    this.size,
    this.stroke,
    this.color,
    this.child,
    List<Color>? colors,
  }) : _legacy = colors;

  final double progress;
  final double? size;
  final double? stroke;
  final Color? color;
  final Widget? child;
  final List<Color>? _legacy;

  @override
  Widget build(BuildContext context) {
    final d = size ?? 120.w;
    final c =
        color ??
        (_legacy != null && _legacy.isNotEmpty
            ? _legacy.first
            : AppColors.accent);
    return SizedBox(
      width: d,
      height: d,
      child: CustomPaint(
        painter: _RingPainter(
          progress: progress.clamp(0.0, 1.0),
          stroke: stroke ?? 9.w,
          color: c,
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.progress,
    required this.stroke,
    required this.color,
  });

  final double progress;
  final double stroke;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.width - stroke) / 2;
    const start = -math.pi / 2;

    final track = Paint()
      ..color = AppColors.glassFill(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, track);

    if (progress <= 0) return;

    final arc = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      start,
      2 * math.pi * progress,
      false,
      arc,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.stroke != stroke || old.color != color;
}
