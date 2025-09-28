class ToolCall {
  final String toolName;
  final Map<String, dynamic>? args;
  final String status; // running, success, error
  final String? result;

  ToolCall({
    required this.toolName,
    this.args,
    required this.status,
    this.result,
  });
}
