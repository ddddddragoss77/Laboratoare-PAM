import '../entities/fitness_data_entity.dart';
import '../repositories/fitness_repository.dart';

class GetFitnessDataUseCase {
  final FitnessRepository repository;

  GetFitnessDataUseCase(this.repository);

  Future<FitnessDataEntity> execute({
    bool simulateError = false,
    bool forceRemote = false,
  }) {
    return repository.getFitnessData(
      simulateError: simulateError,
      forceRemote: forceRemote,
    );
  }
}
