import 'package:flutter/material.dart';

import '../../domain/entities/confetti_particle.dart';
import '../../domain/entities/feature_item.dart';
import '../../domain/usecases/get_confetti_burst.dart';
import '../../domain/usecases/get_money_features.dart';
import '../animations/intro_timeline.dart';

class MoneyScreenController {
  MoneyScreenController({
    required TickerProvider vsync,
    required GetMoneyFeatures getMoneyFeatures,
    required GetConfettiBurst getConfettiBurst,
  }) : introController = AnimationController(
         vsync: vsync,
         duration: const Duration(milliseconds: 5400),
       ),
       confettiController = AnimationController(
         vsync: vsync,
         duration: const Duration(milliseconds: 2600),
       ),
       features = getMoneyFeatures(),
       particles = getConfettiBurst() {
    timeline = IntroTimeline(introController);
  }

  final AnimationController introController;
  final AnimationController confettiController;
  final List<FeatureItem> features;
  final List<ConfettiParticle> particles;
  late final IntroTimeline timeline;

  bool _disposed = false;

  void play() {
    introController.forward(from: 0);
    Future.delayed(const Duration(milliseconds: 60), () {
      if (_disposed) return;
      confettiController.forward(from: 0);
    });
  }

  void dispose() {
    _disposed = true;
    introController.dispose();
    confettiController.dispose();
  }
}
