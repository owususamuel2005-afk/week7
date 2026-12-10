import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isMe;
  final DateTime timestamp;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isMe,
    required this.timestamp,
  });

  // Helper method to format the DateTime into "HH:MM" (e.g., "09:05").
  String _formatTimestamp(DateTime time) {
    final hours = time.hour.toString().padLeft(2, '0');
    final minutes = time.minute.toString().padLeft(2, '0');
    return '$hours:$minutes';
  }

  @override
  Widget build(BuildContext context) {
    // Access the Material 3 theme and color scheme.
    final colorScheme = Theme.of(context).colorScheme;

    // Align positions the bubble on the right if sent by the user, or left otherwise.
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      // ConstrainedBox caps the maximum width at 75% of the screen so long text wraps cleanly.
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        // Container adds outer spacing, background color, and fully rounded pill/bubble corners.
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            // Light green for sent messages; Material 3 surfaceContainerHighest (light gray) for received.
            color: isMe
                ? Colors.lightGreen.shade100
                : colorScheme.surfaceContainerHighest,
            // BorderRadius.circular(20) gives smooth, fully rounded corners even on multi-line text.
            borderRadius: BorderRadius.circular(20),
          ),
          // Column stacks the message text above the timestamp.
          child: Column(
            crossAxisAlignment:
                isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Text displays the message content and wraps automatically inside ConstrainedBox.
              Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isMe
                          ? Colors.green.shade900
                          : colorScheme.onSurface,
                    ),
              ),
              // SizedBox creates a small vertical gap between the message and the timestamp.
              const SizedBox(height: 4),
              // Text displays the formatted "HH:MM" timestamp in a smaller, subtle Material 3 label style.
              Text(
                _formatTimestamp(timestamp),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: isMe
                          ? Colors.green.shade800
                          : colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
