class LumiaUser {
  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final int snapScore;
  final String mood;
  final bool isPremium;
  final bool isOnline;
  final DateTime lastActive;

  const LumiaUser({
    required this.id,
    required this.name,
    required this.username,
    this.avatarUrl = '',
    this.snapScore = 0,
    this.mood = 'chill',
    this.isPremium = false,
    this.isOnline = false,
    required this.lastActive,
  });
}

class Friend {
  final LumiaUser user;
  final int streakCount;
  final bool isStreakActive;
  final DateTime? streakExpiresAt;
  final bool isBestFriend;
  final String? lastSnapType;

  const Friend({
    required this.user,
    this.streakCount = 0,
    this.isStreakActive = false,
    this.streakExpiresAt,
    this.isBestFriend = false,
    this.lastSnapType,
  });
}

class FriendRequest {
  final LumiaUser user;
  final DateTime sentAt;
  final int mutualFriends;

  const FriendRequest({
    required this.user,
    required this.sentAt,
    this.mutualFriends = 0,
  });
}
