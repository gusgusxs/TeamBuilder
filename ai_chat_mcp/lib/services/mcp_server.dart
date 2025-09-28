import '../tools/calculator_tool.dart';
import '../tools/note_tool.dart';
import '../tools/random_tool.dart';
import '../tools/time_tool.dart';
import '../models/tool_call.dart';

class MCPServer {
  final calculator = CalculatorTool();
  final noteManager = NoteTool();
  final randomGen = RandomTool();
  final timeHelper = TimeTool();

  Future<ToolCall> handleRequest(String input) async {
    if (input.contains("คำนวณ") || input.contains("*") || input.contains("+")) {
      final result = calculator.run(input);
      return ToolCall(toolName: "Calculator", status: "success", result: result);
    } else if (input.contains("บันทึกโน้ต")) {
      final note = input.split(":").last.trim();
      final result = noteManager.add(note);
      return ToolCall(toolName: "Note", status: "success", result: result);
    } else if (input.contains("สุ่ม")) {
      final result = randomGen.run(input);
      return ToolCall(toolName: "Random", status: "success", result: result);
    } else if (input.contains("เวลา") || input.contains("วันที่")) {
      final result = timeHelper.now();
      return ToolCall(toolName: "Time", status: "success", result: result);
    }
    return ToolCall(toolName: "None", status: "error", result: "ไม่พบเครื่องมือที่ตรง");
  }
}
