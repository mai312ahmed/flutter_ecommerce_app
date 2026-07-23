import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class OnboardingDots extends StatelessWidget {
  final int count;
  final int currentIndex;

  const OnboardingDots({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        count,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(
            horizontal: ResponsiveHelper.width(4),
          ),
          width: ResponsiveHelper.width(
            index == currentIndex ? 24 : 8,
          ),
          height: ResponsiveHelper.height(8),
          decoration: BoxDecoration(
            color: index == currentIndex
                ? theme.colorScheme.primary
                : theme.colorScheme.primary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(
              ResponsiveHelper.radius(4),
            ),
          ),
        ),
      ),
    );
  }
}
