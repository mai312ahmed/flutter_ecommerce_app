import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_button.dart';
import 'package:flutter_ecommerce_app/features/wishlist/presentation/cubit/wishlist_cubit.dart';

class WishlistErrorWidget extends StatelessWidget {
  final String? errorMessage;

  const WishlistErrorWidget({super.key, this.errorMessage});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: ResponsiveHelper.padding(all: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: ResponsiveHelper.padding(all: 24),
              decoration: BoxDecoration(
                color: theme.colorScheme.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline_rounded,
                size: ResponsiveHelper.radius(64),
                color: theme.colorScheme.error,
              ),
            ),
            SizedBox(height: ResponsiveHelper.height(24)),
            Text(
              'wishlist.error_title'.tr(),
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: ResponsiveHelper.fontSize(20),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: ResponsiveHelper.height(12)),
            Text(
              (errorMessage == null || errorMessage!.isEmpty)
                  ? 'wishlist.error_subtitle'.tr()
                  : errorMessage!.tr(),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.hintColor,
                fontSize: ResponsiveHelper.fontSize(14),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: ResponsiveHelper.height(32)),
            CustomButton(
              text: 'common.retry'.tr(),
              width: 160,
              icon: Icon(
                Icons.refresh_rounded,
                size: ResponsiveHelper.radius(20),
                color: theme.colorScheme.onPrimary,
              ),
              onPressed: () => context.read<WishlistCubit>().loadWishlist(),
            ),
          ],
        ),
      ),
    );
  }
}
