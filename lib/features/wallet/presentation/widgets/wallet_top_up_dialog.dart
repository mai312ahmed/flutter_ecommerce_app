import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/bloc/app_bloc.dart';
import '../../../../core/helpers/helper_method.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../cubit/wallet_cubit.dart';

class WalletTopUpDialog extends StatefulWidget {
  final WalletCubit walletCubit;

  const WalletTopUpDialog({super.key, required this.walletCubit});

  @override
  State<WalletTopUpDialog> createState() => _WalletTopUpDialogState();
}

class _WalletTopUpDialogState extends State<WalletTopUpDialog> {
  final TextEditingController _amountController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('wallet.top_up'.tr()),
      content: CustomTextField(
        controller: _amountController,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        hint: 'wallet.enter_amount'.tr(),
        prefixIcon: Padding(
          padding: ResponsiveHelper.padding(all: 12),
          child: Text(
            '${'common.currency'.tr()} ',
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(16),
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('common.cancel'.tr()),
        ),
        CustomButton(
          onPressed: _handleTopUp,
          text: 'wallet.top_up_btn'.tr(),
          height: 40,
          borderRadius: 8,
          padding: ResponsiveHelper.padding(horizontal: 16),
        ),
      ],
    );
  }

  void _handleTopUp() {
    final amount = double.tryParse(_amountController.text);
    if (amount != null && amount > 0) {
      final userId = context.read<AppBloc>().state.user?.id;
      Navigator.pop(context);
      widget.walletCubit.topUp(amount, userId: userId);
    } else {
      HelperMethod.showSnackBar(
        context,
        'wallet.invalid_amount'.tr(),
        type: SnackBarType.error,
      );
    }
  }
}
