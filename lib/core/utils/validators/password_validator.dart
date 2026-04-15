import '../../constants/enums.dart';

class PasswordValidator {
  PasswordValidator._();

  static const int minLength = 8;

  /// Validate single password
  static PasswordValidationError? validate(String? password) {
    final value = password?.trim() ?? '';

    if (value.isEmpty) {
      return PasswordValidationError.empty;
    }

    if (value.length < minLength) {
      return PasswordValidationError.tooShort;
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return PasswordValidationError.noUppercase;
    }

    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return PasswordValidationError.noLowercase;
    }

    if (!RegExp(r'\d').hasMatch(value)) {
      return PasswordValidationError.noDigit;
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return PasswordValidationError.noSpecialChar;
    }

    return null;
  }

  /// Validate confirm password (match check)
  static PasswordValidationError? validateMatch({
    required String password,
    required String confirmPassword,
  }) {
    final confirm = confirmPassword.trim();

    if (confirm.isEmpty) {
      return PasswordValidationError.notMatched;
    }

    if (password != confirmPassword) {
      return PasswordValidationError.notMatched;
    }

    return null;
  }
}

/// Maps validation errors to user-friendly messages
class PasswordValidationMessage {
  PasswordValidationMessage._();

  static String get(PasswordValidationError error) {
    switch (error) {
      case PasswordValidationError.empty:
        return 'Password is required';

      case PasswordValidationError.tooShort:
        return 'Password must be at least 8 characters';

      case PasswordValidationError.noUppercase:
        return 'Include at least one uppercase letter';

      case PasswordValidationError.noLowercase:
        return 'Include at least one lowercase letter';

      case PasswordValidationError.noDigit:
        return 'Include at least one number';

      case PasswordValidationError.noSpecialChar:
        return 'Include at least one special character';

      case PasswordValidationError.notMatched:
        return 'Passwords do not match';
    }
  }
}

/// Direct UI helper (plug into TextFormField)
class PasswordFormValidator {
  PasswordFormValidator._();

  /// For password field
  static String? validate(String? value) {
    final error = PasswordValidator.validate(value);
    return error != null
        ? PasswordValidationMessage.get(error)
        : null;
  }

  /// For confirm password field
  static String? validateConfirm({
    required String password,
    required String? confirmPassword,
  }) {
    final error = PasswordValidator.validateMatch(
      password: password,
      confirmPassword: confirmPassword ?? '',
    );

    return error != null
        ? PasswordValidationMessage.get(error)
        : null;
  }
}