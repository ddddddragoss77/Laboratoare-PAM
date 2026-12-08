import 'dart:convert';
import '../../core/network/api_client.dart';
import '../models/fitness_data_model.dart';

abstract class FitnessRemoteDataSource {
  Future<FitnessDataModel> getFitnessDataFromRemote();
  Future<bool> postWorkoutProgramToRemote(Map<String, dynamic> workoutData);
}

class FitnessRemoteDataSourceImpl implements FitnessRemoteDataSource {
  final ApiClient apiClient;

  final String feedUrl;
  final String detailsUrl;

  FitnessRemoteDataSourceImpl({
    required this.apiClient,
    this.feedUrl = 'https://test-api-jlbn.onrender.com/lab2026/v3/feed',
    this.detailsUrl = 'https://test-api-jlbn.onrender.com/lab2026/v3/feed/details',
  });

  @override
  Future<FitnessDataModel> getFitnessDataFromRemote() async {
    final responses = await Future.wait([
      apiClient.get(feedUrl),
      apiClient.get(detailsUrl),
    ]);

    final feedJson = responses[0] is Map<String, dynamic>
        ? responses[0] as Map<String, dynamic>
        : json.decode(responses[0].toString()) as Map<String, dynamic>;

    final detailsJson = responses[1] is Map<String, dynamic>
        ? responses[1] as Map<String, dynamic>
        : json.decode(responses[1].toString()) as Map<String, dynamic>;

    final combinedJson = <String, dynamic>{
      ...feedJson,
      ...detailsJson,
    };

    return FitnessDataModel.fromJson(combinedJson);
  }

  @override
  Future<bool> postWorkoutProgramToRemote(Map<String, dynamic> workoutData) async {
    try {
      final response = await apiClient.post(feedUrl, body: workoutData);
      return response != null;
    } catch (_) {
      return false;
    }
  }
}

