// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AuthProviderAdapter extends TypeAdapter<AuthProvider> {
  @override
  final int typeId = 10;

  @override
  AuthProvider read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AuthProvider.email;
      case 1:
        return AuthProvider.google;
      case 2:
        return AuthProvider.apple;
      default:
        return AuthProvider.email;
    }
  }

  @override
  void write(BinaryWriter writer, AuthProvider obj) {
    switch (obj) {
      case AuthProvider.email:
        writer.writeByte(0);
        break;
      case AuthProvider.google:
        writer.writeByte(1);
        break;
      case AuthProvider.apple:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthProviderAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
