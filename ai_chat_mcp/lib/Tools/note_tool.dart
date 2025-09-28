class NoteTool {
  final List<String> notes = [];

  String add(String note) {
    notes.add(note);
    return "บันทึกโน้ตแล้ว: $note";
  }

  String list() => notes.isEmpty ? "ยังไม่มีโน้ต" : notes.join("\n");
}
