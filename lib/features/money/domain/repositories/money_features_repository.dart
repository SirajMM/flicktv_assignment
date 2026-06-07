import '../entities/confetti_particle.dart';
import '../entities/feature_item.dart';

abstract class MoneyFeaturesRepository {
  List<FeatureItem> getFeatures();

  List<ConfettiParticle> getConfettiBurst({int count, int seed});
}
