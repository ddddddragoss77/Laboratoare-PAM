import '../../domain/entities/fitness_data_entity.dart';
import 'header_model.dart';
import 'todays_challenge_model.dart';
import 'featured_plan_model.dart';
import 'workout_program_model.dart';
import 'workout_filter_model.dart';
import 'gym_model.dart';

class FitnessDataModel extends FitnessDataEntity {
  FitnessDataModel({
    required HeaderModel header,
    required TodaysChallengeModel todaysChallenge,
    required List<FeaturedPlanModel> featuredPlans,
    required List<WorkoutFilterModel> filters,
    required List<WorkoutProgramModel> workoutPrograms,
    required GymModel gym,
  }) : super(
          header: header,
          todaysChallenge: todaysChallenge,
          featuredPlans: featuredPlans,
          filters: filters,
          workoutPrograms: workoutPrograms,
          gym: gym,
        );

  factory FitnessDataModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> homePage = (json['fitnessHomePage'] is Map<String, dynamic>)
        ? json['fitnessHomePage'] as Map<String, dynamic>
        : json;
    final Map<String, dynamic> gymDetails = (json['fitnessGymDetailsPage'] is Map<String, dynamic>)
        ? json['fitnessGymDetailsPage'] as Map<String, dynamic>
        : json;

    final header = HeaderModel.fromJson(homePage['header'] ?? {});
    final todaysChallenge = TodaysChallengeModel.fromJson(homePage['todaysChallenge'] ?? {});

    final featuredPlansJson = homePage['featuredPlans'] as List<dynamic>? ?? [];
    final featuredPlans = featuredPlansJson.map((e) => FeaturedPlanModel.fromJson(e)).toList();

    final wpSection = homePage['workoutPrograms'] ?? {};
    final filterIconUrlsRaw = wpSection['filterIconUrls'] as Map<String, dynamic>? ?? {};
    final Map<String, String> filterIconUrls = filterIconUrlsRaw.map((k, v) => MapEntry(k, v.toString()));

    final filtersJson = wpSection['filters'] as List<dynamic>? ?? [];
    final filters = filtersJson
        .map((e) => WorkoutFilterModel.fromJson(e, filterIconUrls: filterIconUrls))
        .toList();

    final wpItemsJson = wpSection['items'] as List<dynamic>? ?? [];
    final workoutPrograms = wpItemsJson.map((e) => WorkoutProgramModel.fromJson(e)).toList();

    final gym = GymModel.fromJson(gymDetails['gym'] ?? {});

    return FitnessDataModel(
      header: header,
      todaysChallenge: todaysChallenge,
      featuredPlans: featuredPlans,
      filters: filters,
      workoutPrograms: workoutPrograms,
      gym: gym,
    );
  }
}
