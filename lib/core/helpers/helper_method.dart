import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

enum SnackBarType { success, error, info }

class HelperMethod {
  static void showSnackBar(
    BuildContext context,
    String message, {
    SnackBarType type = SnackBarType.info,
  }) {
    // Translate the message if it's a key, or just return it if not.
    final translatedMessage = message.tr();
    Color backgroundColor;
    switch (type) {
      case SnackBarType.success:
        backgroundColor = Colors.green;
        break;
      case SnackBarType.error:
        backgroundColor = Theme.of(context).colorScheme.error;
        break;
      default:
        backgroundColor = Colors.black87;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          translatedMessage,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
