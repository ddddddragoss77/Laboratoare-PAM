import '../../domain/entities/featured_plan_entity.dart';

class FeaturedPlanMetaIconsModel extends FeaturedPlanMetaIconsEntity {
  const FeaturedPlanMetaIconsModel({
    required super.durationIconUrl,
    required super.frequencyIconUrl,
  });

  factory FeaturedPlanMetaIconsModel.fromJson(Map<String, dynamic> json) {
    return FeaturedPlanMetaIconsModel(
      durationIconUrl: json['durationIconUrl'] ?? '',
      frequencyIconUrl: json['frequencyIconUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'durationIconUrl': durationIconUrl,
      'frequencyIconUrl': frequencyIconUrl,
    };
  }
}

class FeaturedPlanModel extends FeaturedPlanEntity {
  const FeaturedPlanModel({
    required super.id,
    required super.title,
    required super.duration,
    required super.frequency,
    required super.actionLabel,
    required super.imageUrl,
    required FeaturedPlanMetaIconsModel super.metaIcons,
    super.isFavorite,
  });

  factory FeaturedPlanModel.fromJson(Map<String, dynamic> json) {
    return FeaturedPlanModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      duration: json['duration'] ?? '',
      frequency: json['frequency'] ?? '',
      actionLabel: json['actionLabel'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      metaIcons: FeaturedPlanMetaIconsModel.fromJson(json['metaIcons'] ?? {}),
      isFavorite: false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'duration': duration,
      'frequency': frequency,
      'actionLabel': actionLabel,
      'imageUrl': imageUrl,
      'metaIcons': (metaIcons as FeaturedPlanMetaIconsModel).toJson(),
    };
  }
}
