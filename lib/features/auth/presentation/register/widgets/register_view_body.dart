import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import '../../widgets/auth_header.dart';
import 'register_form.dart';
import 'register_social_section.dart';
import 'register_footer.dart';

class RegisterViewBody extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  const RegisterViewBody({super.key, required this.formKey});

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
                    title: 'auth.register_title'.tr(),
                    subtitle: 'auth.register_subtitle'.tr(),
                  ),
                  SizedBox(height: ResponsiveHelper.height(32)),
                  RegisterForm(formKey: formKey),
                  SizedBox(height: ResponsiveHelper.height(24)),
                  const RegisterSocialSection(),
                  SizedBox(height: ResponsiveHelper.height(24)),
                  const RegisterFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
