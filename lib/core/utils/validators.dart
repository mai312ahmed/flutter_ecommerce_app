import 'package:easy_localization/easy_localization.dart';
import 'validation_logic.dart';

class Validators {
  static String? validateEmail(String? value) {
    final result = ValidationLogic.validateEmail(value);
    return result?.tr();
  }

  static String? validatePassword(String? value) {
    final result = ValidationLogic.validatePassword(value);
    return result?.tr();
  }

  static String? validatePasswordConfirmation(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'errors.validation.passwords_do_not_match'.tr();
    }
    if (value != password) {
      return 'errors.validation.passwords_do_not_match'.tr();
    }
    return null;
  }

  static String? validateName(String? value) {
    final result = ValidationLogic.validateName(value);
    return result?.tr();
  }

  static String? validatePhone(String? value) {
    final result = ValidationLogic.validatePhone(value);
    return result?.tr();
  }

  static String? validateRequired(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return fieldName != null
          ? 'validation.required_field'.tr(args: [fieldName])
          : 'validation.required_field'.tr(args: ['this_field'.tr()]);
    }

    return null;
  }

  static String? validateMinLength(
    String? value,
    int minLength, [
    String? fieldName,
  ]) {
    final name = fieldName ?? 'this_field'.tr();

    if (value == null || value.isEmpty) {
      return 'validation.required_field'.tr(args: [name]);
    }

    if (value.length < minLength) {
      return 'validation.min_length'.tr(args: [name, minLength.toString()]);
    }

    return null;
  }

  static String? validateMaxLength(
    String? value,
    int maxLength, [
    String? fieldName,
  ]) {
    final name = fieldName ?? 'this_field'.tr();

    if (value != null && value.length > maxLength) {
      return 'validation.max_length'.tr(args: [name, maxLength.toString()]);
    }

    return null;
  }

  static String? validateNumber(String? value, [String? fieldName]) {
    final name = fieldName ?? 'this_field'.tr();

    if (value == null || value.trim().isEmpty) {
      return 'validation.number_required'.tr(args: [name]);
    }

    if (double.tryParse(value) == null) {
      return 'validation.numeric_only'.tr(args: [name]);
    }

    return null;
  }

  static String? validatePositiveNumber(String? value, [String? fieldName]) {
    final name = fieldName ?? 'this_field'.tr();

    final numberError = validateNumber(value, name);
    if (numberError != null) return numberError;

    final number = double.parse(value!);
    if (number <= 0) {
      return 'validation.positive_number'.tr(args: [name]);
    }

    return null;
  }

  static String? validateUrl(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'validation.url_required'.tr();
    }

    final urlRegex = RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
    );

    if (!urlRegex.hasMatch(value)) {
      return 'validation.url_invalid'.tr();
    }

    return null;
  }
}
