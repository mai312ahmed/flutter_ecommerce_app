import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/address_card_header.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/address_card_details.dart';

class AddressCard extends StatelessWidget {
  final Address address;
  final bool isSelected;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;

  const AddressCard({
    super.key,
    required this.address,
    this.isSelected = false,
    this.onTap,
    this.onDelete,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: ResponsiveHelper.height(16)),
        padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.width(12),
          vertical: ResponsiveHelper.height(12),
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
          border: isSelected
              ? Border.all(color: Theme.of(context).primaryColor, width: 1.5)
              : null,
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).shadowColor.withValues(alpha: 0.05),
              blurRadius: ResponsiveHelper.radius(10),
              offset: Offset(0, ResponsiveHelper.height(4)),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AddressCardHeader(
              address: address,
              isSelected: isSelected,
              onEdit: onEdit,
              onDelete: onDelete,
            ),
            SizedBox(height: ResponsiveHelper.height(12)),
            AddressCardDetails(address: address),
          ],
        ),
      ),
    );
  }
}
