import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/core/helpers/helper_method.dart';
import 'package:flutter_ecommerce_app/features/coupons/presentation/cubit/coupon_cubit.dart';
import 'package:flutter_ecommerce_app/features/coupons/presentation/widgets/coupons_view_body.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/widgets/custom_app_bar.dart';

class CouponsPage extends StatelessWidget {
  const CouponsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    return BlocProvider(
      create: (context) => sl<CouponCubit>()..loadCoupons(userId),
      child: Scaffold(
        appBar: CustomAppBar(title: 'coupons.title'.tr()),
        body: BlocListener<CouponCubit, CouponState>(
          listener: (context, state) {
            if (state.status == CouponStatus.error) {
              HelperMethod.showSnackBar(
                context,
                state.errorMessage ?? 'errors.general_error'.tr(),
                type: SnackBarType.error,
              );
            }
          },
          child: const CouponsViewBody(),
        ),
      ),
    );
  }
}
