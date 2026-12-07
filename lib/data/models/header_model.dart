import '../../domain/entities/header_entity.dart';

class HeaderNotificationModel extends HeaderNotificationEntity {
  const HeaderNotificationModel({
    required super.hasUnread,
    required super.iconUrl,
  });

  factory HeaderNotificationModel.fromJson(Map<String, dynamic> json) {
    return HeaderNotificationModel(
      hasUnread: json['hasUnread'] ?? false,
      iconUrl: json['iconUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hasUnread': hasUnread,
      'iconUrl': iconUrl,
    };
  }
}

class HeaderModel extends HeaderEntity {
  const HeaderModel({
    required super.date,
    required super.greeting,
    required HeaderNotificationModel super.notification,
  });

  factory HeaderModel.fromJson(Map<String, dynamic> json) {
    return HeaderModel(
      date: json['date'] ?? '',
      greeting: json['greeting'] ?? '',
      notification: HeaderNotificationModel.fromJson(json['notification'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'greeting': greeting,
      'notification': (notification as HeaderNotificationModel).toJson(),
    };
  }
}
