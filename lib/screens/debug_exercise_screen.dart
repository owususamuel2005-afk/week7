import 'package:flutter/material.dart';
import 'package:week6_app/data/sample_data.dart';
import 'package:week6_app/screens/chat_detail_screen.dart';

class DebugExerciseScreen extends StatelessWidget {
  const DebugExerciseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Debug Exercise')),
      body: ListView.builder(
        itemCount: sampleChats.length,
        itemBuilder: (context, i) {
          final chat = sampleChats[i];
          final  initial;
          if (chat.name.isNotEmpty) {
            initial = chat.name[0].toUpperCase();
          } else {
            initial = '?';
          }

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ListTile(
              // FIXED 1: Navigate to ChatDetailScreen when tapped
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChatDetailScreen(chat: chat),
                  ),
                );
              },
              leading: CircleAvatar(
                backgroundColor: Colors.blue[700],
                child: Text(
                  initial,
                  style: const TextStyle(color: Colors.white),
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
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _formatTime(chat.lastTime),
                    style: const TextStyle(fontSize: 12),
                  ),
                  // FIXED 2: Only show the unread badge when unreadCount > 0
                  if (chat.unreadCount > 0)
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue[700],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${chat.unreadCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // FIXED 3: Pad hours and minutes with leading zeros (e.g., "09:05")
  String _formatTime(DateTime t) {
    final hours = t.hour.toString().padLeft(2, '0');
    final minutes = t.minute.toString().padLeft(2, '0');
    return '$hours:$minutes';
  }
}
