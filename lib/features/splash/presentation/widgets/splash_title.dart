import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class SplashTitle extends StatelessWidget {
  final Animation<double> animation;

  const SplashTitle({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FadeTransition(
      opacity: animation,
      child: Text(
        'app_title'.tr(),
        style: theme.textTheme.displayMedium?.copyWith(
          fontSize: ResponsiveHelper.fontSize(36, min: 28, max: 48),
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.onPrimary,
          letterSpacing: 2,
        ),
      ),
    );
  }
}
