// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AddressModelAdapter extends TypeAdapter<AddressModel> {
  @override
  final int typeId = 6;

  @override
  AddressModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AddressModel(
      id: fields[0] as String,
      name: fields[1] as String,
      fullName: fields[2] as String,
      phone: fields[3] as String,
      city: fields[4] as String,
      street: fields[5] as String,
      detail: fields[6] as String?,
      houseNumber: fields[8] as String?,
      buildingNumber: fields[9] as String?,
      landmark: fields[10] as String?,
      isDefault: fields[7] as bool,
      unitType: fields[11] as String?,
      district: fields[12] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, AddressModel obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.fullName)
      ..writeByte(3)
      ..write(obj.phone)
      ..writeByte(4)
      ..write(obj.city)
      ..writeByte(5)
      ..write(obj.street)
      ..writeByte(6)
      ..write(obj.detail)
      ..writeByte(7)
      ..write(obj.isDefault)
      ..writeByte(8)
      ..write(obj.houseNumber)
      ..writeByte(9)
      ..write(obj.buildingNumber)
      ..writeByte(10)
      ..write(obj.landmark)
      ..writeByte(11)
      ..write(obj.unitType)
      ..writeByte(12)
      ..write(obj.district);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AddressModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
