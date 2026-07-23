import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class WalletCardHeader extends StatelessWidget {
  const WalletCardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'wallet.total_balance'.tr(),
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.8),
            fontSize: ResponsiveHelper.fontSize(16),
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
        Icon(
          Icons.contactless_outlined,
          color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.8),
          size: ResponsiveHelper.radius(24),
        ),
      ],
    );
  }
}
