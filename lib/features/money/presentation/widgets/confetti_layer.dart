import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../domain/entities/confetti_particle.dart';

class ConfettiPainter extends CustomPainter {
  ConfettiPainter({
    required this.particles,
    required this.t,
    required this.origin,
  });

  final List<ConfettiParticle> particles;
  final double t;
  final Offset origin;

  static const _gravity = 2.4;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0) return;
    final paint = Paint();
    final h = size.height;

    for (final p in particles) {
      final lt = t - p.delay;
      if (lt <= 0) continue;

      final dx = p.vx * lt * h * 0.55;
      final dy = (p.vy * lt + 0.5 * _gravity * lt * lt) * h * 0.55;
      final pos = origin + Offset(dx, dy);

      final opacity = (1.0 - (lt - 0.4) / 0.6).clamp(0.0, 1.0);
      if (opacity <= 0) continue;

      final wobbleScale = math.cos(p.wobble + lt * 9).abs() * 0.7 + 0.3;

      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(p.spin * lt + p.wobble);
      paint.color = p.color.withValues(alpha: opacity);
      final r = Rect.fromCenter(
        center: Offset.zero,
        width: p.size * wobbleScale,
        height: p.size * 0.5,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(r, const Radius.circular(1.5)),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant ConfettiPainter oldDelegate) =>
      oldDelegate.t != t;
}

class ConfettiLayer extends StatelessWidget {
  const ConfettiLayer({
    super.key,
    required this.controller,
    required this.particles,
    required this.origin,
  });

  final Animation<double> controller;
  final List<ConfettiParticle> particles;
  final Offset origin;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, _) => CustomPaint(
        painter: ConfettiPainter(
          particles: particles,
          t: controller.value,
          origin: origin,
        ),
      ),
    );
  }
}
