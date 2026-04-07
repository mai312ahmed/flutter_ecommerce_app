import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class AddressTypeDropdown extends StatelessWidget {
  final String? initialValue;
  final ValueChanged<String?> onChanged;
  final FormFieldSetter<String>? onSaved;

  const AddressTypeDropdown({
    super.key,
    this.initialValue,
    required this.onChanged,
    this.onSaved,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: initialValue,
      items: [
        DropdownMenuItem(
          value: 'Home',
          child: Row(
            children: [
              Icon(
                Icons.home,
                size: ResponsiveHelper.height(22),
                color: Theme.of(context).primaryColor,
              ),
              SizedBox(width: ResponsiveHelper.width(8)),
              Text(
                'address.home'.tr(),
                style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
              ),
            ],
          ),
        ),
        DropdownMenuItem(
          value: 'Work',
          child: Row(
            children: [
              Icon(
                Icons.work,
                size: ResponsiveHelper.height(22),
                color: Theme.of(context).primaryColor,
              ),
              SizedBox(width: ResponsiveHelper.width(8)),
              Text(
                'address.work'.tr(),
                style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
              ),
            ],
          ),
        ),
        DropdownMenuItem(
          value: 'Other',
          child: Row(
            children: [
              Icon(
                Icons.location_on,
                size: ResponsiveHelper.height(22),
                color: Theme.of(context).primaryColor,
              ),
              SizedBox(width: ResponsiveHelper.width(8)),
              Text(
                'address.other'.tr(),
                style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
              ),
            ],
          ),
        ),
      ],
      isDense: true,
      onChanged: onChanged,
      onSaved: onSaved,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
          borderSide: BorderSide(color: Theme.of(context).dividerColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor,
            width: 2,
          ),
        ),
        filled: true,
        fillColor: Theme.of(context).cardColor,
        contentPadding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.width(5),
        ),
      ),
    );
  }
}
