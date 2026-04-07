import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/core/helpers/helper_method.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/cubit/address_cubit.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/address_list_fab.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/address_list_view_body.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_app_bar.dart';

class AddressListPage extends StatelessWidget {
  final bool isSelectionMode;

  const AddressListPage({super.key, this.isSelectionMode = false});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AddressCubit>()..loadAddresses(),
      child: AddressListView(isSelectionMode: isSelectionMode),
    );
  }
}

class AddressListView extends StatelessWidget {
  final bool isSelectionMode;

  const AddressListView({super.key, required this.isSelectionMode});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'address.title'.tr()),
      body: SafeArea(
        child: BlocListener<AddressCubit, AddressState>(
          listener: (context, state) {
            if (state.status == AddressStatus.error) {
              HelperMethod.showSnackBar(
                context,
                state.errorMessage ?? 'errors.general_error'.tr(),
                type: SnackBarType.error,
              );
            }
          },
          child: AddressListViewBody(isSelectionMode: isSelectionMode),
        ),
      ),
      floatingActionButton: const AddressListFab(),
    );
  }
}
