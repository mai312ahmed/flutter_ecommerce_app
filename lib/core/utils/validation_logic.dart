class ValidationLogic {
  static const String _base = 'errors.validation';

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '$_base.email_required';
    }

    final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$');
    if (!emailRegex.hasMatch(value)) {
      return '$_base.invalid_email';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return '$_base.password_required';
    }

    if (value.length < 8) {
      return '$_base.password_too_short';
    }

    final hasLetter = RegExp(r'[a-zA-Z]').hasMatch(value);
    final hasNumber = RegExp(r'[0-9]').hasMatch(value);

    if (!hasLetter || !hasNumber) {
      return '$_base.password_must_be_mixed';
    }

    return null;
  }

  static String? validatePasswordConfirmation(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return '$_base.passwords_do_not_match'; // Or a separate key
    }

    if (value != password) {
      return '$_base.passwords_do_not_match';
    }

    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '$_base.name_required';
    }

    if (value.trim().length < 3) {
      return '$_base.name_too_short';
    }

    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '$_base.phone_required';
    }

    final phone = value.replaceAll(RegExp(r'\s+'), '');
    final phoneRegex = RegExp(r'^(05|5)(5|0|3|6|4|9|1|8|7)([0-9]{7})$');

    if (!phoneRegex.hasMatch(phone)) {
      return '$_base.phone_invalid';
    }

    return null;
  }
}
