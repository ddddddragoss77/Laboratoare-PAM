import 'package:equatable/equatable.dart';

class TodaysChallengeEntity extends Equatable {
  final String title;
  final String activity;
  final int completed;
  final int total;
  final double progress;
  final String iconUrl;

  const TodaysChallengeEntity({
    required this.title,
    required this.activity,
    required this.completed,
    required this.total,
    required this.progress,
    required this.iconUrl,
  });

  @override
  List<Object?> get props => [
        title,
        activity,
        completed,
        total,
        progress,
        iconUrl,
      ];
}
