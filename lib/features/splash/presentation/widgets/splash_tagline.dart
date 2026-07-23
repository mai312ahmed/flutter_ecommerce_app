import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class SplashTagline extends StatelessWidget {
  final Animation<double> animation;

  const SplashTagline({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FadeTransition(
      opacity: animation,
      child: Text(
        'splash.tagline'.tr(),
        style: theme.textTheme.titleMedium?.copyWith(
          fontSize: ResponsiveHelper.fontSize(16, min: 14, max: 20),
          color: theme.colorScheme.onPrimary.withValues(alpha: 0.9),
        ),
      ),
    );
  }
}
