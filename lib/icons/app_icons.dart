import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';

enum AppIcon {
  home,
  capsule,
  calendar,
  bell,
  user,
  plus,
  check,
  close,
  chevronRight,
  chevronLeft,
  chevronDown,
  chevronUp,
  arrowLeft,
  clock,
  sun,
  moon,
  sparkle,
  pencil,
  trash,
  pause,
  play,
  bolt,
  shield,
  info,
  volume,
  vibrate,
  repeat,
  flame,
  droplet,
  more,
  gear,
  globe,
  logout,
  heart,
  tablets,
  syringe,
}

AppIcon medIconFor(int colorIndex) {
  const icons = [
    AppIcon.capsule,
    AppIcon.tablets,
    AppIcon.capsule,
    AppIcon.syringe,
    AppIcon.droplet,
  ];
  return icons[colorIndex % icons.length];
}

const Set<AppIcon> _fillable = {
  AppIcon.sparkle,
  AppIcon.play,
  AppIcon.bolt,
  AppIcon.flame,
  AppIcon.heart,
  AppIcon.more,
  AppIcon.pause,
};

class LIcon extends StatelessWidget {
  const LIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.stroke = 2.0,
    this.filled = false,
  });

  final AppIcon icon;
  final double? size;
  final Color? color;

  final double stroke;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final s = size ?? 22.sp;
    return SizedBox(
      width: s,
      height: s,
      child: CustomPaint(
        painter: _IconPainter(
          icon: icon,
          color: color ?? AppColors.textHi,
          stroke: stroke,
          filled: filled,
        ),
      ),
    );
  }
}

class _IconPainter extends CustomPainter {
  _IconPainter({
    required this.icon,
    required this.color,
    required this.stroke,
    required this.filled,
  });

  final AppIcon icon;
  final Color color;
  final double stroke;
  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.save();
    canvas.scale(scale);

    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final wantFill = filled && _fillable.contains(icon);

