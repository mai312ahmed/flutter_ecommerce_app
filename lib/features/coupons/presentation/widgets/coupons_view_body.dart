import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../cubit/coupon_cubit.dart';
import 'coupon_card.dart';
import 'coupons_shimmer.dart';

class CouponsViewBody extends StatelessWidget {
  const CouponsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CouponCubit, CouponState>(
      builder: (context, state) {
        if (state.status == CouponStatus.loading) {
          return const CouponsShimmer();
        }

        if (state.coupons.isEmpty) {
          return const SizedBox.shrink();
        }

        return ListView.builder(
          padding: ResponsiveHelper.padding(all: 16),
          itemCount: state.coupons.length,
          itemBuilder: (context, index) {
            return CouponCard(coupon: state.coupons[index]);
          },
        );
      },
    );
  }
}
