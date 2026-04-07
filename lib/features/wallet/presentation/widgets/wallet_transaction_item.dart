import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../domain/entities/wallet_transaction.dart';
import 'transaction_icon.dart';
import 'transaction_info.dart';
import 'transaction_amount.dart';

class WalletTransactionItem extends StatelessWidget {
  final WalletTransaction transaction;

  const WalletTransactionItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isDeposit =
        transaction.type == TransactionType.deposit ||
        transaction.type == TransactionType.refund;
    final color = isDeposit ? const Color(0xFF4CAF50) : const Color(0xFFF44336);
    final prefix = isDeposit ? '+' : '-';

    return Container(
      margin: ResponsiveHelper.padding(vertical: 4),
      padding: ResponsiveHelper.padding(all: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(16)),
        border: Border.all(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.05),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: ResponsiveHelper.radius(8),
            offset: Offset(0, ResponsiveHelper.height(4)),
          ),
        ],
      ),
      child: Row(
        children: [
          TransactionIcon(color: color, isDeposit: isDeposit),
          SizedBox(width: ResponsiveHelper.width(16)),
          Expanded(
            child: TransactionInfo(
              description: transaction.description,
              date: transaction.date,
            ),
          ),
          TransactionAmount(
            amount: transaction.amount,
            prefix: prefix,
            color: color,
          ),
        ],
      ),
    );
  }
}
