import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';

class AddressFormData {
  final String name;
  final String fullName;
  final String phone;
  final String city;
  final String district;
  final String street;
  final String? buildingNumber;
  final String? houseNumber;
  final String? landmark;
  final String unitType;
  final bool isDefault;

  const AddressFormData({
    this.name = 'Home',
    this.fullName = '',
    this.phone = '',
    this.city = '',
    this.district = '',
    this.street = '',
    this.buildingNumber,
    this.houseNumber,
    this.landmark,
    this.unitType = 'apartment',
    this.isDefault = false,
  });

  factory AddressFormData.fromAddress(Address? address) {
    if (address == null) return const AddressFormData();
    return AddressFormData(
      name: address.name,
      fullName: address.fullName,
      phone: address.phone,
      city: address.city,
      district: address.district ?? '',
      street: address.street,
      buildingNumber: address.buildingNumber,
      houseNumber: address.houseNumber,
      landmark: address.landmark,
      unitType: address.unitType ?? 'apartment',
      isDefault: address.isDefault,
    );
  }

  AddressFormData copyWith({
    String? name,
    String? fullName,
    String? phone,
    String? city,
    String? district,
    String? street,
    String? buildingNumber,
    String? houseNumber,
    String? landmark,
    String? unitType,
    bool? isDefault,
  }) {
    return AddressFormData(
      name: name ?? this.name,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      city: city ?? this.city,
      district: district ?? this.district,
      street: street ?? this.street,
      buildingNumber: buildingNumber ?? this.buildingNumber,
      houseNumber: houseNumber ?? this.houseNumber,
      landmark: landmark ?? this.landmark,
      unitType: unitType ?? this.unitType,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
