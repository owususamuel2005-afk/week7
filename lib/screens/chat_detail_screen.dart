import 'package:flutter/material.dart';
import 'package:week6_app/data/sample_data.dart';
import 'package:week6_app/screens/chat_list_screens.dart';
import '../models/chat_models.dart';

const Color kSentBubble = Color(0xFFB2DFDB);
const Color kReceivedBubble = Color(0xFFE0F2F1);

class ChatDetailScreen extends StatelessWidget {
  final ChatSummary chat;
  const ChatDetailScreen({super.key, required this.chat});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        title: Row(children: [
          CircleAvatar(radius: 16, backgroundColor: Colors.white,
              child: Text(chat.avatarInitial,
                  style: TextStyle(color: kPrimary,
                      fontWeight: FontWeight.bold, fontSize: 14))),
          const SizedBox(width: 12),
          Text(chat.name),
        ]),
      ),
      body: Column(children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: sampleMessages.length,
            itemBuilder: (context, i) => _MessageBubble(message: sampleMessages[i]),
          ),
        ),
        const Padding(
          padding: EdgeInsets.all(8),
          child: Text('Built by YOUR NAME — Variant 1',
              style: TextStyle(fontSize: 10, color: Colors.grey)),
        ),
      ]),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;
  const _MessageBubble({required this.message});
  @override
  Widget build(BuildContext context) {
    final bubble = Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.70),
      decoration: BoxDecoration(
        color: message.isMe ? kSentBubble : kReceivedBubble,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(16), topRight: const Radius.circular(16),
          bottomLeft: Radius.circular(message.isMe ? 16 : 4),
          bottomRight: Radius.circular(message.isMe ? 4 : 16),
        ),
      ),
      child: Row(mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Flexible(child: Text(message.text, style: const TextStyle(fontSize: 15))),
          const SizedBox(width: 8),
          Text(_formatTime(message.sentAt),
              style: TextStyle(fontSize: 10, color: Colors.grey[600])),
        ]),
    );
    if (!message.isMe) {
      return Row(children: [
        CircleAvatar(radius: 14, backgroundColor: kPrimary,
            child: Text(message.sender[0].toUpperCase(),
                style: const TextStyle(color: Colors.white, fontSize: 12))),
        const SizedBox(width: 8),
        Flexible(child: bubble),
      ]);
    }
    return Align(alignment: Alignment.centerRight, child: bubble);
  }

  String _formatTime(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
}