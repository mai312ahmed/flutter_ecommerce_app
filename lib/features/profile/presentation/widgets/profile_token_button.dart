import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/utils/responsive_helper.dart';

class ProfileTokenButton extends StatelessWidget {
  const ProfileTokenButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IconButton(
      onPressed: () => _handleCopyToken(context),
      icon: Container(
        padding: ResponsiveHelper.padding(all: 10),
        decoration: BoxDecoration(
          color: theme.primaryColor.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.notifications_active_outlined,
          color: theme.primaryColor,
          size: ResponsiveHelper.radius(20),
        ),
      ),
    );
  }

  Future<void> _handleCopyToken(BuildContext context) async {
    final token = await sl<NotificationService>().getToken();
    if (context.mounted) {
      if (token != null) {
        await Clipboard.setData(ClipboardData(text: token));
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('profile.token_copied'.tr()),
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('profile.token_not_available'.tr()),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}
