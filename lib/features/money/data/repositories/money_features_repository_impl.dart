import '../../domain/entities/confetti_particle.dart';
import '../../domain/entities/feature_item.dart';
import '../../domain/repositories/money_features_repository.dart';
import '../datasources/money_features_local_datasource.dart';

class MoneyFeaturesRepositoryImpl implements MoneyFeaturesRepository {
  final MoneyFeaturesLocalDataSource _localDataSource;

  const MoneyFeaturesRepositoryImpl(this._localDataSource);

  @override
  List<FeatureItem> getFeatures() =>
      _localDataSource.getFeatures().map((m) => m.toEntity()).toList();

  @override
  List<ConfettiParticle> getConfettiBurst({int count = 46, int seed = 7}) =>
      _localDataSource.getConfettiBurst(count: count, seed: seed);
}
