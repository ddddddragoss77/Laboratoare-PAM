import 'package:equatable/equatable.dart';

class FeaturedPlanMetaIconsEntity extends Equatable {
  final String durationIconUrl;
  final String frequencyIconUrl;

  const FeaturedPlanMetaIconsEntity({
    required this.durationIconUrl,
    required this.frequencyIconUrl,
  });

  @override
  List<Object?> get props => [durationIconUrl, frequencyIconUrl];
}

class FeaturedPlanEntity extends Equatable {
  final String id;
  final String title;
  final String duration;
  final String frequency;
  final String actionLabel;
  final String imageUrl;
  final FeaturedPlanMetaIconsEntity metaIcons;
  final bool isFavorite;

  const FeaturedPlanEntity({
    required this.id,
    required this.title,
    required this.duration,
    required this.frequency,
    required this.actionLabel,
    required this.imageUrl,
    required this.metaIcons,
    this.isFavorite = false,
  });

  FeaturedPlanEntity copyWith({bool? isFavorite}) {
    return FeaturedPlanEntity(
      id: id,
      title: title,
      duration: duration,
      frequency: frequency,
      actionLabel: actionLabel,
      imageUrl: imageUrl,
      metaIcons: metaIcons,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        duration,
        frequency,
        actionLabel,
        imageUrl,
        metaIcons,
        isFavorite,
      ];
}
