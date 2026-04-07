import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_bloc.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_event.dart';
import 'package:flutter_ecommerce_app/core/helpers/helper_method.dart';
import 'package:flutter_ecommerce_app/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:flutter_ecommerce_app/core/di/service_locator.dart';
import '../widgets/edit_profile_view_body.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ProfileCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text('edit_profile.title'.tr()),
          centerTitle: true,
        ),
        body: const EditProfileView(),
      ),
    );
  }
}

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state.status == ProfileStatus.success) {
          if (state.user != null) {
            context.read<AppBloc>().add(AppAuthenticated(state.user!));
          }
          HelperMethod.showSnackBar(
            context,
            'edit_profile.success_msg'.tr(),
            type: SnackBarType.success,
          );
        } else if (state.status == ProfileStatus.failure) {
          HelperMethod.showSnackBar(
            context,
            state.errorMessage ?? 'edit_profile.error_msg'.tr(),
            type: SnackBarType.error,
          );
        }
      },
      child: const EditProfileViewBody(),
    );
  }
}
