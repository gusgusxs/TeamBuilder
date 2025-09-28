import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chat_provider.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/message_input.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chat = context.watch<ChatProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Chat "),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: chat.messages.isEmpty
                ? const Center(
                    child: Text(
                      "👋 สวัสดี! พิมพ์ข้อความเพื่อเริ่มคุยกับ AI ได้เลย",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: chat.messages.length,
                    itemBuilder: (_, i) => ChatBubble(msg: chat.messages[i]),
                  ),
          ),
          const Divider(height: 1),
          MessageInput(onSend: chat.sendMessage),
        ],
      ),
    );
  }
}
