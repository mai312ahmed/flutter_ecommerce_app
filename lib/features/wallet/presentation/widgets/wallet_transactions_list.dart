import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../domain/entities/wallet_transaction.dart';
import '../cubit/wallet_cubit.dart';
import 'wallet_top_up_dialog.dart';
import 'wallet_transaction_item.dart';

class WalletTransactionsList extends StatelessWidget {
  final List<WalletTransaction> transactions;

  const WalletTransactionsList({
    super.key,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    if (transactions.isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: ResponsiveHelper.height(40)),
          Icon(
            Icons.history_rounded,
            size: ResponsiveHelper.width(64),
            color: Theme.of(context).hintColor.withValues(alpha: 0.3),
          ),
          SizedBox(height: ResponsiveHelper.height(16)),
          Text(
            'wallet.no_transactions'.tr(),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(16),
              color: Theme.of(context).hintColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(24)),
          ElevatedButton.icon(
            onPressed: () => showDialog(
              context: context,
              builder: (dialogContext) => WalletTopUpDialog(
                walletCubit: context.read<WalletCubit>(),
              ),
            ),
            icon: const Icon(Icons.add),
            label: Text('wallet.top_up'.tr()),
            style: ElevatedButton.styleFrom(
              padding: ResponsiveHelper.padding(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(40)),
        ],
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      separatorBuilder: (_, __) => SizedBox(height: ResponsiveHelper.height(8)),
      itemBuilder: (context, index) =>
          WalletTransactionItem(transaction: transactions[index]),
    );
  }
}
