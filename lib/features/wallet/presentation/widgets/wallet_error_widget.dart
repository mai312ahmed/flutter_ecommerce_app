import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/widgets/custom_button.dart';
import '../cubit/wallet_cubit.dart';

class WalletErrorWidget extends StatelessWidget {
  final String? errorMessage;

  const WalletErrorWidget({super.key, this.errorMessage});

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
                Icons.account_balance_wallet_outlined,
                size: ResponsiveHelper.radius(64),
                color: theme.colorScheme.error,
              ),
            ),
            SizedBox(height: ResponsiveHelper.height(24)),
            Text(
              'wallet.load_error_title'.tr(),
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: ResponsiveHelper.fontSize(20),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: ResponsiveHelper.height(12)),
            Text(
              (errorMessage == null || errorMessage!.isEmpty)
                  ? 'wallet.load_error_subtitle'.tr()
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
              onPressed: () => context.read<WalletCubit>().loadWalletData(),
            ),
          ],
        ),
      ),
    );
  }
}
