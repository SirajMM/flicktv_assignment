import '../entities/confetti_particle.dart';
import '../repositories/money_features_repository.dart';

class GetConfettiBurst {
  final MoneyFeaturesRepository _repository;

  const GetConfettiBurst(this._repository);

  List<ConfettiParticle> call({int count = 46, int seed = 7}) =>
      _repository.getConfettiBurst(count: count, seed: seed);
}
