import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_fitness_data_usecase.dart';
import '../../domain/entities/workout_program_entity.dart';
import 'fitness_state.dart';

class FitnessCubit extends Cubit<FitnessState> {
  final GetFitnessDataUseCase getFitnessDataUseCase;

  FitnessCubit(this.getFitnessDataUseCase) : super(FitnessInitial());

  /// Fetches data asynchronously via Clean Architecture UseCase.
  Future<void> fetchFitnessData({
    bool simulateError = false,
    bool simulateEmpty = false,
    bool forceRemote = false,
  }) async {
    emit(FitnessLoading());
    try {
      if (simulateEmpty) {
        await Future.delayed(const Duration(milliseconds: 600));
        emit(const FitnessEmpty(message: 'Nu există date disponibile.'));
        return;
      }

      final data = await getFitnessDataUseCase.execute(
        simulateError: simulateError,
        forceRemote: forceRemote,
      );

      emit(FitnessSuccess(
        header: data.header,
        todaysChallenge: data.todaysChallenge,
        featuredPlans: data.featuredPlans,
        filters: data.filters,
        workoutPrograms: data.workoutPrograms,
        gym: data.gym,
      ));
    } catch (e) {
      emit(FitnessError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  void updateSearchQuery(String query) {
    final currentState = state;
    if (currentState is FitnessSuccess) {
      emit(currentState.copyWith(searchQuery: query));
    }
  }

  void selectFilter(String filterId) {
    final currentState = state;
    if (currentState is FitnessSuccess) {
      final updatedFilters = currentState.filters.map((f) {
        return f.copyWith(selected: f.id == filterId);
      }).toList();

      emit(currentState.copyWith(
        selectedFilterId: filterId,
        filters: updatedFilters,
      ));
    }
  }

  void updateSortOption(SortOption option) {
    final currentState = state;
    if (currentState is FitnessSuccess) {
      emit(currentState.copyWith(sortOption: option));
    }
  }

  void toggleFavoriteWorkout(String workoutId) {
    final currentState = state;
    if (currentState is FitnessSuccess) {
      final updatedPrograms = currentState.workoutPrograms.map((workout) {
        if (workout.id == workoutId) {
          return workout.copyWith(isFavorite: !workout.isFavorite);
        }
        return workout;
      }).toList();

      emit(currentState.copyWith(workoutPrograms: updatedPrograms));
    }
  }

  void toggleFavoritePlan(String planId) {
    final currentState = state;
    if (currentState is FitnessSuccess) {
      final updatedPlans = currentState.featuredPlans.map((plan) {
        if (plan.id == planId) {
          return plan.copyWith(isFavorite: !plan.isFavorite);
        }
        return plan;
      }).toList();

      emit(currentState.copyWith(featuredPlans: updatedPlans));
    }
  }

  void toggleFavoriteGym() {
    final currentState = state;
    if (currentState is FitnessSuccess) {
      final updatedGym = currentState.gym.copyWith(
        isFavorite: !currentState.gym.isFavorite,
      );
      emit(currentState.copyWith(gym: updatedGym));
    }
  }

  void toggleGymDescription() {
    final currentState = state;
    if (currentState is FitnessSuccess) {
      final updatedGym = currentState.gym.copyWith(
        descriptionExpanded: !currentState.gym.descriptionExpanded,
      );
      emit(currentState.copyWith(gym: updatedGym));
    }
  }

  void addWorkoutProgram(WorkoutProgramEntity newWorkout) {
    final currentState = state;
    if (currentState is FitnessSuccess) {
      final updated = List<WorkoutProgramEntity>.from(currentState.workoutPrograms)
        ..insert(0, newWorkout);
      emit(currentState.copyWith(workoutPrograms: updated));
    }
  }

  void removeWorkoutProgram(String workoutId) {
    final currentState = state;
    if (currentState is FitnessSuccess) {
      final updated = currentState.workoutPrograms.where((w) => w.id != workoutId).toList();
      emit(currentState.copyWith(workoutPrograms: updated));
    }
  }
}
