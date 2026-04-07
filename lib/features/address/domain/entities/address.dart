import 'package:equatable/equatable.dart';

class Address extends Equatable {
  final String id;
  final String name; //  "Home", "Work"
  final String fullName;
  final String phone;
  final String city;
  final String street;
  final String? detail;
  final String? houseNumber; // Used for Apartment No or Villa No
  final String? buildingNumber; // Used for Building Name (Apartment only)
  final String? district;
  final String? landmark;
  final String? unitType; // 'villa' or 'apartment'
  final bool isDefault;

  const Address({
    required this.id,
    required this.name,
    required this.fullName,
    required this.phone,
    required this.city,
    required this.street,
    this.detail,
    this.isDefault = false,
    this.houseNumber,
    this.buildingNumber,
    this.district,
    this.landmark,
    this.unitType,
  });

  Address copyWith({
    String? id,
    String? name,
    String? fullName,
    String? phone,
    String? city,
    String? street,
    String? detail,
    bool? isDefault,
    String? houseNumber,
    String? buildingNumber,
    String? district,
    String? landmark,
    String? unitType,
  }) {
    return Address(
      id: id ?? this.id,
      name: name ?? this.name,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      city: city ?? this.city,
      street: street ?? this.street,
      detail: detail ?? this.detail,
      isDefault: isDefault ?? this.isDefault,
      houseNumber: houseNumber ?? this.houseNumber,
      buildingNumber: buildingNumber ?? this.buildingNumber,
      district: district ?? this.district,
      landmark: landmark ?? this.landmark,
      unitType: unitType ?? this.unitType,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    fullName,
    phone,
    city,
    street,
    detail,
    isDefault,
    houseNumber,
    buildingNumber,
    district,
    landmark,
    unitType,
  ];
}
