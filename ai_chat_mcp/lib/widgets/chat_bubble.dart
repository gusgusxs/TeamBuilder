import 'package:flutter/material.dart';
import '../models/chat_message.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage msg;
  const ChatBubble({super.key, required this.msg});

  @override
  Widget build(BuildContext context) {
    final align = msg.type == MessageType.user ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final color = msg.type == MessageType.user
        ? Colors.blue[100]
        : msg.type == MessageType.tool
            ? Colors.green[100]
            : Colors.grey[300];

    return Column(
      crossAxisAlignment: align,
      children: [
        Container(
          margin: const EdgeInsets.all(6),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(msg.content),
        ),
      ],
    );
  }
}
