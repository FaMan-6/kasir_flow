import 'package:intl/intl.dart';

class DateHelper {
  /// Senin
  String getCurrentDay() {
    return DateFormat('EEEE', 'id_ID').format(DateTime.now());
  }

  /// 04
  static String getCurrentDate() {
    return DateFormat('dd', 'id_ID').format(DateTime.now());
  }

  /// Mei
  static String getCurrentMonth() {
    return DateFormat('MMMM', 'id_ID').format(DateTime.now());
  }

  /// 2026
  static String getCurrentYear() {
    return DateFormat('yyyy', 'id_ID').format(DateTime.now());
  }

  /// Senin, 04 Mei 2026
  String getFullDate() {
    return DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(DateTime.now());
  }

  String dateFormatter(DateTime date) {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);

    final target = DateTime(date.year, date.month, date.day);

    if (target == today) {
      return 'Today';
    } else if (target == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    }

    return DateFormat('dd/MM/yyyy').format(date);
  }

  String timeFormatter(DateTime date) {
    return DateFormat('HH:mm', 'id_ID').format(date);
  }

  String transactionDateFormatter(DateTime date) {
    return DateFormat('dd MMM yyyy, HH:mm', 'id_ID').format(date);
  }
}
