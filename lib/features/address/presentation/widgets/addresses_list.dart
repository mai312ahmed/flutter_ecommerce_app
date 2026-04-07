import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/cubit/address_cubit.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/pages/add_address_page.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/address_card.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/address_delete_dialog.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';

class AddressesList extends StatelessWidget {
  final List<Address> addresses;
  final bool isSelectionMode;
  final String? selectedAddressId;

  const AddressesList({
    super.key,
    required this.addresses,
    this.isSelectionMode = false,
    this.selectedAddressId,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.width(12),
        vertical: ResponsiveHelper.height(10),
      ),
      itemCount: addresses.length,
      itemBuilder: (context, index) {
        final address = addresses[index];
        return AddressCard(
          address: address,
          isSelected: isSelectionMode ? selectedAddressId == address.id : false,
          onTap: isSelectionMode
              ? () {
                  context.read<AddressCubit>().selectAddress(address.id);
                  Navigator.pop(context, address);
                }
              : null,
          onDelete: () {
            showDeleteAddressDialog(context, address.id);
          },
          onEdit: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddAddressPage(addressToEdit: address),
              ),
            ).then((_) {
              if (context.mounted) {
                context.read<AddressCubit>().loadAddresses();
              }
            });
          },
        );
      },
    );
  }
}
