import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import 'transaction_description.dart';

class TransactionInfo extends StatelessWidget {
  final String description;
  final DateTime date;

  const TransactionInfo({
    super.key,
    required this.description,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TransactionDescription(description: description),
        SizedBox(height: ResponsiveHelper.height(4)),
        Text(
          DateFormat('dd MMM yyyy • hh:mm a', context.locale.languageCode)
              .format(date),
          style: TextStyle(
            color: Theme.of(context).hintColor.withValues(alpha: 0.6),
            fontSize: ResponsiveHelper.fontSize(12),
          ),
        ),
      ],
    );
  }
}
