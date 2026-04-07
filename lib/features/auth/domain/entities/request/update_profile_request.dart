import 'package:equatable/equatable.dart';

class UpdateProfileRequest extends Equatable {
  final String userId;
  final String? name;
  final String? phoneNumber;
  final String? address;
  final String? avatar;

  const UpdateProfileRequest({
    required this.userId,
    this.name,
    this.phoneNumber,
    this.address,
    this.avatar,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {'userId': userId};
    if (name != null) data['name'] = name;
    if (phoneNumber != null) data['phoneNumber'] = phoneNumber;
    if (address != null) data['address'] = address;
    if (avatar != null) data['avatar'] = avatar;
    return data;
  }

  @override
  List<Object?> get props => [userId, name, phoneNumber, address, avatar];
}
