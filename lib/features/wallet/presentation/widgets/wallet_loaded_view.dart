import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/features/wallet/presentation/widgets/wallet_transactions_list.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../cubit/wallet_cubit.dart';
import '../cubit/wallet_state.dart';
import 'wallet_balance_card.dart';

class WalletLoadedView extends StatelessWidget {
  final WalletState state;

  const WalletLoadedView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context.read<WalletCubit>().loadWalletData(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: ResponsiveHelper.getMaxContentWidth(context),
            ),
            child: Padding(
              padding: ResponsiveHelper.padding(all: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  WalletBalanceCard(balance: state.balance),
                  SizedBox(height: ResponsiveHelper.height(24)),
                  Text(
                    'wallet.transactions'.tr(),
                    style: TextStyle(
                      fontSize: ResponsiveHelper.fontSize(18),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: ResponsiveHelper.height(12)),
                  WalletTransactionsList(transactions: state.transactions),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
