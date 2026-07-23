import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';

class AddressSelectionWidget extends StatelessWidget {
  final Address? selectedAddress;
  final VoidCallback onSelectAddress;

  const AddressSelectionWidget({
    super.key,
    required this.selectedAddress,
    required this.onSelectAddress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'checkout.shipping_address'.tr(),
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: ResponsiveHelper.fontSize(18),
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ResponsiveHelper.height(8)),
        if (selectedAddress == null)
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onSelectAddress,
              icon: Icon(
                Icons.add_location_alt,
                size: ResponsiveHelper.width(20),
              ),
              label: Text(
                'address.select_btn'.tr(),
                style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
              ),
              style: OutlinedButton.styleFrom(
                padding: ResponsiveHelper.padding(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    ResponsiveHelper.radius(12),
                  ),
                ),
              ),
            ),
          )
        else
          Container(
            padding: ResponsiveHelper.padding(all: 16),
            decoration: BoxDecoration(
              border: Border.all(color: theme.dividerColor),
              borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedAddress!.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: ResponsiveHelper.fontSize(16),
                      ),
                    ),
                    TextButton(
                      onPressed: onSelectAddress,
                      child: Text('address.change'.tr()),
                    ),
                  ],
                ),
                SizedBox(height: ResponsiveHelper.height(8)),
                Text(
                  selectedAddress!.fullName,
                  style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
                ),
                Text(
                  '${selectedAddress!.city}, ${selectedAddress!.street}',
                  style: TextStyle(
                    color: theme.hintColor,
                    fontSize: ResponsiveHelper.fontSize(14),
                  ),
                ),
                Text(
                  selectedAddress!.phone,
                  style: TextStyle(
                    color: theme.hintColor,
                    fontSize: ResponsiveHelper.fontSize(14),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
