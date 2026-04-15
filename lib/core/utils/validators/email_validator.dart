class EmailValidator {
  String? emailValidator(String? value) {
    final email = value?.trim() ?? '';

    if (email.isEmpty) {
      return 'Email is required';
    }

    final regEx = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9-]+\.[a-zA-Z]{2,}$');

    if (!regEx.hasMatch(email)) {
      return 'Please enter a valid email address';
    }

    return null;
  }
}