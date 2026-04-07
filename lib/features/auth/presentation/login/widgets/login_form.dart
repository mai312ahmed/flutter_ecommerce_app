import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../../../../core/utils/validators.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../cubit/login_cubit.dart';
import 'forgot_password_button.dart';

class LoginForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  const LoginForm({super.key, required this.formKey});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordFocusNode = FocusNode();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _login() {
    if (widget.formKey.currentState!.validate()) {
      context.read<LoginCubit>().login(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        return Column(
          children: [
            CustomTextField(
              label: 'auth.email_label'.tr(),
              hint: 'auth.email_hint'.tr(),
              controller: _emailController,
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
              controller: _passwordController,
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
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _login(),
            ),
            SizedBox(height: ResponsiveHelper.height(16)),
            ForgotPasswordButton(email: _emailController.text.trim()),
            SizedBox(height: ResponsiveHelper.height(24)),
            CustomButton(
              text: 'auth.login_button'.tr(),
              onPressed: _login,
              isLoading: state.isEmailLoading,
              height: ResponsiveHelper.height(56),
            ),
          ],
        );
      },
    );
  }
}
