import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../../../../core/utils/validators.dart';
import '../../../../../core/widgets/custom_text_field.dart';

class RegisterInputsSection extends StatefulWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final VoidCallback onSubmitted;

  const RegisterInputsSection({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.onSubmitted,
  });

  @override
  State<RegisterInputsSection> createState() => _RegisterInputsSectionState();
}

class _RegisterInputsSectionState extends State<RegisterInputsSection> {
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          label: 'auth.name_label'.tr(),
          hint: 'auth.name_hint'.tr(),
          controller: widget.nameController,
          validator: Validators.validateName,
          prefixIcon: Icon(
            Icons.person_outlined,
            size: ResponsiveHelper.radius(20),
          ),
          textInputAction: TextInputAction.next,
          onSubmitted: (_) =>
              FocusScope.of(context).requestFocus(_emailFocusNode),
        ),
        SizedBox(height: ResponsiveHelper.height(16)),
        CustomTextField(
          label: 'auth.email_label'.tr(),
          hint: 'auth.email_hint'.tr(),
          controller: widget.emailController,
          focusNode: _emailFocusNode,
          validator: Validators.validateEmail,
          keyboardType: TextInputType.emailAddress,
          prefixIcon: Icon(
            Icons.email_outlined,
            size: ResponsiveHelper.radius(20),
          ),
          textInputAction: TextInputAction.next,
          onSubmitted: (_) =>
              FocusScope.of(context).requestFocus(_passwordFocusNode),
        ),
        SizedBox(height: ResponsiveHelper.height(16)),
        CustomTextField(
          label: 'auth.password_label'.tr(),
          hint: 'auth.password_hint'.tr(),
          controller: widget.passwordController,
          focusNode: _passwordFocusNode,
          validator: Validators.validatePassword,
          obscureText: _obscurePassword,
          prefixIcon: Icon(
            Icons.lock_outlined,
            size: ResponsiveHelper.radius(20),
          ),
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              size: ResponsiveHelper.radius(20),
            ),
            onPressed: () =>
                setState(() => _obscurePassword = !_obscurePassword),
          ),
          textInputAction: TextInputAction.next,
          onSubmitted: (_) =>
              FocusScope.of(context).requestFocus(_confirmPasswordFocusNode),
        ),
        SizedBox(height: ResponsiveHelper.height(16)),
        CustomTextField(
          label: 'auth.confirm_password_label'.tr(),
          hint: 'auth.password_hint'.tr(),
          controller: widget.confirmPasswordController,
          focusNode: _confirmPasswordFocusNode,
          validator: (value) => Validators.validatePasswordConfirmation(
            value,
            widget.passwordController.text,
          ),
          obscureText: _obscureConfirmPassword,
          prefixIcon: Icon(
            Icons.lock_outlined,
            size: ResponsiveHelper.radius(20),
          ),
          suffixIcon: IconButton(
            icon: Icon(
              _obscureConfirmPassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              size: ResponsiveHelper.radius(20),
            ),
            onPressed: () => setState(
              () => _obscureConfirmPassword = !_obscureConfirmPassword,
            ),
          ),
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => widget.onSubmitted(),
        ),
      ],
    );
  }
}
