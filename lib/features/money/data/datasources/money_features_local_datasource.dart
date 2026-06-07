import 'dart:math' as math;

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/confetti_particle.dart';
import '../../domain/entities/feature_icon_type.dart';
import '../models/feature_item_model.dart';

abstract class MoneyFeaturesLocalDataSource {
  List<FeatureItemModel> getFeatures();

  List<ConfettiParticle> getConfettiBurst({int count, int seed});
}

class MoneyFeaturesLocalDataSourceImpl implements MoneyFeaturesLocalDataSource {
  const MoneyFeaturesLocalDataSourceImpl();

  @override
  List<FeatureItemModel> getFeatures() => const [
    FeatureItemModel(
      icon: FeatureIconType.tap,
      title: 'Single tap payments',
      subtitle: 'Enjoy seamless payments without the wait for OTPs',
    ),
    FeatureItemModel(
      icon: FeatureIconType.contactless,
      title: 'Zero failures',
      subtitle: 'Zero payment failures ensure you never miss an order',
    ),
    FeatureItemModel(
      icon: FeatureIconType.refund,
      title: 'Real-time refunds',
      subtitle:
          'No need to wait for refunds. Blinkit Money refunds are instant!',
    ),
  ];

  @override
  List<ConfettiParticle> getConfettiBurst({int count = 46, int seed = 7}) {
    final rnd = math.Random(seed);
    return List.generate(count, (_) {
      final angle = -math.pi / 2 + (rnd.nextDouble() - 0.5) * (math.pi * 0.95);
      final speed = 0.9 + rnd.nextDouble() * 0.85;
      return ConfettiParticle(
        vx: math.cos(angle) * speed,
        vy: math.sin(angle) * speed,
        color: AppColors.confetti[rnd.nextInt(AppColors.confetti.length)],
        size: 6 + rnd.nextDouble() * 7,
        spin: (rnd.nextDouble() - 0.5) * 12,
        wobble: rnd.nextDouble() * math.pi * 2,
        delay: rnd.nextDouble() * 0.08,
      );
    });
  }
}
