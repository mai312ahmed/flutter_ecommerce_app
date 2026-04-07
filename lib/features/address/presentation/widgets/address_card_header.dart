import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/address_card_actions.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/default_address_badge.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';

class AddressCardHeader extends StatelessWidget {
  final Address address;
  final bool isSelected;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;

  const AddressCardHeader({
    super.key,
    required this.address,
    required this.isSelected,
    this.onDelete,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          address.name.toLowerCase() == 'home'
              ? Icons.home_outlined
              : address.name.toLowerCase() == 'work'
                  ? Icons.work_outline
                  : Icons.location_on_outlined,
          color: isSelected
              ? Theme.of(context).primaryColor
              : Theme.of(context).disabledColor,
        ),
        SizedBox(width: ResponsiveHelper.width(8)),
        Expanded(
          child: Text(
            address.name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: ResponsiveHelper.fontSize(16),
            ),
          ),
        ),
        if (address.isDefault) const DefaultAddressBadge(),
        AddressCardActions(
          onEdit: onEdit,
          onDelete: onDelete,
        ),
      ],
    );
  }
}
