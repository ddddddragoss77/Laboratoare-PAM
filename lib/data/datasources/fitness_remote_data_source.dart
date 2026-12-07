import 'dart:convert';
import '../../core/network/api_client.dart';
import '../models/fitness_data_model.dart';

abstract class FitnessRemoteDataSource {
  Future<FitnessDataModel> getFitnessDataFromRemote();
  Future<bool> postWorkoutProgramToRemote(Map<String, dynamic> workoutData);
}

class FitnessRemoteDataSourceImpl implements FitnessRemoteDataSource {
  final ApiClient apiClient;

  // Endpoint REST API (e.g. mockapi, jsonplaceholder or live API)
  final String apiUrl;

  FitnessRemoteDataSourceImpl({
    required this.apiClient,
    this.apiUrl = 'https://api.jsonbin.io/v3/b/65b12345678', // Example REST API URL
  });

  @override
  Future<FitnessDataModel> getFitnessDataFromRemote() async {
    try {
      final responseJson = await apiClient.get(apiUrl);

      Map<String, dynamic> jsonMap;
      if (responseJson is Map<String, dynamic>) {
        jsonMap = responseJson.containsKey('record')
            ? responseJson['record'] as Map<String, dynamic>
            : responseJson;
      } else {
        jsonMap = json.decode(responseJson.toString());
      }

      return FitnessDataModel.fromJson(jsonMap);
    } catch (e) {
      // If remote HTTP API is unreachable or fails, propagate error or handle in repository
      rethrow;
    }
  }

  @override
  Future<bool> postWorkoutProgramToRemote(Map<String, dynamic> workoutData) async {
    final response = await apiClient.post(apiUrl, body: workoutData);
    return response != null;
  }
}
