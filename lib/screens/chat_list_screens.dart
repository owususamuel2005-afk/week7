import 'package:flutter/material.dart';

import '../models/chat_models.dart';
import 'chat_detail_screen.dart';

const Color kPrimary = Color(0xFF0F766E);

const List<ChatSummary> _chats = [];

class ChatListScreen extends StatelessWidget {
  final dynamic sampleData;

  const ChatListScreen({super.key, this.sampleData});

  @override
  Widget build(BuildContext context) {
    final chats = sampleData?.chats ?? _chats;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
      ),
      body: chats.isEmpty
          ? const Center(child: Text('No chats yet'))
          : ListView.builder(
              itemCount: chats.length,
              itemBuilder: (context, i) => _ChatTile(chat: chats[i]),
            ),
    );
  }
}

class _ChatTile extends StatelessWidget {
  final ChatSummary chat;
  const _ChatTile({required this.chat});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ChatDetailScreen(chat: chat)),
        ),
        leading: CircleAvatar(
          backgroundColor: kPrimary,
          child: Text(
            chat.avatarInitial,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          chat.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          chat.lastMessage,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              _formatTime(chat.lastTime),
              style: TextStyle(
                fontSize: 12,
                color: chat.unreadCount > 0 ? kPrimary : Colors.grey,
                fontWeight: chat.unreadCount > 0
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 4),
            if (chat.unreadCount > 0)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: kPrimary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${chat.unreadCount}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime t) {
    final diff = DateTime.now().difference(t);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    if (diff.inDays < 7) return '${diff.inDays}d';
    return '${t.day}/${t.month}';
  }
}
