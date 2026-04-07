import 'package:equatable/equatable.dart';

class ResetPasswordRequest extends Equatable {
  final String email;

  const ResetPasswordRequest({required this.email});

  Map<String, dynamic> toJson() => {'email': email};

  @override
  List<Object?> get props => [email];
}
