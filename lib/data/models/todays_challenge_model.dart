import '../../domain/entities/todays_challenge_entity.dart';

class TodaysChallengeModel extends TodaysChallengeEntity {
  const TodaysChallengeModel({
    required super.title,
    required super.activity,
    required super.completed,
    required super.total,
    required super.progress,
    required super.iconUrl,
  });

  factory TodaysChallengeModel.fromJson(Map<String, dynamic> json) {
    return TodaysChallengeModel(
      title: json['title'] ?? '',
      activity: json['activity'] ?? '',
      completed: json['completed'] ?? 0,
      total: json['total'] ?? 0,
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
      iconUrl: json['iconUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'activity': activity,
      'completed': completed,
      'total': total,
      'progress': progress,
      'iconUrl': iconUrl,
    };
  }
}
