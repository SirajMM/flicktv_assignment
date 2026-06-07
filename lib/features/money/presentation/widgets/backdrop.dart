import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class Backdrop extends StatelessWidget {
  const Backdrop({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.bgWarm, AppColors.bg, AppColors.bg],
          stops: [0.0, 0.42, 1.0],
        ),
      ),
      child: CustomPaint(painter: _HalftonePainter(), size: Size.infinite),
    );
  }
}

class _HalftonePainter extends CustomPainter {
  static const _spacing = 18.0;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final limit = size.height * 0.42;
    for (double y = 8; y < limit; y += _spacing) {
      final fade = 1 - (y / limit);
      paint.color = AppColors.goldA.withValues(alpha: 0.16 * fade);
      for (double x = 8; x < size.width; x += _spacing) {
        canvas.drawCircle(Offset(x, y), 1.6, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
