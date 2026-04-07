import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';

class AddressCardDetails extends StatelessWidget {
  final Address address;

  const AddressCardDetails({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          address.fullName,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: ResponsiveHelper.fontSize(14),
          ),
        ),
        SizedBox(height: ResponsiveHelper.height(4)),
        Text(
          address.phone,
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
            fontSize: ResponsiveHelper.fontSize(14),
          ),
        ),
        SizedBox(height: ResponsiveHelper.height(8)),
        Text(
          [
            if (address.unitType == 'apartment' || address.unitType == null) ...[
              if (address.houseNumber?.isNotEmpty == true)
                '${'address.house_label'.tr()} ${address.houseNumber}',
              if (address.buildingNumber?.isNotEmpty == true)
                '${'address.building_label'.tr()} ${address.buildingNumber}',
            ] else ...[
              if (address.houseNumber?.isNotEmpty == true)
                '${'address.villa_number'.tr()} ${address.houseNumber}',
            ],
            address.street,
            address.district,
            address.city,
          ].where((element) => element != null && element.isNotEmpty).join(', '),
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
            fontSize: ResponsiveHelper.fontSize(14),
            height: 1.4,
          ),
        ),
        if (address.landmark?.isNotEmpty == true) ...[
          SizedBox(height: ResponsiveHelper.height(4)),
          Text(
            '${'address.landmark_label'.tr()}: ${address.landmark}',
            style: TextStyle(
              color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
              fontSize: ResponsiveHelper.fontSize(13),
              fontStyle: FontStyle.italic,
              height: 1.4,
            ),
          ),
        ],
      ],
    );
  }
}
