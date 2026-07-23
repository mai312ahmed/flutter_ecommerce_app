import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/router/app_router.dart';
import '../../../../../core/utils/responsive_helper.dart';

class LoginFooter extends StatelessWidget {
  const LoginFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '${'auth.no_account'.tr()} ',
          style: TextStyle(
            fontSize: ResponsiveHelper.fontSize(14),
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pushReplacementNamed(AppRouter.register);
          },
          child: Text(
            'auth.register_now'.tr(),
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(14),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
