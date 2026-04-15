import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  /// Parse safely from string
  static DateTime? parse(String? date) {
    if (date == null || date.isEmpty) return null;

    try {
      return DateTime.parse(date);
    } catch (_) {
      return null;
    }
  }

  /// Format DateTime → String
  static String format(
      DateTime? date, {
        String pattern = 'dd MMM yyyy',
      }) {
    if (date == null) return '';

    return DateFormat(pattern).format(date);
  }

  /// API format (ISO)
  static String toApi(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  /// Full readable
  static String full(DateTime? date) {
    if (date == null) return '';

    return DateFormat('EEEE, dd MMMM yyyy').format(date);
  }

  /// Time format
  static String time(DateTime? date) {
    if (date == null) return '';

    return DateFormat('hh:mm a').format(date);
  }

  /// Date + Time
  static String dateTime(DateTime? date) {
    if (date == null) return '';

    return DateFormat('dd MMM yyyy, hh:mm a').format(date);
  }

  /// Relative (simple)
  static String timeAgo(DateTime? date) {
    if (date == null) return '';

    final diff = DateTime.now().difference(date);

    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return '${diff.inHours} hr ago';
    if (diff.inDays < 7) return '${diff.inDays} days ago';

    return format(date);
  }
}