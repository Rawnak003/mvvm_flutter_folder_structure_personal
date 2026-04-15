class PhoneValidator {
  static String? phoneValidator(String? value) {
    final phone = value?.trim() ?? '';

    if (phone.isEmpty) {
      return 'Phone number is required';
    }

    // normalize input (remove spaces, dashes, brackets)
    final cleanedPhone = phone.replaceAll(RegExp(r'[\s\-\(\)]'), '');

    // Bangladesh valid formats:
    // +8801XXXXXXXXX
    // 01XXXXXXXXX
    final regExp = RegExp(r'^(?:\+8801|01)[3-9]\d{8}$');

    if (!regExp.hasMatch(cleanedPhone)) {
      return 'Please enter a valid phone number';
    }

    return null;
  }
}