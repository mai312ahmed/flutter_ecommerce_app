import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_text_field.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_button.dart';
import 'package:flutter_ecommerce_app/core/utils/validators.dart';
import '../cubit/profile_cubit.dart';

class ChangePasswordForm extends StatefulWidget {
  const ChangePasswordForm({super.key});

  @override
  State<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<ChangePasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<ProfileCubit>().changePassword(
        currentPassword: _currentPasswordController.text,
        newPassword: _newPasswordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: ResponsiveHelper.padding(all: 20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                CustomTextField(
                  controller: _currentPasswordController,
                  label: 'change_password.current_password'.tr(),
                  hint: 'auth.password_hint'.tr(),
                  obscureText: _obscureCurrent,
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureCurrent
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: ResponsiveHelper.radius(20),
                    ),
                    onPressed: () =>
                        setState(() => _obscureCurrent = !_obscureCurrent),
                  ),
                  validator: Validators.validatePassword,
                ),
                SizedBox(height: ResponsiveHelper.height(20)),
                CustomTextField(
                  controller: _newPasswordController,
                  label: 'change_password.new_password'.tr(),
                  hint: 'auth.password_hint'.tr(),
                  obscureText: _obscureNew,
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureNew
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: ResponsiveHelper.radius(20),
                    ),
                    onPressed: () => setState(() => _obscureNew = !_obscureNew),
                  ),
                  validator: Validators.validatePassword,
                ),
                SizedBox(height: ResponsiveHelper.height(20)),
                CustomTextField(
                  controller: _confirmPasswordController,
                  label: 'change_password.confirm_password'.tr(),
                  hint: 'auth.password_hint'.tr(),
                  obscureText: _obscureConfirm,
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirm
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: ResponsiveHelper.radius(20),
                    ),
                    onPressed: () =>
                        setState(() => _obscureConfirm = !_obscureConfirm),
                  ),
                  validator: (value) => Validators.validatePasswordConfirmation(
                    value,
                    _newPasswordController.text,
                  ),
                ),
                SizedBox(height: ResponsiveHelper.height(40)),
                CustomButton(
                  text: 'change_password.submit'.tr(),
                  isLoading: state.status == ProfileStatus.loading,
                  onPressed: _handleSubmit,
                  width: double.infinity,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
