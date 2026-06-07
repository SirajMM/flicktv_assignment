import 'package:flutter/material.dart';

class ConfettiParticle {
  final double vx, vy;
  final Color color;
  final double size;
  final double spin;
  final double wobble;
  final double delay;

  const ConfettiParticle({
    required this.vx,
    required this.vy,
    required this.color,
    required this.size,
    required this.spin,
    required this.wobble,
    required this.delay,
  });
}
