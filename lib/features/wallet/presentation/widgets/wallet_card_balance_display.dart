import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class WalletCardBalanceDisplay extends StatelessWidget {
  final double balance;

  const WalletCardBalanceDisplay({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          '${'common.currency'.tr()} ',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.7),
            fontSize: ResponsiveHelper.fontSize(20),
            fontWeight: FontWeight.w400,
          ),
        ),
        Text(
          balance.toStringAsFixed(2),
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
            fontSize: ResponsiveHelper.fontSize(38),
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}
