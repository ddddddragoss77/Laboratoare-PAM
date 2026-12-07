import 'package:equatable/equatable.dart';

class WorkoutIconsEntity extends Equatable {
  final String caloriesIconUrl;
  final String durationIconUrl;
  final String? proIconUrl;

  const WorkoutIconsEntity({
    required this.caloriesIconUrl,
    required this.durationIconUrl,
    this.proIconUrl,
  });

  @override
  List<Object?> get props => [caloriesIconUrl, durationIconUrl, proIconUrl];
}

class WorkoutProgramEntity extends Equatable {
  final String id;
  final String title;
  final int calories;
  final int durationMinutes;
  final bool isPro;
  final String imageUrl;
  final WorkoutIconsEntity icons;
  final bool isFavorite;

  const WorkoutProgramEntity({
    required this.id,
    required this.title,
    required this.calories,
    required this.durationMinutes,
    required this.isPro,
    required this.imageUrl,
    required this.icons,
    this.isFavorite = false,
  });

  WorkoutProgramEntity copyWith({bool? isFavorite}) {
    return WorkoutProgramEntity(
      id: id,
      title: title,
      calories: calories,
      durationMinutes: durationMinutes,
      isPro: isPro,
      imageUrl: imageUrl,
      icons: icons,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        calories,
        durationMinutes,
        isPro,
        imageUrl,
        icons,
        isFavorite,
      ];
}
