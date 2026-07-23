import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors_extension.dart';
import '../../../../../core/utils/responsive_helper.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    return Column(
      children: [
        Center(
          child: Container(
            width: ResponsiveHelper.width(100),
            height: ResponsiveHelper.height(100),
            decoration: BoxDecoration(
              gradient: colorsExtension?.primaryGradient,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withValues(alpha: 0.3),
                  blurRadius: ResponsiveHelper.radius(20),
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Center(
              child: Text(
                '🛍️',
                style: TextStyle(fontSize: ResponsiveHelper.fontSize(50)),
              ),
            ),
          ),
        ),
        SizedBox(height: ResponsiveHelper.height(32)),
        Text(
          title,
          style: TextStyle(
            fontSize: ResponsiveHelper.fontSize(28),
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: ResponsiveHelper.height(8)),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: ResponsiveHelper.fontSize(16),
            color: theme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
