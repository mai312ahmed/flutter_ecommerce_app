import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/utils/responsive_helper.dart';
import 'onboarding_dots.dart';

class OnboardingControls extends StatelessWidget {
  final int pageCount;
  final int currentIndex;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  const OnboardingControls({
    super.key,
    required this.pageCount,
    required this.currentIndex,
    required this.onSkip,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.all(ResponsiveHelper.width(24)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (currentIndex < pageCount - 1)
            TextButton(
              onPressed: onSkip,
              child: Text(
                'onboarding_nav.skip'.tr(),
                style: TextStyle(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontSize: ResponsiveHelper.fontSize(16),
                ),
              ),
            )
          else
            SizedBox(width: ResponsiveHelper.width(64)),

          OnboardingDots(
            count: pageCount,
            currentIndex: currentIndex,
          ),

          TextButton(
            onPressed: onNext,
            child: Text(
              currentIndex == pageCount - 1
                  ? 'onboarding_nav.get_started'.tr()
                  : 'onboarding_nav.next'.tr(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
                fontSize: ResponsiveHelper.fontSize(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
