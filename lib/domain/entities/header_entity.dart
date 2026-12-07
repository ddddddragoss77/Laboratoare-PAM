import 'package:equatable/equatable.dart';

class HeaderNotificationEntity extends Equatable {
  final bool hasUnread;
  final String iconUrl;

  const HeaderNotificationEntity({
    required this.hasUnread,
    required this.iconUrl,
  });

  @override
  List<Object?> get props => [hasUnread, iconUrl];
}

class HeaderEntity extends Equatable {
  final String date;
  final String greeting;
  final HeaderNotificationEntity notification;

  const HeaderEntity({
    required this.date,
    required this.greeting,
    required this.notification,
  });

  @override
  List<Object?> get props => [date, greeting, notification];
}
