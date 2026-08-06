import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:easy_localization/easy_localization.dart';
import '../theme/app_colors_extension.dart';

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  bool get isValidEmail {
    final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$');
    return emailRegex.hasMatch(this);
  }

  bool get isValidPhone {
    final phoneRegex = RegExp(r'^(05|5)(5|0|3|6|4|9|1|8|7)([0-9]{7})$');
    return phoneRegex.hasMatch(this);
  }

  bool get isValidPassword {
    if (length < 8) return false;
    final hasLetter = RegExp(r'[a-zA-Z]').hasMatch(this);
    final hasNumber = RegExp(r'[0-9]').hasMatch(this);
    return hasLetter && hasNumber;
  }

  String removeWhitespace() => replaceAll(RegExp(r'\s+'), '');

  bool get isNullOrEmpty => trim().isEmpty;

  String toPhoneFormat() {
    final digits = replaceAll(RegExp(r'\D'), '');
    if (digits.length == 10) {
      return '${digits.substring(0, 4)} ${digits.substring(4, 7)} ${digits.substring(7)}';
    } else if (digits.length == 9) {
      return '${digits.substring(0, 3)} ${digits.substring(3, 6)} ${digits.substring(6)}';
    }
    return this;
  }

  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }

  String maskCreditCard() {
    if (length < 4) return this;
    final lastFour = substring(length - 4);
    return '**** **** **** $lastFour';
  }

  String toOrderStatusLocalization() => 'status.${toLowerCase()}'.tr();

  String toPaymentMethodLocalization() => 'payment.${toLowerCase()}'.tr();
}

extension DoubleExtension on double {
  String toPrice([String? currency]) {
    final currencySymbol = currency ?? 'common.currency'.tr();
    return '${toStringAsFixed(2)} $currencySymbol';
  }

  String toRating() {
    return toStringAsFixed(1);
  }

  String toPercentage({int decimals = 0}) {
    return '${toStringAsFixed(decimals)}%';
  }
}

extension IntExtension on int {
  String toPrice([String? currency]) {
    final currencySymbol = currency ?? 'common.currency'.tr();
    return '$this $currencySymbol';
  }

  String toFileSize() {
    if (this < 1024) {
      return '$this B';
    } else if (this < 1024 * 1024) {
      return '${(this / 1024).toStringAsFixed(2)} KB';
    } else if (this < 1024 * 1024 * 1024) {
      return '${(this / (1024 * 1024)).toStringAsFixed(2)} MB';
    } else {
      return '${(this / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
  }

  String toDiscountFormat() {
    return 'common.discount'.tr(args: [toString()]);
  }
}

extension DateTimeExtension on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  String toFormattedDate(BuildContext context) {
    return DateFormat('dd/MM/yyyy', context.locale.languageCode).format(this);
  }

  String toFormattedTime(BuildContext context) {
    return DateFormat('hh:mm a', context.locale.languageCode).format(this);
  }

  String toFormattedDateTime(BuildContext context) {
    return '${toFormattedDate(context)} ${toFormattedTime(context)}';
  }

  String toRelativeTime(BuildContext context) {
    final now = DateTime.now();
    final difference = now.difference(this);
    final isAr = context.locale.languageCode == 'ar';

    String pluralize(int value, String key, String pluralKey) {
      if (value == 1) return isAr ? key.tr() : '$value ${key.tr()}';
      if (value == 2 && isAr) return '${key.tr()}??'; // Dual in Arabic
      return '$value ${pluralKey.tr()}';
    }

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return '${"common.ago".tr()} ${pluralize(years, "common.year", "common.years")}';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return '${"common.ago".tr()} ${pluralize(months, "common.month", "common.months")}';
    } else if (difference.inDays > 0) {
      return '${"common.ago".tr()} ${pluralize(difference.inDays, "common.day", "common.days")}';
    } else if (difference.inHours > 0) {
      return '${"common.ago".tr()} ${pluralize(difference.inHours, "common.hour", "common.hours")}';
    } else if (difference.inMinutes > 0) {
      return '${"common.ago".tr()} ${pluralize(difference.inMinutes, "common.minute", "common.minutes")}';
    } else {
      return 'common.just_now'.tr();
    }
  }
}

extension ListExtension<T> on List<T> {
  bool get isNullOrEmpty => isEmpty;

  bool get isNotNullOrEmpty => isNotEmpty;

  T? get firstOrNull => isEmpty ? null : first;

  T? get lastOrNull => isEmpty ? null : last;
}

extension BuildContextThemeExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>()!;
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}

