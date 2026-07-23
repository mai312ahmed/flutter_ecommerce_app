import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/models/address_form_data.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_text_field.dart';

class UnitTypeSelector extends StatelessWidget {
  final AddressFormData formData;
  final TextEditingController buildingController;
  final TextEditingController houseController;
  final FocusNode buildingFocus;
  final FocusNode houseFocus;
  final FocusNode nextFocus;
  final ValueChanged<String> onUnitTypeChanged;

  const UnitTypeSelector({
    super.key,
    required this.formData,
    required this.buildingController,
    required this.houseController,
    required this.buildingFocus,
    required this.houseFocus,
    required this.nextFocus,
    required this.onUnitTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: SegmentedButton<String>(
            segments: [
              ButtonSegment<String>(
                value: 'apartment',
                label: Text(
                  'address.type_apartment'.tr(),
                  style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
                ),
                icon: const Icon(Icons.apartment),
              ),
              ButtonSegment<String>(
                value: 'house',
                label: Text(
                  'address.type_house'.tr(),
                  style: TextStyle(fontSize: ResponsiveHelper.fontSize(14)),
                ),
                icon: const Icon(Icons.home),
              ),
            ],
            selected: {formData.unitType},
            onSelectionChanged: (Set<String> newSelection) {
              onUnitTypeChanged(newSelection.first);
            },
            style: ButtonStyle(
              visualDensity: VisualDensity.compact,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: WidgetStateProperty.all(
                EdgeInsets.symmetric(vertical: ResponsiveHelper.height(12)),
              ),
              backgroundColor: WidgetStateProperty.resolveWith<Color?>((
                Set<WidgetState> states,
              ) {
                if (states.contains(WidgetState.selected)) {
                  return Theme.of(context).primaryColor;
                }
                return null;
              }),
              foregroundColor: WidgetStateProperty.resolveWith<Color?>((
                Set<WidgetState> states,
              ) {
                if (states.contains(WidgetState.selected)) {
                  return Theme.of(context).colorScheme.onPrimary;
                }
                return Theme.of(context).primaryColor;
              }),
              side: WidgetStateProperty.all(
                BorderSide(color: Theme.of(context).primaryColor),
              ),
            ),
          ),
        ),
        if (formData.unitType == 'apartment') ...[
          SizedBox(height: ResponsiveHelper.height(16)),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  label: 'address.building_label'.tr(),
                  controller: buildingController,
                  focusNode: buildingFocus,
                  textInputAction: TextInputAction.next,
                  onSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(houseFocus),
                ),
              ),
              SizedBox(width: ResponsiveHelper.width(16)),
              Expanded(
                child: CustomTextField(
                  label: 'address.house_label'.tr(),
                  controller: houseController,
                  focusNode: houseFocus,
                  textInputAction: TextInputAction.next,
                  onSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(nextFocus),
                ),
              ),
            ],
          ),
        ] else ...[
          SizedBox(height: ResponsiveHelper.height(16)),
          CustomTextField(
            label: 'address.villa_number'.tr(),
            controller: houseController,
            focusNode: houseFocus,
            textInputAction: TextInputAction.next,
            onSubmitted: (_) =>
                FocusScope.of(context).requestFocus(nextFocus),
          ),
        ],
      ],
    );
  }
}
