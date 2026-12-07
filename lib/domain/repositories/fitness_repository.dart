import '../entities/fitness_data_entity.dart';

abstract class FitnessRepository {
  /// Fetches fitness data via REST Web Service HTTP API or local JSON fallback.
  Future<FitnessDataEntity> getFitnessData({
    bool simulateError = false,
    bool forceRemote = false,
  });

  /// Transmits new workout program entity over REST HTTP POST.
  Future<bool> postWorkoutProgram(Map<String, dynamic> workoutJson);
}
