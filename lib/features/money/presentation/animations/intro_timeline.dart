import 'package:flutter/material.dart';

class IntroTimeline {
  IntroTimeline(this.controller);

  final AnimationController controller;

  Animation<double> _slice(double a, double b, Curve c) => CurvedAnimation(
    parent: controller,
    curve: Interval(a, b, curve: c),
  );

  late final Animation<double> walletPop = _slice(
    0.00,
    0.18,
    Curves.elasticOut,
  );
  late final Animation<double> walletFade = _slice(0.00, 0.10, Curves.easeOut);

  late final Animation<double> brandFade = _slice(0.30, 0.46, Curves.easeOut);
  late final Animation<double> brandRise = _slice(
    0.30,
    0.50,
    Curves.easeOutCubic,
  );

  late final Animation<double> lift = _slice(0.50, 0.70, Curves.easeInOutCubic);

  late final Animation<double> card0 = _slice(0.60, 0.74, Curves.easeOutCubic);
  late final Animation<double> card1 = _slice(0.66, 0.80, Curves.easeOutCubic);
  late final Animation<double> card2 = _slice(0.72, 0.86, Curves.easeOutCubic);
  late final Animation<double> button = _slice(0.82, 0.93, Curves.easeOutCubic);
  late final Animation<double> gift = _slice(0.88, 0.98, Curves.easeOutCubic);
  late final Animation<double> watermark = _slice(0.90, 1.00, Curves.easeOut);

  late final Animation<double> backdrop = _slice(0.00, 0.25, Curves.easeOut);

  Animation<double> cardForIndex(int index) {
    switch (index) {
      case 0:
        return card0;
      case 1:
        return card1;
      case 2:
      default:
        return card2;
    }
  }
}
