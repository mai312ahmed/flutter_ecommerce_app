import 'package:flutter/material.dart';
import '../utils/extensions.dart';
import '../utils/responsive_helper.dart';
import 'app_text.dart';

class EmptyStateWidget extends StatelessWidget {
  final String message;
  final IconData icon;
  final String? actionText;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry? padding;
  final double? iconSize;

  const EmptyStateWidget({
    super.key,
    required this.message,
    this.icon = Icons.inbox_outlined,
    this.actionText,
    this.onAction,
    this.padding,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: padding ?? ResponsiveHelper.padding(all: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: iconSize != null
                  ? ResponsiveHelper.radius(iconSize!)
                  : ResponsiveHelper.radius(80),
              color: context.colors.outline,
            ),
            SizedBox(height: ResponsiveHelper.height(16)),
            AppText.body(
              message,
              color: context.colors.onSurfaceVariant,
              textAlign: TextAlign.center,
            ),
            if (actionText != null && onAction != null) ...[
              SizedBox(height: ResponsiveHelper.height(24)),
              ElevatedButton(
                onPressed: onAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.colors.primary,
                  foregroundColor: context.colors.onPrimary,
                  padding: ResponsiveHelper.padding(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                child: AppText.button(
                  actionText!,
                  color: context.colors.onPrimary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
