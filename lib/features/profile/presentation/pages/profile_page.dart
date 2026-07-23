import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_bloc.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/di/service_locator.dart';
import 'package:flutter_ecommerce_app/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:flutter_ecommerce_app/features/coupons/presentation/cubit/coupon_cubit.dart';
import 'package:flutter_ecommerce_app/features/profile/presentation/cubit/profile_cubit.dart';
import '../widgets/profile_view_body.dart';
import '../widgets/profile_seed_button.dart';
import '../widgets/profile_token_button.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = context.read<AppBloc>().state.user?.id;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<ProfileCubit>()),
        BlocProvider(create: (context) => sl<WalletCubit>()..loadWalletData()),
        BlocProvider(
          create: (context) => sl<CouponCubit>()..loadCoupons(userId),
        ),
      ],
      child: Scaffold(
        extendBody: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text('profile.title'.tr()),
          centerTitle: true,
          elevation: 0,
          actions: const [
            ProfileSeedButton(),
            ProfileTokenButton(),
          ],
        ),
        body: const ProfileView(),
      ),
    );
  }
}

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppBloc, AppState>(
      listener: (context, state) {
        if (state.status == AppStatus.unauthenticated) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRouter.login,
            (route) => false,
          );
        }
      },
      child: const ProfileViewBody(),
    );
  }
}
