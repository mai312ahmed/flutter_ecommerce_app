import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:animate_do/animate_do.dart';
import '../../../../core/utils/responsive_helper.dart';

class NotificationsEmptyState extends StatelessWidget {
  const NotificationsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FadeInDown(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.05),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.notifications_off_outlined,
                size: ResponsiveHelper.radius(100),
                color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
              ),
            ),
            SizedBox(height: ResponsiveHelper.height(24)),
            Text(
              'notifications.empty'.tr(),
              style: TextStyle(
                fontSize: ResponsiveHelper.fontSize(18),
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.titleLarge?.color,
              ),
            ),
            SizedBox(height: ResponsiveHelper.height(8)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'notifications.empty_subtitle'.tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: ResponsiveHelper.fontSize(14),
                  color: Theme.of(context).hintColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
