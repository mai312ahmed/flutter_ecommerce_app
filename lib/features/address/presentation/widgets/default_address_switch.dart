import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/models/address_form_data.dart';

class DefaultAddressSwitch extends StatelessWidget {
  final AddressFormData formData;
  final ValueChanged<bool> onChanged;

  const DefaultAddressSwitch({
    super.key,
    required this.formData,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'address.set_default'.tr(),
          style: TextStyle(
            fontSize: ResponsiveHelper.fontSize(14),
            color: Theme.of(context).textTheme.bodyMedium?.color,
          ),
        ),
        const Spacer(),
        Transform.scale(
          scale: ResponsiveHelper.width(0.8, max: 1, min: .6),
          child: Switch(
            value: formData.isDefault,
            onChanged: onChanged,
            activeThumbColor: Theme.of(context).primaryColor,
          ),
        ),
      ],
    );
  }
}
