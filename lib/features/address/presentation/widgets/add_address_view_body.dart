import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/cubit/address_cubit.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/models/address_form_data.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/address_type_dropdown.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/default_address_switch.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/unit_type_selector.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_button.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_text_field.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/address_contact_section.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/widgets/address_location_section.dart';

class AddAddressViewBody extends StatefulWidget {
  const AddAddressViewBody({super.key});

  @override
  State<AddAddressViewBody> createState() => _AddAddressViewBodyState();
}

class _AddAddressViewBodyState extends State<AddAddressViewBody> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _fullNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _cityController;
  late final TextEditingController _districtController;
  late final TextEditingController _streetController;
  late final TextEditingController _buildingNumberController;
  late final TextEditingController _houseNumberController;
  late final TextEditingController _landmarkController;

  final _fullNameFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _cityFocus = FocusNode();
  final _districtFocus = FocusNode();
  final _streetFocus = FocusNode();
  final _buildingNumberFocus = FocusNode();
  final _houseNumberFocus = FocusNode();
  final _landmarkFocus = FocusNode();

  String _addressName = 'Home';
  String _unitType = 'apartment';
  bool _isDefault = false;

  @override
  void initState() {
    super.initState();
    final address = context.read<AddressCubit>().state.addressToEdit;
    final initialData = AddressFormData.fromAddress(address);

    _fullNameController = TextEditingController(text: initialData.fullName);
    _phoneController = TextEditingController(text: initialData.phone);
    _cityController = TextEditingController(text: initialData.city);
    _districtController = TextEditingController(text: initialData.district);
    _streetController = TextEditingController(text: initialData.street);
    _buildingNumberController = TextEditingController(
      text: initialData.buildingNumber,
    );
    _houseNumberController = TextEditingController(
      text: initialData.houseNumber,
    );
    _landmarkController = TextEditingController(text: initialData.landmark);

    _addressName = initialData.name;
    _unitType = initialData.unitType;
    _isDefault = initialData.isDefault;
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _districtController.dispose();
    _streetController.dispose();
    _buildingNumberController.dispose();
    _houseNumberController.dispose();
    _landmarkController.dispose();

    _fullNameFocus.dispose();
    _phoneFocus.dispose();
    _cityFocus.dispose();
    _districtFocus.dispose();
    _streetFocus.dispose();
    _buildingNumberFocus.dispose();
    _houseNumberFocus.dispose();
    _landmarkFocus.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final cubit = context.read<AddressCubit>();

      final formData = AddressFormData(
        name: _addressName,
        fullName: _fullNameController.text.trim(),
        phone: _phoneController.text.trim(),
        city: _cityController.text.trim(),
        district: _districtController.text.trim(),
        street: _streetController.text.trim(),
        buildingNumber: _buildingNumberController.text.trim(),
        houseNumber: _houseNumberController.text.trim(),
        landmark: _landmarkController.text.trim(),
        unitType: _unitType,
        isDefault: _isDefault,
      );

      cubit.submitAddressForm(formData);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(ResponsiveHelper.width(20)),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            AddressTypeDropdown(
              initialValue: ['Home', 'Work', 'Other'].contains(_addressName)
                  ? _addressName
                  : null,
              onChanged: (value) {
                if (value != null) {
                  setState(() => _addressName = value);
                }
              },
            ),
            SizedBox(height: ResponsiveHelper.height(16)),
            AddressContactSection(
              fullNameController: _fullNameController,
              phoneController: _phoneController,
              fullNameFocus: _fullNameFocus,
              phoneFocus: _phoneFocus,
              cityFocus: _cityFocus,
            ),
            SizedBox(height: ResponsiveHelper.height(16)),
            AddressLocationSection(
              cityController: _cityController,
              districtController: _districtController,
              streetController: _streetController,
              cityFocus: _cityFocus,
              districtFocus: _districtFocus,
              streetFocus: _streetFocus,
              onStreetSubmitted: () {
                if (_unitType == 'apartment') {
                  FocusScope.of(context).requestFocus(_buildingNumberFocus);
                } else {
                  FocusScope.of(context).requestFocus(_houseNumberFocus);
                }
              },
            ),
            SizedBox(height: ResponsiveHelper.height(16)),
            UnitTypeSelector(
              formData: AddressFormData(unitType: _unitType),
              buildingController: _buildingNumberController,
              houseController: _houseNumberController,
              buildingFocus: _buildingNumberFocus,
              houseFocus: _houseNumberFocus,
              nextFocus: _landmarkFocus,
              onUnitTypeChanged: (val) => setState(() => _unitType = val),
            ),
            SizedBox(height: ResponsiveHelper.height(16)),
            CustomTextField(
              label: 'address.landmark_label'.tr(),
              controller: _landmarkController,
              focusNode: _landmarkFocus,
              maxLines: 2,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => FocusScope.of(context).unfocus(),
            ),
            SizedBox(height: ResponsiveHelper.height(16)),
            DefaultAddressSwitch(
              formData: AddressFormData(isDefault: _isDefault),
              onChanged: (val) => setState(() => _isDefault = val),
            ),
            SizedBox(height: ResponsiveHelper.height(16)),
            BlocBuilder<AddressCubit, AddressState>(
              builder: (context, state) {
                return CustomButton(
                  text: 'address.save_btn'.tr(),
                  onPressed: _submit,
                  isLoading: state.status == AddressStatus.loading,
                  width: double.infinity,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
