import '../../domain/entities/workout_filter_entity.dart';

class WorkoutFilterModel extends WorkoutFilterEntity {
  const WorkoutFilterModel({
    required super.id,
    required super.name,
    required super.selected,
    super.iconUrl,
  });

  factory WorkoutFilterModel.fromJson(
    Map<String, dynamic> json, {
    Map<String, String>? filterIconUrls,
  }) {
    final id = json['id'] ?? '';
    return WorkoutFilterModel(
      id: id,
      name: json['name'] ?? '',
      selected: json['selected'] ?? false,
      iconUrl: filterIconUrls?[id],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'selected': selected,
      'iconUrl': iconUrl,
    };
  }
}
