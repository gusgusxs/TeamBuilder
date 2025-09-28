import 'dart:math';

class RandomTool {
  String run(String input) {
    final rand = Random();
    if (input.contains("ตัวเลข")) {
      final match = RegExp(r'(\d+)-(\d+)').firstMatch(input);
      if (match != null) {
        final min = int.parse(match.group(1)!);
        final max = int.parse(match.group(2)!);
        final num = min + rand.nextInt(max - min + 1);
        return "ได้เลข $num";
      }
    }
    final list = ["สวัสดี", "โชคดี", "สุขสันต์"];
    return list[rand.nextInt(list.length)];
  }
}
