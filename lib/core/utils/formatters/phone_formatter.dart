// core/utils/formatters/phone_formatter.dart

class PhoneFormatter {
  PhoneFormatter._();

  /// Clean phone (remove spaces, dashes, etc.)
  static String clean(String? phone) {
    if (phone == null) return '';

    return phone.replaceAll(RegExp(r'[\s\-\(\)]'), '');
  }

  /// Format BD number: 01712345678 → 0171-234-5678
  static String formatBD(String? phone) {
    final cleaned = clean(phone);

    if (cleaned.length != 11) return cleaned;

    return '${cleaned.substring(0, 4)}-'
        '${cleaned.substring(4, 7)}-'
        '${cleaned.substring(7)}';
  }

  /// International format: +8801712345678 → +880 1712-345-678
  static String formatInternational(String? phone) {
    final cleaned = clean(phone);

    if (cleaned.startsWith('+880') && cleaned.length == 14) {
      return '+880 ${cleaned.substring(4, 8)}-'
          '${cleaned.substring(8, 11)}-'
          '${cleaned.substring(11)}';
    }

    return cleaned;
  }

  /// Mask phone number (privacy)
  static String mask(String? phone) {
    final cleaned = clean(phone);

    if (cleaned.length < 6) return cleaned;

    return '${cleaned.substring(0, 3)}****${cleaned.substring(cleaned.length - 3)}';
  }
}