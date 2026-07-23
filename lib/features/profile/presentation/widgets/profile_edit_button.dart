import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/responsive_helper.dart';

class ProfileEditButton extends StatelessWidget {
  const ProfileEditButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: ResponsiveHelper.width(160),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Navigator.pushNamed(context, AppRouter.editProfile),
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(30)),
          child: Ink(
            decoration: BoxDecoration(
              color: theme.primaryColor,
              borderRadius: BorderRadius.circular(ResponsiveHelper.radius(30)),
            ),
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: ResponsiveHelper.height(12),
              ),
              alignment: Alignment.center,
              child: Text(
                'edit_profile.title'.tr(),
                style: TextStyle(
                  fontSize: ResponsiveHelper.fontSize(14),
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
