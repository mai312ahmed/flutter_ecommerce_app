import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/cubit/address_cubit.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/address_list_shimmer.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/empty_address_widget.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/addresses_list.dart';

class AddressListViewBody extends StatelessWidget {
  final bool isSelectionMode;

  const AddressListViewBody({super.key, this.isSelectionMode = false});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddressCubit, AddressState>(
      builder: (context, state) {
        if (state.status == AddressStatus.loading) {
          return const AddressListShimmer();
        }

        if (state.addresses.isEmpty) {
          return const EmptyAddressWidget();
        }

        return AddressesList(
          addresses: state.addresses,
          isSelectionMode: isSelectionMode,
          selectedAddressId: state.selectedAddressId,
        );
      },
    );
  }
}
