import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import 'wallet_card_background.dart';
import 'wallet_card_header.dart';
import 'wallet_card_balance_display.dart';
import 'wallet_card_footer.dart';

class WalletBalanceCard extends StatelessWidget {
  final double balance;

  const WalletBalanceCard({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    return WalletCardBackground(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WalletCardHeader(),
          SizedBox(height: ResponsiveHelper.height(16)),
          WalletCardBalanceDisplay(balance: balance),
          SizedBox(height: ResponsiveHelper.height(32)),
          WalletCardFooter(balance: balance),
        ],
      ),
    );
  }
}
