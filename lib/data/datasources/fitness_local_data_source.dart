import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/fitness_data_model.dart';

abstract class FitnessLocalDataSource {
  Future<FitnessDataModel> getFitnessDataFromAssets();
}

class FitnessLocalDataSourceImpl implements FitnessLocalDataSource {
  final String assetPath;

  FitnessLocalDataSourceImpl({this.assetPath = 'assets/data/lab_v3.json'});

  @override
  Future<FitnessDataModel> getFitnessDataFromAssets() async {
    final String jsonString = await rootBundle.loadString(assetPath);
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    return FitnessDataModel.fromJson(jsonMap);
  }
}
