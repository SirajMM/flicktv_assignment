import '../../features/money/data/datasources/money_features_local_datasource.dart';
import '../../features/money/data/repositories/money_features_repository_impl.dart';
import '../../features/money/domain/repositories/money_features_repository.dart';
import '../../features/money/domain/usecases/get_confetti_burst.dart';
import '../../features/money/domain/usecases/get_money_features.dart';

class Injection {
  Injection._();

  static final MoneyFeaturesLocalDataSource _localDataSource =
      const MoneyFeaturesLocalDataSourceImpl();

  static final MoneyFeaturesRepository _repository =
      MoneyFeaturesRepositoryImpl(_localDataSource);

  static final GetMoneyFeatures getMoneyFeatures = GetMoneyFeatures(_repository);

  static final GetConfettiBurst getConfettiBurst = GetConfettiBurst(_repository);
}
