import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/entities/coupon.dart';
import 'package:flutter_ecommerce_app/features/coupons/presentation/cubit/coupon_cubit.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_bloc.dart';

class CouponsBottomSheet extends StatefulWidget {
  const CouponsBottomSheet({super.key});

  @override
  State<CouponsBottomSheet> createState() => _CouponsBottomSheetState();
}

class _CouponsBottomSheetState extends State<CouponsBottomSheet> {
  @override
  void initState() {
    super.initState();
    final userId = context.read<AppBloc>().state.user?.id;
    context.read<CouponCubit>().loadCoupons(userId);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      padding: EdgeInsets.only(
        top: ResponsiveHelper.height(20),
        left: ResponsiveHelper.width(20),
        right: ResponsiveHelper.width(20),
        bottom:
            MediaQuery.of(context).viewInsets.bottom +
            ResponsiveHelper.height(20),
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ResponsiveHelper.radius(24)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'cart.available_coupons'.tr(),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: ResponsiveHelper.fontSize(22),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.close, size: ResponsiveHelper.fontSize(24)),
              ),
            ],
          ),
          SizedBox(height: ResponsiveHelper.height(16)),
          Flexible(
            child: BlocBuilder<CouponCubit, CouponState>(
              builder: (context, state) {
                if (state.status == CouponStatus.loading) {
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 3,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: ResponsiveHelper.height(12)),
                    itemBuilder: (_, __) => Container(
                      padding: ResponsiveHelper.padding(all: 16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(
                          ResponsiveHelper.radius(12),
                        ),
                        border: Border.all(
                          color: Theme.of(
                            context,
                          ).dividerColor.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CustomShimmer.rounded(
                                      height: ResponsiveHelper.height(24),
                                      width: ResponsiveHelper.width(80),
                                      radius: 6,
                                    ),
                                    SizedBox(width: ResponsiveHelper.width(8)),
                                    CustomShimmer.rectangular(
                                      height: ResponsiveHelper.height(14),
                                      width: ResponsiveHelper.width(100),
                                    ),
                                  ],
                                ),
                                SizedBox(height: ResponsiveHelper.height(8)),
                                CustomShimmer.rectangular(
                                  height: ResponsiveHelper.height(18),
                                  width: ResponsiveHelper.width(60),
                                ),
                              ],
                            ),
                          ),
                          CustomShimmer.rounded(
                            height: ResponsiveHelper.height(36),
                            width: ResponsiveHelper.width(70),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                if (state.status == CouponStatus.error) {
                  return Center(child: Text(state.errorMessage ?? ''));
                }
                if (state.status == CouponStatus.loaded) {
                  if (state.coupons.isEmpty) {
                    return Center(child: Text('cart.no_coupons'.tr()));
                  }
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    itemCount: state.coupons.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(height: ResponsiveHelper.height(12)),
                    itemBuilder: (context, index) {
                      final coupon = state.coupons[index];
                      return _buildCouponItem(context, coupon);
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCouponItem(BuildContext context, Coupon coupon) {
    return Container(
      padding: ResponsiveHelper.padding(all: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        border: Border.all(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withValues(alpha: 0.05),
            blurRadius: ResponsiveHelper.width(8),
            offset: Offset(0, ResponsiveHelper.height(2)),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: ResponsiveHelper.width(8),
                        vertical: ResponsiveHelper.height(4),
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(
                          ResponsiveHelper.radius(6),
                        ),
                      ),
                      child: Text(
                        coupon.code,
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: ResponsiveHelper.fontSize(14),
                        ),
                      ),
                    ),
                    SizedBox(width: ResponsiveHelper.width(8)),
                    Flexible(
                      child: Text(
                        coupon.description.tr(),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: ResponsiveHelper.fontSize(12),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ResponsiveHelper.height(4)),
                Text(
                  coupon.discount.tr(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: ResponsiveHelper.fontSize(16),
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, coupon);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.width(16),
                vertical: ResponsiveHelper.height(8),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(ResponsiveHelper.radius(8)),
              ),
            ),
            child: Text(
              'cart.apply'.tr(),
              style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
            ),
          ),
        ],
      ),
    );
  }
}
