class CalculatorTool {
  String run(String input) {
    try {
      final expr = input.replaceAll("คำนวณ", "").trim();
      final result = _eval(expr);
      return "ผลลัพธ์คือ $result";
    } catch (e) {
      return "Error: $e";
    }
  }

  num _eval(String expr) {
    // ตัวอย่างง่ายๆ: แยกตาม +, * (ไม่รองรับซับซ้อนมาก)
    if (expr.contains("+")) {
      final parts = expr.split("+");
      return parts.map((e) => _eval(e)).reduce((a, b) => a + b);
    } else if (expr.contains("*")) {
      final parts = expr.split("*");
      return parts.map((e) => _eval(e)).reduce((a, b) => a * b);
    }
    return num.parse(expr.trim());
  }
}
