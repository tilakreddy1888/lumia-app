enum MessageType { text, snap, voiceSnap, sticker, disappearing }

enum SnapExpiry { tenSeconds, oneHour, twentyFourHours, custom }

class ChatConversation {
  final String id;
  final String friendName;
  final String friendAvatar;
  final String lastMessage;
  final DateTime lastMessageTime;
  final bool isUnread;
  final bool isOnline;
  final int unreadCount;
  final bool hasScreenshotAlert;

  const ChatConversation({
    required this.id,
    required this.friendName,
    this.friendAvatar = '',
    required this.lastMessage,
    required this.lastMessageTime,
    this.isUnread = false,
    this.isOnline = false,
    this.unreadCount = 0,
    this.hasScreenshotAlert = false,
  });
}

class ChatMessage {
  final String id;
  final String senderId;
  final String content;
  final MessageType type;
  final DateTime sentAt;
  final bool isMe;
  final bool isRead;
  final bool isReplayed;
  final int? expirySeconds;
  final bool isDisappearing;

  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.content,
    this.type = MessageType.text,
    required this.sentAt,
    this.isMe = false,
    this.isRead = false,
    this.isReplayed = false,
    this.expirySeconds,
    this.isDisappearing = false,
  });
}
