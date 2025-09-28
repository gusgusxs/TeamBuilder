import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/chat_message.dart';
import '../services/mcp_server.dart';
import '../services/gemini_service.dart';

class ChatProvider extends ChangeNotifier {
  final List<ChatMessage> _messages = [
    ChatMessage(
      id: const Uuid().v4(),
      content: "👋 สวัสดี! พิมพ์ข้อความเพื่อเริ่มคุยกับ AI ได้เลย",
      type: MessageType.ai,
      timestamp: DateTime.now(),
    )
  ];

  final _uuid = const Uuid();
  final _mcp = MCPServer();
  final _gemini = GeminiService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<ChatMessage> get messages => List.unmodifiable(_messages);

  Future<void> sendMessage(String text) async {
    // เพิ่มข้อความผู้ใช้
    final userMsg = ChatMessage(
      id: _uuid.v4(),
      content: text,
      type: MessageType.user,
      timestamp: DateTime.now(),
    );
    _messages.add(userMsg);
    notifyListeners();

    // แสดงสถานะกำลังคิด
    _isLoading = true;
    notifyListeners();

    try {
      // ตรวจ MCP tools ก่อน
      final toolCall = await _mcp.handleRequest(text);

      if (toolCall.status == "success") {
        _messages.add(ChatMessage(
          id: _uuid.v4(),
          content: "[${toolCall.toolName}] ${toolCall.result}",
          type: MessageType.tool,
          timestamp: DateTime.now(),
        ));
      } else {
        // ถ้าไม่เข้า tools → ใช้ Gemini
        final aiReply = await _gemini.chat(text);
        _messages.add(ChatMessage(
          id: _uuid.v4(),
          content: aiReply,
          type: MessageType.ai,
          timestamp: DateTime.now(),
        ));
      }
    } catch (e) {
      // handle error
      _messages.add(ChatMessage(
        id: _uuid.v4(),
        content: "❌ เกิดข้อผิดพลาด: $e",
        type: MessageType.ai,
        timestamp: DateTime.now(),
      ));
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
