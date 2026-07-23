import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:flutter_ecommerce_app/features/wallet/presentation/cubit/wallet_state.dart';
import 'package:flutter_ecommerce_app/features/coupons/presentation/cubit/coupon_cubit.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';

enum ProfileMenuActionType { navigation, logout }

class ProfileMenuItem {
  final String title;
  final String? subtitle;
  final IconData icon;
  final ProfileMenuActionType type;
  final String? route;
  final bool isDestructive;
  final Widget Function(BuildContext)? trailingBuilder;

  const ProfileMenuItem({
    required this.title,
    this.subtitle,
    required this.icon,
    this.type = ProfileMenuActionType.navigation,
    this.route,
    this.isDestructive = false,
    this.trailingBuilder,
  });
}

final List<ProfileMenuItem> profileMenuItems = [
  const ProfileMenuItem(
    title: 'profile.my_orders',
    icon: Icons.list_alt_rounded,
    route: AppRouter.orders,
  ),
  ProfileMenuItem(
    title: 'wallet.title',
    icon: Icons.account_balance_wallet_rounded,
    route: AppRouter.wallet,
    trailingBuilder: (context) => BlocBuilder<WalletCubit, WalletState>(
      builder: (context, state) {
        final theme = Theme.of(context);
        final colorsExtension = theme.extension<AppColorsExtension>();
        final successColor = colorsExtension?.success ?? AppColors.success;
        return Container(
          padding: ResponsiveHelper.padding(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: successColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(20)),
          ),
          child: Text(
            '${state.balance.toStringAsFixed(2)} ${'common.currency'.tr()}',
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(12),
              fontWeight: FontWeight.bold,
              color: successColor,
            ),
          ),
        );
      },
    ),
  ),
  ProfileMenuItem(
    title: 'coupons.title',
    icon: Icons.local_offer_outlined,
    route: AppRouter.coupons,
    trailingBuilder: (context) => BlocBuilder<CouponCubit, CouponState>(
      builder: (context, state) {
        if (state.coupons.isEmpty) return const SizedBox.shrink();
        final theme = Theme.of(context);
        return Container(
          padding: ResponsiveHelper.padding(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: theme.primaryColor,
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(10)),
          ),
          child: Text(
            state.coupons.length.toString(),
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(10),
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onPrimary,
            ),
          ),
        );
      },
    ),
  ),
  const ProfileMenuItem(
    title: 'profile.my_addresses',
    icon: Icons.location_on_outlined,
    route: AppRouter.addresses,
  ),
  const ProfileMenuItem(
    title: 'profile.my_wishlist',
    icon: Icons.favorite_border_rounded,
    route: AppRouter.favorites,
  ),
  const ProfileMenuItem(
    title: 'change_password.title',
    icon: Icons.lock_outline_rounded,
    route: AppRouter.changePassword,
  ),
  const ProfileMenuItem(
    title: 'profile.settings',
    icon: Icons.settings_outlined,
    route: AppRouter.settings,
  ),
  const ProfileMenuItem(
    title: 'profile.help_center',
    icon: Icons.help_outline_rounded,
    route: AppRouter.helpCenter,
  ),
  const ProfileMenuItem(
    title: 'auth.logout',
    icon: Icons.logout_rounded,
    type: ProfileMenuActionType.logout,
    isDestructive: true,
  ),
];
