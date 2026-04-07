import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/utils/validators.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_text_field.dart';

class AddressContactSection extends StatelessWidget {
  final TextEditingController fullNameController;
  final TextEditingController phoneController;
  final FocusNode fullNameFocus;
  final FocusNode phoneFocus;
  final FocusNode cityFocus;

  const AddressContactSection({
    super.key,
    required this.fullNameController,
    required this.phoneController,
    required this.fullNameFocus,
    required this.phoneFocus,
    required this.cityFocus,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          label: 'address.fullname_label'.tr(),
          controller: fullNameController,
          focusNode: fullNameFocus,
          validator: (val) =>
              Validators.validateRequired(val, 'address.fullname_label'.tr()) ??
              Validators.validateName(val),
          textInputAction: TextInputAction.next,
          onSubmitted: (_) => FocusScope.of(context).requestFocus(phoneFocus),
        ),
        SizedBox(height: ResponsiveHelper.height(16)),
        CustomTextField(
          label: 'address.phone_label'.tr(),
          controller: phoneController,
          focusNode: phoneFocus,
          validator: (val) =>
              Validators.validateRequired(val, 'address.phone_label'.tr()) ??
              Validators.validatePhone(val),
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) => FocusScope.of(context).requestFocus(cityFocus),
        ),
      ],
    );
  }
}
