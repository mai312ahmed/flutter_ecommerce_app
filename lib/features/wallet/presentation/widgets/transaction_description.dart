import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class TransactionDescription extends StatelessWidget {
  final String description;

  const TransactionDescription({
    super.key,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      _getTranslatedDescription(description),
      style: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveHelper.fontSize(15),
        color: Theme.of(context).textTheme.bodyLarge?.color?.withValues(alpha: 0.9),
      ),
    );
  }

  String _getTranslatedDescription(String description) {
    if (description == 'Top Up' || description == 'Added to wallet') {
      return 'wallet.top_up'.tr();
    } else if (description == 'Purchase Payment') {
      return 'wallet.purchase_payment'.tr();
    }
    return description;
  }
}
