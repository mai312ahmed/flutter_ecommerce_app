part of 'register_cubit.dart';

enum RegisterStatus { initial, loading, success, failure }

class RegisterState extends Equatable {
  const RegisterState({
    this.status = RegisterStatus.initial,
    this.user,
    this.errorMessage,
    this.isEmailLoading = false,
    this.isGoogleLoading = false,
    this.isAppleLoading = false,
  });

  final RegisterStatus status;
  final User? user;
  final String? errorMessage;
  final bool isEmailLoading;
  final bool isGoogleLoading;
  final bool isAppleLoading;

  @override
  List<Object?> get props => [
    status,
    user,
    errorMessage,
    isEmailLoading,
    isGoogleLoading,
    isAppleLoading,
  ];

  RegisterState copyWith({
    RegisterStatus? status,
    User? user,
    String? errorMessage,
    bool? isEmailLoading,
    bool? isGoogleLoading,
    bool? isAppleLoading,
  }) {
    return RegisterState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
      isEmailLoading: isEmailLoading ?? this.isEmailLoading,
      isGoogleLoading: isGoogleLoading ?? this.isGoogleLoading,
      isAppleLoading: isAppleLoading ?? this.isAppleLoading,
    );
  }
}
