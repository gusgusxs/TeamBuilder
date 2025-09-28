import 'package:intl/intl.dart';

class TimeTool {
  String now() {
    final now = DateTime.now();
    return DateFormat("dd/MM/yyyy HH:mm:ss").format(now);
  }
}
