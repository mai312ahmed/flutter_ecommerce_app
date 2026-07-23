import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/responsive_helper.dart';
import 'forgot_password_dialog.dart';

class ForgotPasswordButton extends StatelessWidget {
  final String email;

  const ForgotPasswordButton({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (ctx) => ForgotPasswordDialog(
              initialEmail: email,
            ),
          );
        },
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Text(
          'auth.forgot_password'.tr(),
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontSize: ResponsiveHelper.fontSize(14),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
