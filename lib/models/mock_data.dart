import 'user.dart';
import 'chat.dart';
import 'notification.dart';

class MockData {
  static final List<Friend> friends = [
    Friend(
      user: LumiaUser(
        id: '1', name: 'Alex Rivera', username: '@alex_r',
        snapScore: 45230, mood: 'happy', isOnline: true,
        lastActive: DateTime.now().subtract(const Duration(minutes: 2)),
      ),
      streakCount: 126, isStreakActive: true, isBestFriend: true,
      streakExpiresAt: DateTime.now().add(const Duration(hours: 8)),
      lastSnapType: 'photo',
    ),
    Friend(
      user: LumiaUser(
        id: '2', name: 'Mia Chen', username: '@mia_c',
        snapScore: 78450, mood: 'chill', isOnline: true,
        lastActive: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      streakCount: 89, isStreakActive: true, isBestFriend: true,
      streakExpiresAt: DateTime.now().add(const Duration(hours: 12)),
      lastSnapType: 'video',
    ),
    Friend(
      user: LumiaUser(
        id: '3', name: 'Jordan Blake', username: '@jblake',
        snapScore: 32100, mood: 'busy', isOnline: false,
        lastActive: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      streakCount: 45, isStreakActive: true,
      streakExpiresAt: DateTime.now().add(const Duration(hours: 2)),
      lastSnapType: 'photo',
    ),
    Friend(
      user: LumiaUser(
        id: '4', name: 'Sofia Martinez', username: '@sofia_m',
        snapScore: 56780, mood: 'happy', isOnline: true,
        lastActive: DateTime.now().subtract(const Duration(minutes: 10)),
      ),
      streakCount: 234, isStreakActive: true, isBestFriend: true,
      streakExpiresAt: DateTime.now().add(const Duration(hours: 18)),
      lastSnapType: 'photo',
    ),
    Friend(
      user: LumiaUser(
        id: '5', name: 'Liam Parker', username: '@liam_p',
        snapScore: 12450, mood: 'chill', isOnline: false,
        lastActive: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      streakCount: 0, isStreakActive: false,
      lastSnapType: 'snap',
    ),
    Friend(
      user: LumiaUser(
        id: '6', name: 'Emma Wilson', username: '@emma_w',
        snapScore: 91200, mood: 'happy', isOnline: true,
        lastActive: DateTime.now(),
      ),
      streakCount: 67, isStreakActive: true,
      streakExpiresAt: DateTime.now().add(const Duration(hours: 6)),
      lastSnapType: 'video',
    ),
    Friend(
      user: LumiaUser(
        id: '7', name: 'Noah Kim', username: '@noah_k',
        snapScore: 23567, mood: 'busy', isOnline: false,
        lastActive: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      streakCount: 12, isStreakActive: true,
      streakExpiresAt: DateTime.now().add(const Duration(hours: 4)),
    ),
    Friend(
      user: LumiaUser(
        id: '8', name: 'Ava Thompson', username: '@ava_t',
        snapScore: 67890, mood: 'chill', isOnline: true,
        lastActive: DateTime.now().subtract(const Duration(minutes: 30)),
      ),
      streakCount: 0, isStreakActive: false,
    ),
  ];

  static final List<ChatConversation> conversations = [
    ChatConversation(
      id: '1', friendName: 'Alex Rivera', friendAvatar: '',
      lastMessage: 'Sent a Snap 📸', isOnline: true,
      lastMessageTime: DateTime.now().subtract(const Duration(minutes: 5)),
      isUnread: true, unreadCount: 3, hasScreenshotAlert: true,
    ),
    ChatConversation(
      id: '2', friendName: 'Mia Chen', friendAvatar: '',
      lastMessage: 'Haha that was so funny! 😂', isOnline: true,
      lastMessageTime: DateTime.now().subtract(const Duration(minutes: 15)),
      isUnread: true, unreadCount: 1,
    ),
    ChatConversation(
      id: '3', friendName: 'Jordan Blake', friendAvatar: '',
      lastMessage: 'Voice Snap 🎤', isOnline: false,
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    ChatConversation(
      id: '4', friendName: 'Sofia Martinez', friendAvatar: '',
      lastMessage: 'See you tonight! ✨', isOnline: true,
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 2)),
      isUnread: true, unreadCount: 2,
    ),
    ChatConversation(
      id: '5', friendName: 'Emma Wilson', friendAvatar: '',
      lastMessage: 'New Story posted 📖', isOnline: true,
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    ChatConversation(
      id: '6', friendName: 'Liam Parker', friendAvatar: '',
      lastMessage: 'Disappearing message...', isOnline: false,
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 5)),
    ),
  ];

  static final List<ChatMessage> sampleMessages = [
    ChatMessage(
      id: 'm1', senderId: '1', content: 'Hey! Check out this sunset 🌅',
      type: MessageType.text, isMe: false, isRead: true,
      sentAt: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    ChatMessage(
      id: 'm2', senderId: 'me', content: 'Wow that looks amazing! 😍',
      type: MessageType.text, isMe: true, isRead: true,
      sentAt: DateTime.now().subtract(const Duration(minutes: 28)),
    ),
    ChatMessage(
      id: 'm3', senderId: '1', content: '📸 Snap',
      type: MessageType.snap, isMe: false, isRead: true, isReplayed: true,
      expirySeconds: 10,
      sentAt: DateTime.now().subtract(const Duration(minutes: 25)),
    ),
    ChatMessage(
      id: 'm4', senderId: 'me', content: 'I need to visit that place!',
      type: MessageType.text, isMe: true, isRead: true,
      sentAt: DateTime.now().subtract(const Duration(minutes: 20)),
    ),
    ChatMessage(
      id: 'm5', senderId: '1', content: '🎤 Voice Snap',
      type: MessageType.voiceSnap, isMe: false, isRead: false,
      sentAt: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
    ChatMessage(
      id: 'm6', senderId: 'me', content: 'Let\'s plan a trip this weekend',
      type: MessageType.text, isMe: true, isRead: false,
      sentAt: DateTime.now().subtract(const Duration(minutes: 10)),
    ),
    ChatMessage(
      id: 'm7', senderId: '1', content: 'This message will disappear 🤫',
      type: MessageType.disappearing, isMe: false, isRead: false,
      isDisappearing: true, expirySeconds: 30,
      sentAt: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    ChatMessage(
      id: 'm8', senderId: 'me', content: '📸 Snap',
      type: MessageType.snap, isMe: true, isRead: false,
      expirySeconds: 10,
      sentAt: DateTime.now().subtract(const Duration(minutes: 2)),
    ),
  ];

  static final List<FriendRequest> friendRequests = [
    FriendRequest(
      user: LumiaUser(
        id: 'r1', name: 'Zara Ahmed', username: '@zara_a',
        snapScore: 34500, isOnline: true,
        lastActive: DateTime.now(),
      ),
      sentAt: DateTime.now().subtract(const Duration(hours: 1)),
      mutualFriends: 5,
    ),
    FriendRequest(
      user: LumiaUser(
        id: 'r2', name: 'Ethan Clark', username: '@ethan_c',
        snapScore: 12300, isOnline: false,
        lastActive: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      sentAt: DateTime.now().subtract(const Duration(hours: 4)),
      mutualFriends: 3,
    ),
    FriendRequest(
      user: LumiaUser(
        id: 'r3', name: 'Olivia James', username: '@olivia_j',
        snapScore: 67800, isOnline: true,
        lastActive: DateTime.now().subtract(const Duration(minutes: 15)),
      ),
      sentAt: DateTime.now().subtract(const Duration(days: 1)),
      mutualFriends: 8,
    ),
  ];

  static final List<LumiaUser> suggestions = [
    LumiaUser(
      id: 's1', name: 'Lucas Brown', username: '@lucas_b',
      snapScore: 23400, isOnline: true,
      lastActive: DateTime.now(),
    ),
    LumiaUser(
      id: 's2', name: 'Isabella Garcia', username: '@bella_g',
      snapScore: 56700, isOnline: false,
      lastActive: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    LumiaUser(
      id: 's3', name: 'Mason Lee', username: '@mason_l',
      snapScore: 89100, isOnline: true,
      lastActive: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
  ];

  static final List<LumiaNotification> notifications = [
    LumiaNotification(
      id: 'n1', type: NotificationType.screenshotTaken,
      title: 'Screenshot Alert', body: 'Alex took a screenshot of your snap',
      friendName: 'Alex Rivera',
      createdAt: DateTime.now().subtract(const Duration(minutes: 10)),
    ),
    LumiaNotification(
      id: 'n2', type: NotificationType.streakExpiring,
      title: 'Streak Expiring!', body: 'Your streak with Jordan expires in 2 hours!',
      friendName: 'Jordan Blake',
      createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    LumiaNotification(
      id: 'n3', type: NotificationType.snapReplayed,
      title: 'Snap Replayed', body: 'Mia replayed your snap',
      friendName: 'Mia Chen',
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    LumiaNotification(
      id: 'n4', type: NotificationType.snapOpened,
      title: 'Snap Opened', body: 'Sofia opened your snap',
      friendName: 'Sofia Martinez',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    LumiaNotification(
      id: 'n5', type: NotificationType.newSnap,
      title: 'New Snap!', body: 'Emma sent you a snap',
      friendName: 'Emma Wilson',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    LumiaNotification(
      id: 'n6', type: NotificationType.streakLost,
      title: 'Streak Lost', body: 'You lost your 23 day streak with Liam',
      friendName: 'Liam Parker',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    LumiaNotification(
      id: 'n7', type: NotificationType.friendRequest,
      title: 'Friend Request', body: 'Zara wants to add you as a friend',
      friendName: 'Zara Ahmed',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  static final LumiaUser currentUser = LumiaUser(
    id: 'me', name: 'You', username: '@lumia_user',
    snapScore: 125600, mood: 'happy', isPremium: true, isOnline: true,
    lastActive: DateTime.now(),
  );
}
