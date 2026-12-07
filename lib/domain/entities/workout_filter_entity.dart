import 'package:equatable/equatable.dart';

class WorkoutFilterEntity extends Equatable {
  final String id;
  final String name;
  final bool selected;
  final String? iconUrl;

  const WorkoutFilterEntity({
    required this.id,
    required this.name,
    required this.selected,
    this.iconUrl,
  });

  WorkoutFilterEntity copyWith({bool? selected}) {
    return WorkoutFilterEntity(
      id: id,
      name: name,
      selected: selected ?? this.selected,
      iconUrl: iconUrl,
    );
  }

  @override
  List<Object?> get props => [id, name, selected, iconUrl];
}
