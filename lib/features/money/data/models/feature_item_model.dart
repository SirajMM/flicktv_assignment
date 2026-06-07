import '../../domain/entities/feature_icon_type.dart';
import '../../domain/entities/feature_item.dart';

class FeatureItemModel {
  final FeatureIconType icon;
  final String title;
  final String subtitle;

  const FeatureItemModel({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  FeatureItem toEntity() =>
      FeatureItem(icon: icon, title: title, subtitle: subtitle);
}
