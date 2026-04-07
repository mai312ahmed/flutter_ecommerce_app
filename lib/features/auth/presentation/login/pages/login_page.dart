import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/helpers/helper_method.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import '../cubit/login_cubit.dart';
import '../widgets/login_view_body.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginCubit>(),
      child: const LoginView(),
    );
  }
}

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Scaffold(
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state.status == LoginStatus.success) {
            Navigator.of(context).pushReplacementNamed(AppRouter.home);
          } else if (state.status == LoginStatus.resetPasswordSent) {
            HelperMethod.showSnackBar(
              context,
              state.successMessage?.tr() ?? 'auth.reset_password_sent_msg'.tr(),
              type: SnackBarType.success,
            );
          } else if (state.status == LoginStatus.failure) {
            HelperMethod.showSnackBar(
              context,
              state.errorMessage?.tr() ?? 'errors.general_error'.tr(),
              type: SnackBarType.error,
            );
          }
        },
        child: LoginViewBody(formKey: formKey),
      ),
    );
  }
}
