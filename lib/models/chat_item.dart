// Model class for chat data
class ChatItem {
  final String id;
  final String name;
  final String message;
  final DateTime timestamp;
  final String avatarColor; // Stored as hex string for serialization
  final int unreadCount;
  final bool isPinned;
  final bool isMuted;
  final bool isOnline;

  const ChatItem({
    required this.id,
    required this.name,
    required this.message,
    required this.timestamp,
    required this.avatarColor,
    this.unreadCount = 0,
    this.isPinned = false,
    this.isMuted = false,
    this.isOnline = false,
  });

  // Create a copy with modified fields (immutable pattern)
  ChatItem copyWith({
    String? id,
    String? name,
    String? message,
    DateTime? timestamp,
    String? avatarColor,
    int? unreadCount,
    bool? isPinned,
    bool? isMuted,
    bool? isOnline,
  }) {
    return ChatItem(
      id: id ?? this.id,
      name: name ?? this.name,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
      avatarColor: avatarColor ?? this.avatarColor,
      unreadCount: unreadCount ?? this.unreadCount,
      isPinned: isPinned ?? this.isPinned,
      isMuted: isMuted ?? this.isMuted,
      isOnline: isOnline ?? this.isOnline,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChatItem && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
