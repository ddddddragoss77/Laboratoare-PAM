import 'package:flutter_test/flutter_test.dart';
import 'package:lab3/core/network/api_client.dart';
import 'package:lab3/data/datasources/fitness_remote_data_source.dart';
import 'package:lab3/data/datasources/fitness_local_data_source.dart';
import 'package:lab3/data/repositories/fitness_repository_impl.dart';
import 'package:lab3/domain/usecases/get_fitness_data_usecase.dart';

void main() {
  group('Clean Architecture & REST API Tests', () {
    test('FitnessRemoteDataSource URLs are configured correctly', () {
      final apiClient = ApiClient();
      final remoteDataSource = FitnessRemoteDataSourceImpl(apiClient: apiClient);

      expect(remoteDataSource.feedUrl, 'https://test-api-jlbn.onrender.com/lab2026/v3/feed');
      expect(remoteDataSource.detailsUrl, 'https://test-api-jlbn.onrender.com/lab2026/v3/feed/details');
    });

    test('FitnessRepositoryImpl delegates execution to GetFitnessDataUseCase', () {
      final apiClient = ApiClient();
      final remoteDataSource = FitnessRemoteDataSourceImpl(apiClient: apiClient);
      final localDataSource = FitnessLocalDataSourceImpl();
      final repository = FitnessRepositoryImpl(
        remoteDataSource: remoteDataSource,
        localDataSource: localDataSource,
      );
      final useCase = GetFitnessDataUseCase(repository);

      expect(useCase.repository, repository);
    });
      test('Date reale din API: feed + details sunt deserializate in entitati', () async {
      final remote = FitnessRemoteDataSourceImpl(apiClient: ApiClient());
      final data = await remote.getFitnessDataFromRemote();

      expect(data.header.greeting, isNotEmpty);
      expect(data.todaysChallenge.total, greaterThan(0));
      expect(data.featuredPlans, isNotEmpty);
      expect(data.filters, isNotEmpty);
      expect(data.workoutPrograms, isNotEmpty);
      expect(data.gym.name, isNotEmpty);
      expect(data.gym.amenities, isNotEmpty);
    }, timeout: const Timeout(Duration(seconds: 120)));
  });
}
