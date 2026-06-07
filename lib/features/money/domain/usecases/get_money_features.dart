import '../entities/feature_item.dart';
import '../repositories/money_features_repository.dart';

class GetMoneyFeatures {
  final MoneyFeaturesRepository _repository;

  const GetMoneyFeatures(this._repository);

  List<FeatureItem> call() => _repository.getFeatures();
}
