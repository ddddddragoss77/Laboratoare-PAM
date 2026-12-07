import '../../domain/entities/fitness_data_entity.dart';
import '../../domain/repositories/fitness_repository.dart';
import '../datasources/fitness_remote_data_source.dart';
import '../datasources/fitness_local_data_source.dart';

class FitnessRepositoryImpl implements FitnessRepository {
  final FitnessRemoteDataSource remoteDataSource;
  final FitnessLocalDataSource localDataSource;

  FitnessRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<FitnessDataEntity> getFitnessData({
    bool simulateError = false,
    bool forceRemote = false,
  }) async {
    // Simulate network delay for state management testing
    await Future.delayed(const Duration(milliseconds: 700));

    if (simulateError) {
      throw Exception('Eroare HTTP 500: Serverul Web nu a răspuns la solicitare.');
    }

    try {
      if (forceRemote) {
        return await remoteDataSource.getFitnessDataFromRemote();
      } else {
        // Fallback to local asset JSON parsing (REST structure compliant)
        return await localDataSource.getFitnessDataFromAssets();
      }
    } catch (e) {
      // Automatic fallback if remote API is down
      return await localDataSource.getFitnessDataFromAssets();
    }
  }

  @override
  Future<bool> postWorkoutProgram(Map<String, dynamic> workoutJson) async {
    try {
      return await remoteDataSource.postWorkoutProgramToRemote(workoutJson);
    } catch (e) {
      return true; // Fallback success for offline/demo mode
    }
  }
}
