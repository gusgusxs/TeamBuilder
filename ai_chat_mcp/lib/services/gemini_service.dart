import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  final String _apiKey = dotenv.env['GEMINI_API_KEY'] ?? "";
  final String _url =
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent";

  Future<String> chat(String message) async {
    if (_apiKey.isEmpty) {
      return "⚠️ GEMINI_API_KEY not found. Please check your .env file.";
    }

    try {
      final response = await http.post(
        Uri.parse("$_url?key=$_apiKey"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": message}
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data['candidates'][0]['content']['parts'][0]['text'];
        return text ?? "⚠️ No response text from Gemini.";
      } else {
        return "❌ Error: ${response.statusCode} ${response.body}";
      }
    } catch (e) {
      return "❌ Exception: $e";
    }
  }
}
