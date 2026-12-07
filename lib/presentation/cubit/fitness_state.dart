import 'package:equatable/equatable.dart';
import '../../domain/entities/header_entity.dart';
import '../../domain/entities/todays_challenge_entity.dart';
import '../../domain/entities/featured_plan_entity.dart';
import '../../domain/entities/workout_program_entity.dart';
import '../../domain/entities/workout_filter_entity.dart';
import '../../domain/entities/gym_entity.dart';

enum SortOption {
  none,
  durationAsc,
  durationDesc,
  caloriesAsc,
  caloriesDesc,
  titleAsc,
}

abstract class FitnessState extends Equatable {
  const FitnessState();

  @override
  List<Object?> get props => [];
}

class FitnessInitial extends FitnessState {}

class FitnessLoading extends FitnessState {}

class FitnessError extends FitnessState {
  final String message;

  const FitnessError(this.message);

  @override
  List<Object?> get props => [message];
}

class FitnessEmpty extends FitnessState {
  final String message;
  final String searchQuery;
  final String selectedFilterId;

  const FitnessEmpty({
    required this.message,
    this.searchQuery = '',
    this.selectedFilterId = 'all',
  });

  @override
  List<Object?> get props => [message, searchQuery, selectedFilterId];
}

class FitnessSuccess extends FitnessState {
  final HeaderEntity header;
  final TodaysChallengeEntity todaysChallenge;
  final List<FeaturedPlanEntity> featuredPlans;
  final List<WorkoutFilterEntity> filters;
  final List<WorkoutProgramEntity> workoutPrograms;
  final GymEntity gym;

  final String searchQuery;
  final String selectedFilterId;
  final SortOption sortOption;
  final bool showFavoritesOnly;

  const FitnessSuccess({
    required this.header,
    required this.todaysChallenge,
    required this.featuredPlans,
    required this.filters,
    required this.workoutPrograms,
    required this.gym,
    this.searchQuery = '',
    this.selectedFilterId = 'all',
    this.sortOption = SortOption.none,
    this.showFavoritesOnly = false,
  });

  /// Computes displayed workouts list based on active filters, search & sort.
  List<WorkoutProgramEntity> get filteredWorkouts {
    List<WorkoutProgramEntity> result = List.from(workoutPrograms);

    if (selectedFilterId != 'all') {
      result = result.where((item) {
        final categoryLower = selectedFilterId.toLowerCase();
        return item.title.toLowerCase().contains(categoryLower);
      }).toList();
    }

    if (searchQuery.trim().isNotEmpty) {
      final queryLower = searchQuery.trim().toLowerCase();
      result = result.where((item) {
        return item.title.toLowerCase().contains(queryLower);
      }).toList();
    }

    if (showFavoritesOnly) {
      result = result.where((item) => item.isFavorite).toList();
    }

    switch (sortOption) {
      case SortOption.durationAsc:
        result.sort((a, b) => a.durationMinutes.compareTo(b.durationMinutes));
        break;
      case SortOption.durationDesc:
        result.sort((a, b) => b.durationMinutes.compareTo(a.durationMinutes));
        break;
      case SortOption.caloriesAsc:
        result.sort((a, b) => a.calories.compareTo(b.calories));
        break;
      case SortOption.caloriesDesc:
        result.sort((a, b) => b.calories.compareTo(a.calories));
        break;
      case SortOption.titleAsc:
        result.sort((a, b) => a.title.compareTo(b.title));
        break;
      case SortOption.none:
        break;
    }

    return result;
  }

  int get totalFavoritesCount {
    int count = workoutPrograms.where((w) => w.isFavorite).length;
    count += featuredPlans.where((p) => p.isFavorite).length;
    if (gym.isFavorite) count += 1;
    return count;
  }

  FitnessSuccess copyWith({
    HeaderEntity? header,
    TodaysChallengeEntity? todaysChallenge,
    List<FeaturedPlanEntity>? featuredPlans,
    List<WorkoutFilterEntity>? filters,
    List<WorkoutProgramEntity>? workoutPrograms,
    GymEntity? gym,
    String? searchQuery,
    String? selectedFilterId,
    SortOption? sortOption,
    bool? showFavoritesOnly,
  }) {
    return FitnessSuccess(
      header: header ?? this.header,
      todaysChallenge: todaysChallenge ?? this.todaysChallenge,
      featuredPlans: featuredPlans ?? this.featuredPlans,
      filters: filters ?? this.filters,
      workoutPrograms: workoutPrograms ?? this.workoutPrograms,
      gym: gym ?? this.gym,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedFilterId: selectedFilterId ?? this.selectedFilterId,
      sortOption: sortOption ?? this.sortOption,
      showFavoritesOnly: showFavoritesOnly ?? this.showFavoritesOnly,
    );
  }

  @override
  List<Object?> get props => [
        header,
        todaysChallenge,
        featuredPlans,
        filters,
        workoutPrograms,
        gym,
        searchQuery,
        selectedFilterId,
        sortOption,
        showFavoritesOnly,
      ];
}
