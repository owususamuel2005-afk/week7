// =============================================================================
// ChatMessage — one message in a conversation
// =============================================================================

class ChatMessage {
  final String sender;
  final String text;
  final DateTime sentAt;
  final bool isMe; // true = sent by the current user

  ChatMessage({
    required this.sender,
    required this.text,
    required this.sentAt,
    required this.isMe,
  });
}

// =============================================================================
// ChatSummary — one chat shown in the chat list
// =============================================================================

class ChatSummary {
  final String name;
  final String lastMessage;
  final DateTime lastTime;
  final int unreadCount;

  ChatSummary({
    required this.name,
    required this.lastMessage,
    required this.lastTime,
    required this.unreadCount,
  });

  // First character of the name, uppercased. Used as the avatar initial.
  String get avatarInitial => name.isNotEmpty ? name[0].toUpperCase() : '?';
}
