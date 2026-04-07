import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';

part 'address_model.g.dart';

@HiveType(typeId: 6)
class AddressModel extends Equatable implements Address {
  @override
  @HiveField(0)
  final String id;

  @override
  @HiveField(1)
  final String name;

  @override
  @HiveField(2)
  final String fullName;

  @override
  @HiveField(3)
  final String phone;

  @override
  @HiveField(4)
  final String city;

  @override
  @HiveField(5)
  final String street;

  @override
  @HiveField(6)
  final String? detail;

  @override
  @HiveField(7)
  final bool isDefault;

  @override
  @HiveField(8)
  final String? houseNumber;

  @override
  @HiveField(9)
  final String? buildingNumber;

  @override
  @HiveField(10)
  final String? landmark;

  @override
  @HiveField(11)
  final String? unitType;

  @override
  @HiveField(12)
  final String? district;

  const AddressModel({
    required this.id,
    required this.name,
    required this.fullName,
    required this.phone,
    required this.city,
    required this.street,
    this.detail,
    this.houseNumber,
    this.buildingNumber,
    this.landmark,
    this.isDefault = false,
    this.unitType,
    this.district,
  });

  factory AddressModel.fromEntity(Address address) {
    return AddressModel(
      id: address.id,
      name: address.name,
      fullName: address.fullName,
      phone: address.phone,
      city: address.city,
      street: address.street,
      detail: address.detail,
      houseNumber: address.houseNumber,
      buildingNumber: address.buildingNumber,
      landmark: address.landmark,
      isDefault: address.isDefault,
      unitType: address.unitType,
      district: address.district,
    );
  }

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    try {
      return AddressModel(
        id: (json['id'] ?? json['uid'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        fullName: (json['fullName'] ?? json['full_name'] ?? '').toString(),
        phone: (json['phone'] ?? '').toString(),
        city: (json['city'] ?? '').toString(),
        street: (json['street'] ?? '').toString(),
        detail: json['detail']?.toString(),
        houseNumber: json['houseNumber']?.toString(),
        buildingNumber: json['buildingNumber']?.toString(),
        landmark: json['landmark']?.toString(),
        isDefault: json['isDefault'] == true || json['is_default'] == true,
        unitType: json['unitType']?.toString(),
        district: json['district']?.toString(),
      );
    } catch (e) {
      return AddressModel(
        id: (json['id'] ?? '').toString(),
        name: '',
        fullName: '',
        phone: '',
        city: '',
        street: '',
      );
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'fullName': fullName,
      'phone': phone,
      'city': city,
      'street': street,
      'detail': detail,
      'houseNumber': houseNumber,
      'buildingNumber': buildingNumber,
      'landmark': landmark,
      'isDefault': isDefault,
      'unitType': unitType,
      'district': district,
    };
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
    landmark,
    unitType,
    district,
  ];

  @override
  bool? get stringify => true;

  @override
  AddressModel copyWith({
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
    return AddressModel(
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
}
