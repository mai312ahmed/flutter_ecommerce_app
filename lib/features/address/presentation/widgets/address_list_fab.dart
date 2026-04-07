import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/cubit/address_cubit.dart';

class AddressListFab extends StatelessWidget {
  const AddressListFab({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        Navigator.pushNamed(context, AppRouter.addAddress).then((_) {
          if (context.mounted) {
            context.read<AddressCubit>().loadAddresses();
          }
        });
      },
      label: Text(
        'address.add_title'.tr(),
        style: TextStyle(
          fontSize: ResponsiveHelper.fontSize(14),
          fontWeight: FontWeight.bold,
        ),
      ),
      icon: Icon(Icons.add, size: ResponsiveHelper.height(22)),
    );
  }
}
