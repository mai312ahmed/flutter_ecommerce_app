import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../utils/extensions.dart';
import '../utils/responsive_helper.dart';
import 'app_text.dart';

class CustomErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const CustomErrorWidget({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: ResponsiveHelper.padding(all: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: ResponsiveHelper.radius(64),
              color: context.colors.error,
            ),
            SizedBox(height: ResponsiveHelper.height(16)),
            AppText.body(
              message,
              textAlign: TextAlign.center,
              color: context.colors.onSurface,
            ),
            if (onRetry != null) ...[
              SizedBox(height: ResponsiveHelper.height(24)),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: Icon(Icons.refresh, size: ResponsiveHelper.radius(20)),
                label: AppText.button(
                  'common.retry'.tr(),
                  color: context.colors.onPrimary,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.colors.primary,
                  foregroundColor: context.colors.onPrimary,
                  padding: ResponsiveHelper.padding(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

typedef AppErrorWidget = CustomErrorWidget;
