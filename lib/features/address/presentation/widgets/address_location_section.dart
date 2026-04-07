import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/utils/validators.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_text_field.dart';

class AddressLocationSection extends StatelessWidget {
  final TextEditingController cityController;
  final TextEditingController districtController;
  final TextEditingController streetController;
  final FocusNode cityFocus;
  final FocusNode districtFocus;
  final FocusNode streetFocus;
  final VoidCallback onStreetSubmitted;

  const AddressLocationSection({
    super.key,
    required this.cityController,
    required this.districtController,
    required this.streetController,
    required this.cityFocus,
    required this.districtFocus,
    required this.streetFocus,
    required this.onStreetSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          label: 'address.city_label'.tr(),
          controller: cityController,
          focusNode: cityFocus,
          validator: (val) =>
              Validators.validateRequired(val, 'address.city_label'.tr()),
          textInputAction: TextInputAction.next,
          onSubmitted: (_) =>
              FocusScope.of(context).requestFocus(districtFocus),
        ),
        SizedBox(height: ResponsiveHelper.height(16)),
        CustomTextField(
          label: 'address.district_label'.tr(),
          controller: districtController,
          focusNode: districtFocus,
          validator: (val) =>
              Validators.validateRequired(val, 'address.district_label'.tr()),
          textInputAction: TextInputAction.next,
          onSubmitted: (_) => FocusScope.of(context).requestFocus(streetFocus),
        ),
        SizedBox(height: ResponsiveHelper.height(16)),
        CustomTextField(
          label: 'address.street_label'.tr(),
          controller: streetController,
          focusNode: streetFocus,
          validator: (val) =>
              Validators.validateRequired(val, 'address.street_label'.tr()),
          textInputAction: TextInputAction.next,
          onSubmitted: (_) => onStreetSubmitted(),
        ),
      ],
    );
  }
}
