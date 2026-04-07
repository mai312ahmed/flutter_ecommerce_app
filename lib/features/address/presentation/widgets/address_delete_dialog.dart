import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/cubit/address_cubit.dart';

void showDeleteAddressDialog(BuildContext context, String addressId) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(
        'address.delete_confirm'.tr(),
        style: TextStyle(fontSize: ResponsiveHelper.fontSize(16)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(
            'address.no'.tr(),
            style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
          ),
        ),
        TextButton(
          onPressed: () {
            context.read<AddressCubit>().deleteAddress(addressId);
            Navigator.pop(ctx);
          },
          child: Text(
            'address.yes'.tr(),
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
              fontSize: ResponsiveHelper.fontSize(14),
            ),
          ),
        ),
      ],
    ),
  );
}
