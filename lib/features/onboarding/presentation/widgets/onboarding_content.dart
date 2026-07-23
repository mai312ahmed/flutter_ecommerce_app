import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../data/static_onboarding.dart';

class OnboardingContent extends StatelessWidget {
  final OnboardingItem item;

  const OnboardingContent({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.all(ResponsiveHelper.width(32)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: CustomImage(
              path: item.image,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(
                ResponsiveHelper.radius(16),
              ),
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(32)),
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Text(
                  item.title.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                    fontSize: ResponsiveHelper.fontSize(28),
                  ),
                ),
                SizedBox(height: ResponsiveHelper.height(16)),
                Text(
                  item.subtitle.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontSize: ResponsiveHelper.fontSize(16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