    switch (icon) {
      case AppIcon.home:
        canvas.drawPath(
          Path()
            ..moveTo(3.6, 11.6)
            ..lineTo(12, 4.4)
            ..lineTo(20.4, 11.6),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(5.6, 10.4)
            ..lineTo(5.6, 19.4)
            ..lineTo(18.4, 19.4)
            ..lineTo(18.4, 10.4),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(10, 19.4)
            ..lineTo(10, 14.6)
            ..lineTo(14, 14.6)
            ..lineTo(14, 19.4),
          line,
        );
        break;

      case AppIcon.capsule:
        canvas.save();
        canvas.translate(12, 12);
        canvas.rotate(-math.pi / 4);
        final r = RRect.fromRectAndRadius(
          Rect.fromLTRB(-8.4, -4.4, 8.4, 4.4),
          const Radius.circular(4.4),
        );
        canvas.drawRRect(r, line);
        canvas.drawLine(const Offset(0, -4.4), const Offset(0, 4.4), line);
        canvas.restore();
        break;

      case AppIcon.calendar:
        canvas.drawRRect(
          RRect.fromLTRBR(3.6, 5.6, 20.4, 19.6, const Radius.circular(3.4)),
          line,
        );
        canvas.drawLine(const Offset(8, 3.6), const Offset(8, 7.2), line);
        canvas.drawLine(const Offset(16, 3.6), const Offset(16, 7.2), line);
        canvas.drawLine(const Offset(3.6, 9.6), const Offset(20.4, 9.6), line);
        canvas.drawCircle(const Offset(8.4, 13.6), 1.05, fill);
        canvas.drawCircle(const Offset(12, 13.6), 1.05, fill);
        break;

      case AppIcon.bell:
        canvas.drawPath(
          Path()
            ..moveTo(7, 16.4)
            ..lineTo(7, 11)
            ..arcToPoint(
              const Offset(17, 11),
              radius: const Radius.circular(5),
              clockwise: true,
            )
            ..lineTo(17, 16.4),
          line,
        );
        canvas.drawLine(
          const Offset(5.6, 16.4),
          const Offset(18.4, 16.4),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(10.3, 17)
            ..arcToPoint(
              const Offset(13.7, 17),
              radius: const Radius.circular(1.8),
              clockwise: false,
            ),
          line,
        );
        break;

      case AppIcon.user:
        canvas.drawCircle(const Offset(12, 8.4), 3.5, line);
        canvas.drawPath(
          Path()
            ..moveTo(5.4, 19.2)
            ..cubicTo(5.4, 15.2, 8.4, 13.3, 12, 13.3)
            ..cubicTo(15.6, 13.3, 18.6, 15.2, 18.6, 19.2),
          line,
        );
        break;

      case AppIcon.plus:
        canvas.drawLine(const Offset(12, 5.4), const Offset(12, 18.6), line);
        canvas.drawLine(const Offset(5.4, 12), const Offset(18.6, 12), line);
        break;

      case AppIcon.check:
        canvas.drawPath(
          Path()
            ..moveTo(5, 12.6)
            ..lineTo(10, 17.4)
            ..lineTo(19, 6.8),
          line,
        );
        break;

      case AppIcon.close:
        canvas.drawLine(const Offset(6.5, 6.5), const Offset(17.5, 17.5), line);
        canvas.drawLine(const Offset(17.5, 6.5), const Offset(6.5, 17.5), line);
        break;

      case AppIcon.chevronRight:
        canvas.drawPath(
          Path()
            ..moveTo(9.5, 5.5)
            ..lineTo(16, 12)
            ..lineTo(9.5, 18.5),
          line,
        );
        break;

      case AppIcon.chevronLeft:
        canvas.drawPath(
          Path()
            ..moveTo(14.5, 5.5)
            ..lineTo(8, 12)
            ..lineTo(14.5, 18.5),
          line,
        );
        break;

      case AppIcon.chevronDown:
        canvas.drawPath(
          Path()
            ..moveTo(5.5, 9.5)
            ..lineTo(12, 16)
            ..lineTo(18.5, 9.5),
          line,
        );
        break;

      case AppIcon.chevronUp:
        canvas.drawPath(
          Path()
            ..moveTo(5.5, 14.5)
            ..lineTo(12, 8)
            ..lineTo(18.5, 14.5),
          line,
        );
        break;

      case AppIcon.arrowLeft:
        canvas.drawLine(const Offset(4.6, 12), const Offset(19, 12), line);
        canvas.drawPath(
          Path()
            ..moveTo(10.6, 5.6)
            ..lineTo(4.6, 12)
            ..lineTo(10.6, 18.4),
          line,
        );
        break;

      case AppIcon.clock:
        canvas.drawCircle(const Offset(12, 12), 8, line);
        canvas.drawLine(const Offset(12, 12), const Offset(12, 7.4), line);
        canvas.drawLine(const Offset(12, 12), const Offset(15.6, 13.6), line);
        break;

      case AppIcon.sun:
        canvas.drawCircle(const Offset(12, 12), 3.6, line);
        for (var i = 0; i < 8; i++) {
          final a = i * math.pi / 4;
          final c = math.cos(a), s = math.sin(a);
          canvas.drawLine(
            Offset(12 + c * 6.1, 12 + s * 6.1),
            Offset(12 + c * 8.4, 12 + s * 8.4),
            line,
          );
        }
        break;

      case AppIcon.moon:
        final m = Path()
          ..moveTo(16.6, 4.2)
          ..arcToPoint(
            const Offset(16.6, 19.8),
            radius: const Radius.circular(8),
            clockwise: false,
            largeArc: true,
          )
          ..arcToPoint(
            const Offset(16.6, 4.2),
            radius: const Radius.circular(6.4),
            clockwise: true,
            largeArc: true,
          )
          ..close();
        canvas.drawPath(m, line);
        break;

      case AppIcon.sparkle:
        final sp = Path()
          ..moveTo(12, 3.6)
          ..cubicTo(12.7, 9.2, 14.8, 11.3, 20.4, 12)
          ..cubicTo(14.8, 12.7, 12.7, 14.8, 12, 20.4)
          ..cubicTo(11.3, 14.8, 9.2, 12.7, 3.6, 12)
          ..cubicTo(9.2, 11.3, 11.3, 9.2, 12, 3.6)
          ..close();
        canvas.drawPath(sp, wantFill ? fill : line);
        break;

      case AppIcon.pencil:
        canvas.drawPath(
          Path()
            ..moveTo(4.6, 19.4)
            ..lineTo(5.5, 15.6)
            ..lineTo(15.4, 5.7)
            ..lineTo(18.3, 8.6)
            ..lineTo(8.4, 18.5)
            ..close(),
          line,
        );
        canvas.drawLine(
          const Offset(13.2, 7.9),
          const Offset(16.1, 10.8),
          line,
        );
        break;

      case AppIcon.trash:
        canvas.drawLine(const Offset(5, 7), const Offset(19, 7), line);
        canvas.drawPath(
          Path()
            ..moveTo(9.4, 7)
            ..lineTo(9.7, 4.8)
            ..lineTo(14.3, 4.8)
            ..lineTo(14.6, 7),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(6.7, 7)
            ..lineTo(7.6, 19.4)
            ..lineTo(16.4, 19.4)
            ..lineTo(17.3, 7),
          line,
        );
        canvas.drawLine(const Offset(10.2, 10), const Offset(10.5, 16.4), line);
        canvas.drawLine(const Offset(13.8, 10), const Offset(13.5, 16.4), line);
        break;

      case AppIcon.pause:
        final pl = Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.8
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(const Offset(9.4, 6.5), const Offset(9.4, 17.5), pl);
        canvas.drawLine(const Offset(14.6, 6.5), const Offset(14.6, 17.5), pl);
        break;

      case AppIcon.play:
        final tri = Path()
          ..moveTo(8.6, 6)
          ..lineTo(18, 12)
          ..lineTo(8.6, 18)
          ..close();
        canvas.drawPath(tri, wantFill ? fill : line);
        break;

      case AppIcon.bolt:
        final b = Path()
          ..moveTo(13.4, 3)
          ..lineTo(6, 13.2)
          ..lineTo(11, 13.2)
          ..lineTo(10.4, 21)
          ..lineTo(18, 10.4)
          ..lineTo(13, 10.4)
          ..lineTo(13.4, 3)
          ..close();
        canvas.drawPath(b, wantFill ? fill : line);
        break;

      case AppIcon.shield:
        canvas.drawPath(
          Path()
            ..moveTo(12, 3.2)
            ..lineTo(19, 6)
            ..lineTo(19, 11.6)
            ..cubicTo(19, 16.4, 12, 20.8, 12, 20.8)
            ..cubicTo(12, 20.8, 5, 16.4, 5, 11.6)
            ..lineTo(5, 6)
            ..close(),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(9, 11.6)
            ..lineTo(11.2, 13.8)
            ..lineTo(15, 9.6),
          line,
        );
        break;

      case AppIcon.info:
        canvas.drawCircle(const Offset(12, 12), 8, line);
        canvas.drawCircle(const Offset(12, 8.2), 1.05, fill);
        canvas.drawLine(const Offset(12, 11.4), const Offset(12, 16.4), line);
        break;

      case AppIcon.volume:
        canvas.drawPath(
          Path()
            ..moveTo(4.6, 9.4)
            ..lineTo(8, 9.4)
            ..lineTo(12, 5.8)
            ..lineTo(12, 18.2)
            ..lineTo(8, 14.6)
            ..lineTo(4.6, 14.6)
            ..close(),
          wantFill ? fill : line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(14.6, 9.2)
            ..arcToPoint(
              const Offset(14.6, 14.8),
              radius: const Radius.circular(3.6),
              clockwise: true,
            ),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(16.8, 6.8)
            ..arcToPoint(
              const Offset(16.8, 17.2),
              radius: const Radius.circular(6.6),
              clockwise: true,
            ),
          line,
        );
        break;

      case AppIcon.vibrate:
        canvas.drawRRect(
          RRect.fromLTRBR(9, 4.6, 15, 19.4, const Radius.circular(2.2)),
          line,
        );
        canvas.drawLine(const Offset(11.4, 4.6), const Offset(12.6, 4.6), line);
        canvas.drawLine(const Offset(6.4, 9.4), const Offset(6.4, 14.6), line);
        canvas.drawLine(const Offset(4.4, 10.8), const Offset(4.4, 13.2), line);
        canvas.drawLine(
          const Offset(17.6, 9.4),
          const Offset(17.6, 14.6),
          line,
        );
        canvas.drawLine(
          const Offset(19.6, 10.8),
          const Offset(19.6, 13.2),
          line,
        );
        break;

      case AppIcon.repeat:
        canvas.drawPath(
          Path()
            ..moveTo(7.4, 7.4)
            ..lineTo(15, 7.4)
            ..arcToPoint(
              const Offset(18.3, 10.7),
              radius: const Radius.circular(3.3),
              clockwise: true,
            )
            ..lineTo(18.3, 11.6),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(9.6, 5.2)
            ..lineTo(7.2, 7.4)
            ..lineTo(9.6, 9.6),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(16.6, 16.6)
            ..lineTo(9, 16.6)
            ..arcToPoint(
              const Offset(5.7, 13.3),
              radius: const Radius.circular(3.3),
              clockwise: true,
            )
            ..lineTo(5.7, 12.4),
          line,
        );
        canvas.drawPath(
          Path()
            ..moveTo(14.4, 14.4)
            ..lineTo(16.8, 16.6)
            ..lineTo(14.4, 18.8),
          line,
        );
        break;

      case AppIcon.flame:
        final f = Path()
          ..moveTo(12, 3.4)
          ..cubicTo(9, 7, 7.8, 9.4, 7.8, 12.6)
          ..arcToPoint(
            const Offset(16.2, 12.6),
            radius: const Radius.circular(4.2),
            clockwise: false,
          )
          ..cubicTo(16.2, 10.2, 14.8, 8.6, 13.7, 7.2)
          ..cubicTo(13.5, 9.2, 12.8, 9.6, 12.2, 9.2)
          ..cubicTo(11.5, 8.7, 12, 5.2, 12, 3.4)
          ..close();
        canvas.drawPath(f, wantFill ? fill : line);
        break;

      case AppIcon.droplet:
        canvas.drawPath(
          Path()
            ..moveTo(12, 4)
            ..cubicTo(12, 4, 6.5, 10.4, 6.5, 14.4)
            ..arcToPoint(
              const Offset(17.5, 14.4),
              radius: const Radius.circular(5.5),
              clockwise: true,
            )
            ..cubicTo(17.5, 10.4, 12, 4, 12, 4)
            ..close(),
          line,
        );
        break;

      case AppIcon.more:
        canvas.drawCircle(const Offset(5.6, 12), 1.6, fill);
        canvas.drawCircle(const Offset(12, 12), 1.6, fill);
        canvas.drawCircle(const Offset(18.4, 12), 1.6, fill);
        break;

      case AppIcon.gear:
        canvas.drawCircle(const Offset(12, 12), 3.1, line);
        for (var i = 0; i < 8; i++) {
          final a = i * math.pi / 4;
          final c = math.cos(a), s = math.sin(a);
          canvas.drawLine(
            Offset(12 + c * 5.2, 12 + s * 5.2),
            Offset(12 + c * 8, 12 + s * 8),
            line,
          );
        }
        break;

      case AppIcon.globe:
        canvas.drawCircle(const Offset(12, 12), 8, line);
        canvas.drawOval(
          Rect.fromCenter(center: const Offset(12, 12), width: 8.4, height: 16),
          line,
        );
        canvas.drawLine(const Offset(4.2, 12), const Offset(19.8, 12), line);
        break;

      case AppIcon.logout:
        canvas.drawPath(
          Path()
            ..moveTo(13, 4.6)
            ..lineTo(6.6, 4.6)
            ..lineTo(6.6, 19.4)
            ..lineTo(13, 19.4),
          line,
        );
        canvas.drawLine(const Offset(10.5, 12), const Offset(19.6, 12), line);
        canvas.drawPath(
          Path()
            ..moveTo(16, 8.4)
            ..lineTo(19.6, 12)
            ..lineTo(16, 15.6),
          line,
        );
        break;

      case AppIcon.heart:
        final h = Path()
          ..moveTo(12, 19.2)
          ..cubicTo(12, 19.2, 4.8, 14.6, 4.8, 9.6)
          ..arcToPoint(
            const Offset(12, 8.2),
            radius: const Radius.circular(3.7),
            clockwise: true,
          )
          ..arcToPoint(
            const Offset(19.2, 9.6),
            radius: const Radius.circular(3.7),
            clockwise: true,
          )
          ..cubicTo(19.2, 14.6, 12, 19.2, 12, 19.2)
          ..close();
        canvas.drawPath(h, wantFill ? fill : line);
        break;

      case AppIcon.tablets:
        canvas.drawCircle(const Offset(8.6, 14.6), 4.8, line);
        canvas.drawLine(
          const Offset(5.4, 11.4),
          const Offset(11.8, 17.8),
          line,
        );
        canvas.drawCircle(const Offset(15.4, 9.4), 4.8, line);
        canvas.drawLine(const Offset(12.2, 9.4), const Offset(18.6, 9.4), line);
        break;

      case AppIcon.syringe:
        canvas.save();
        canvas.translate(12, 12);
        canvas.rotate(-math.pi / 4);
        canvas.drawLine(const Offset(-10.5, 0), const Offset(-6.5, 0), line);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTRB(-6.5, -3, 4, 3),
            const Radius.circular(1.4),
          ),
          line,
        );
        canvas.drawLine(const Offset(-3.5, -3), const Offset(-3.5, -1), line);
        canvas.drawLine(const Offset(-1, -3), const Offset(-1, -1), line);
        canvas.drawLine(const Offset(1.5, -3), const Offset(1.5, -1), line);
        canvas.drawLine(const Offset(4, -4.2), const Offset(4, 4.2), line);
        canvas.drawLine(const Offset(4, 0), const Offset(8.5, 0), line);
        canvas.drawLine(const Offset(8.5, -3), const Offset(8.5, 3), line);
        canvas.restore();
        break;
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_IconPainter old) =>
      old.icon != icon ||
      old.color != color ||
      old.stroke != stroke ||
      old.filled != filled;
}
