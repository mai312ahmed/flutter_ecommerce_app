import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/service_locator.dart';
import 'package:flutter_ecommerce_app/core/helpers/helper_method.dart';
import 'package:flutter_ecommerce_app/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:flutter_ecommerce_app/features/profile/presentation/widgets/change_password_form.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ProfileCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text('change_password.title'.tr()),
          centerTitle: true,
        ),
        body: const ChangePasswordView(),
      ),
    );
  }
}

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state.status == ProfileStatus.passwordChanged) {
          HelperMethod.showSnackBar(
            context,
            'change_password.success_msg'.tr(),
            type: SnackBarType.success,
          );
          Navigator.pop(context);
        } else if (state.status == ProfileStatus.failure) {
          HelperMethod.showSnackBar(
            context,
            state.errorMessage ?? 'errors.general_error'.tr(),
            type: SnackBarType.error,
          );
        }
      },
      child: const ChangePasswordForm(),
    );
  }
}
