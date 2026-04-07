import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/helpers/helper_method.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_app_bar.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/cubit/address_cubit.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/add_address_view_body.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';

class AddAddressPage extends StatelessWidget {
  final Address? addressToEdit;

  const AddAddressPage({super.key, this.addressToEdit});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AddressCubit>()..setAddressToEdit(addressToEdit),
      child: Scaffold(
        appBar: CustomAppBar(
          title: addressToEdit != null
              ? 'address.edit'.tr()
              : 'address.add_title'.tr(),
        ),
        body: SafeArea(child: const AddAddressView()),
      ),
    );
  }
}

class AddAddressView extends StatelessWidget {
  const AddAddressView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddressCubit, AddressState>(
      listener: (context, state) {
        if (state.status == AddressStatus.error) {
          HelperMethod.showSnackBar(
            context,
            state.errorMessage ?? 'error.unknown'.tr(),
            type: SnackBarType.error,
          );
        }

        if (state.status == AddressStatus.loaded) {
          HelperMethod.showSnackBar(
            context,
            state.addressToEdit != null
                ? 'address.update_success'.tr()
                : 'address.add_success'.tr(),
            type: SnackBarType.success,
          );
          Navigator.pop(context);
        }
      },
      child: AddAddressViewBody(),
    );
  }
}
