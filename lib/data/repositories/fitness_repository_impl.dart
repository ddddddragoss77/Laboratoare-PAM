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
    bool forceRemote = true,
  }) async {
    if (simulateError) {
      throw Exception('Eroare HTTP 500: Serverul Web nu a răspuns la solicitare.');
    }

    try {
      return await remoteDataSource.getFitnessDataFromRemote();
    } catch (e) {
      if (forceRemote) {
        rethrow;
      }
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
