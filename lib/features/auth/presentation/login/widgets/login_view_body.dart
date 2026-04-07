import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import '../../widgets/auth_header.dart';
import 'login_form.dart';
import 'login_social_section.dart';
import 'login_footer.dart';

class LoginViewBody extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  const LoginViewBody({super.key, required this.formKey});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: ResponsiveHelper.padding(horizontal: 24, vertical: 20),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: ResponsiveHelper.getMaxContentWidth(context),
            ),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AuthHeader(
                    title: 'auth.login_title'.tr(),
                    subtitle: 'auth.login_subtitle'.tr(),
                  ),
                  SizedBox(height: ResponsiveHelper.height(40)),
                  LoginForm(formKey: formKey),
                  SizedBox(height: ResponsiveHelper.height(24)),
                  const LoginSocialSection(),
                  SizedBox(height: ResponsiveHelper.height(24)),
                  const LoginFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
