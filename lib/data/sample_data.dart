import '../models/chat_models.dart';

final List<ChatSummary> sampleChats = [
  ChatSummary(name: 'Uncle Kofi', lastMessage: 'Come help me with the car',
    lastTime: DateTime.now().subtract(const Duration(minutes: 9)), unreadCount: 1),
  ChatSummary(name: 'Auntie Rose', lastMessage: 'I sent you something',
    lastTime: DateTime.now().subtract(const Duration(hours: 1)), unreadCount: 0),
  ChatSummary(name: 'Family House', lastMessage: 'Papa: Rent is due',
    lastTime: DateTime.now().subtract(const Duration(hours: 5)), unreadCount: 4),
  ChatSummary(name: 'Cousin Yaw', lastMessage: 'Game tonight?',
    lastTime: DateTime.now().subtract(const Duration(days: 1)), unreadCount: 0),
  ChatSummary(name: 'Granny', lastMessage: 'Praying for you',
    lastTime: DateTime.now().subtract(const Duration(days: 2)), unreadCount: 1),
];

final List<ChatMessage> sampleMessages = [
  ChatMessage(sender: 'Uncle Kofi', text: 'Are you free this evening?',
    sentAt: DateTime.now().subtract(const Duration(hours: 2)), isMe: false),
  ChatMessage(sender: 'You', text: 'Yes, what do you need?',
    sentAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 55)), isMe: true),
  ChatMessage(sender: 'Uncle Kofi', text: 'Help me fix the car',
    sentAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 50)), isMe: false),
  ChatMessage(sender: 'You', text: 'On my way',
    sentAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 45)), isMe: true),
  ChatMessage(sender: 'Uncle Kofi', text: 'Thanks!',
    sentAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 40)), isMe: false),
];