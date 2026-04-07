import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/helpers/helper_method.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import '../cubit/register_cubit.dart';
import '../widgets/register_view_body.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<RegisterCubit>(),
      child: const RegisterView(),
    );
  }
}

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Scaffold(
      body: BlocListener<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state.status == RegisterStatus.success) {
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(AppRouter.home, (route) => false);
          } else if (state.status == RegisterStatus.failure) {
            HelperMethod.showSnackBar(
              context,
              state.errorMessage ?? 'errors.general_error'.tr(),
              type: SnackBarType.error,
            );
          }
        },
        child: RegisterViewBody(formKey: formKey),
      ),
    );
  }
}
