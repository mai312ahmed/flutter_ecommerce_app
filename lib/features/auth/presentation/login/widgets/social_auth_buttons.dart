import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'social_platform_button.dart';

class SocialAuthButtons extends StatelessWidget {
  final VoidCallback onGooglePressed;
  final VoidCallback onApplePressed;
  final bool isGoogleLoading;
  final bool isAppleLoading;

  const SocialAuthButtons({
    super.key,
    required this.onGooglePressed,
    required this.onApplePressed,
    this.isGoogleLoading = false,
    this.isAppleLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool anyLoading = isGoogleLoading || isAppleLoading;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        SocialPlatformButton(
          label: 'auth.google_sign_in'.tr(),
          icon: FontAwesomeIcons.google,
          iconColor: const Color(0xFFDB4437),
          onPressed: anyLoading ? null : onGooglePressed,
          backgroundColor: isDark ? const Color(0xFF303030) : Colors.white,
          textColor: isDark ? Colors.white : Colors.black87,
          isLoading: isGoogleLoading,
        ),
        SizedBox(height: ResponsiveHelper.height(16, min: 12, max: 20)),
        SocialPlatformButton(
          label: 'auth.apple_sign_in'.tr(),
          icon: FontAwesomeIcons.apple,
          iconColor: isDark ? Colors.black : Colors.white,
          onPressed: anyLoading ? null : onApplePressed,
          backgroundColor: isDark ? Colors.white : Colors.black,
          textColor: isDark ? Colors.black : Colors.white,
          isLoading: isAppleLoading,
        ),
      ],
    );
  }
}
