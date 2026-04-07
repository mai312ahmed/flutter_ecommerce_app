import 'package:equatable/equatable.dart';

class ChangePasswordRequest extends Equatable {
  final String oldPassword;
  final String newPassword;

  const ChangePasswordRequest({
    required this.oldPassword,
    required this.newPassword,
  });

  Map<String, dynamic> toJson() => {
    'oldPassword': oldPassword,
    'newPassword': newPassword,
  };

  @override
  List<Object?> get props => [oldPassword, newPassword];
}
