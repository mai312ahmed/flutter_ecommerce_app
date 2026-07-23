import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class WalletCardFooter extends StatelessWidget {
  final double balance;

  const WalletCardFooter({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: ResponsiveHelper.width(45),
          height: ResponsiveHelper.height(32),
          decoration: BoxDecoration(
            color: Colors.amber.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(6)),
            border: Border.all(
              color: theme.colorScheme.onPrimary.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Stack(
            children: List.generate(
              3,
              (i) => PositionedDirectional(
                start: i * ResponsiveHelper.width(14) + 4,
                top: 4,
                bottom: 4,
                child: Container(
                  width: 1,
                  color: theme.shadowColor.withValues(alpha: 0.12),
                ),
              ),
            ),
          ),
        ),
        Text(
          '••••  ••••  ••••  ${(balance % 10000).toInt().toString().padLeft(4, '0')}',
          style: TextStyle(
            color: theme.colorScheme.onPrimary.withValues(alpha: 0.6),
            fontSize: ResponsiveHelper.fontSize(14),
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}
