enum NotificationType {
  screenshotTaken,
  snapReplayed,
  snapOpened,
  streakExpiring,
  streakLost,
  friendRequest,
  newSnap,
}

class LumiaNotification {
  final String id;
  final NotificationType type;
  final String title;
  final String body;
  final String? friendName;
  final String? friendAvatar;
  final DateTime createdAt;
  final bool isRead;

  const LumiaNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    this.friendName,
    this.friendAvatar,
    required this.createdAt,
    this.isRead = false,
  });

  String get icon {
    switch (type) {
      case NotificationType.screenshotTaken:
        return '⚠️';
      case NotificationType.snapReplayed:
        return '🔄';
      case NotificationType.snapOpened:
        return '👀';
      case NotificationType.streakExpiring:
        return '🔥';
      case NotificationType.streakLost:
        return '💔';
      case NotificationType.friendRequest:
        return '👋';
      case NotificationType.newSnap:
        return '📸';
    }
  }
}
