class InputValidator {
  static String? requiredField(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }
    return null;
  }

  static String? minLength(
      String? value,
      int minLength,
      String fieldName,
      ) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }

    if (value.length < minLength) {
      return "$fieldName must be at least $minLength characters";
    }

    return null;
  }

  static String? maxLength(
      String? value,
      int maxLength,
      String fieldName,
      ) {
    if (value != null && value.length > maxLength) {
      return "$fieldName must be less than $maxLength characters";
    }
    return null;
  }

  static String? onlyNumbers(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return "$fieldName is required";
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return "$fieldName must contain only numbers";
    }

    return null;
  }

  static String? noSpecialCharacters(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return "$fieldName is required";
    }

    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return "$fieldName must not contain special characters";
    }

    return null;
  }
}