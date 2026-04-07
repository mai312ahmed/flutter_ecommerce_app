import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'user.g.dart';

class User extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? phoneNumber;
  final String? avatar;
  final String? address;
  final AuthProvider provider;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.avatar,
    this.address,
    required this.provider,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phoneNumber,
    avatar,
    address,
    provider,
    createdAt,
    updatedAt,
  ];

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phoneNumber,
    String? avatar,
    String? address,
    AuthProvider? provider,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      avatar: avatar ?? this.avatar,
      address: address ?? this.address,
      provider: provider ?? this.provider,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

@HiveType(typeId: 10)
enum AuthProvider {
  @HiveField(0)
  email,
  @HiveField(1)
  google,
  @HiveField(2)
  apple
}
