import '../../domain/entities/workout_program_entity.dart';

class WorkoutIconsModel extends WorkoutIconsEntity {
  const WorkoutIconsModel({
    required super.caloriesIconUrl,
    required super.durationIconUrl,
    super.proIconUrl,
  });

  factory WorkoutIconsModel.fromJson(Map<String, dynamic> json) {
    return WorkoutIconsModel(
      caloriesIconUrl: json['caloriesIconUrl'] ?? '',
      durationIconUrl: json['durationIconUrl'] ?? '',
      proIconUrl: json['proIconUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'caloriesIconUrl': caloriesIconUrl,
      'durationIconUrl': durationIconUrl,
      'proIconUrl': proIconUrl,
    };
  }
}

class WorkoutProgramModel extends WorkoutProgramEntity {
  const WorkoutProgramModel({
    required super.id,
    required super.title,
    required super.calories,
    required super.durationMinutes,
    required super.isPro,
    required super.imageUrl,
    required WorkoutIconsModel super.icons,
    super.isFavorite,
  });

  factory WorkoutProgramModel.fromJson(Map<String, dynamic> json) {
    return WorkoutProgramModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      calories: json['calories'] ?? 0,
      durationMinutes: json['durationMinutes'] ?? 0,
      isPro: json['isPro'] ?? false,
      imageUrl: json['imageUrl'] ?? '',
      icons: WorkoutIconsModel.fromJson(json['icons'] ?? {}),
      isFavorite: false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'calories': calories,
      'durationMinutes': durationMinutes,
      'isPro': isPro,
      'imageUrl': imageUrl,
      'icons': (icons as WorkoutIconsModel).toJson(),
    };
  }
}
