import 'header_entity.dart';
import 'todays_challenge_entity.dart';
import 'featured_plan_entity.dart';
import 'workout_program_entity.dart';
import 'workout_filter_entity.dart';
import 'gym_entity.dart';

class FitnessDataEntity {
  final HeaderEntity header;
  final TodaysChallengeEntity todaysChallenge;
  final List<FeaturedPlanEntity> featuredPlans;
  final List<WorkoutFilterEntity> filters;
  final List<WorkoutProgramEntity> workoutPrograms;
  final GymEntity gym;

  FitnessDataEntity({
    required this.header,
    required this.todaysChallenge,
    required this.featuredPlans,
    required this.filters,
    required this.workoutPrograms,
    required this.gym,
  });
}
