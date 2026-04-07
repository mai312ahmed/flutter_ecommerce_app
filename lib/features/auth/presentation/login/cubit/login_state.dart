part of 'login_cubit.dart';

enum LoginStatus { initial, loading, success, failure, resetPasswordSent }

class LoginState extends Equatable {
  const LoginState({
    this.status = LoginStatus.initial,
    this.user,
    this.errorMessage,
    this.successMessage,
    this.isEmailLoading = false,
    this.isGoogleLoading = false,
    this.isAppleLoading = false,
  });

  final LoginStatus status;
  final User? user;
  final String? errorMessage;
  final String? successMessage;
  final bool isEmailLoading;
  final bool isGoogleLoading;
  final bool isAppleLoading;

  @override
  List<Object?> get props => [
    status,
    user,
    errorMessage,
    successMessage,
    isEmailLoading,
    isGoogleLoading,
    isAppleLoading,
  ];

  LoginState copyWith({
    LoginStatus? status,
    User? user,
    String? errorMessage,
    String? successMessage,
    bool? isEmailLoading,
    bool? isGoogleLoading,
    bool? isAppleLoading,
  }) {
    return LoginState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
      isEmailLoading: isEmailLoading ?? this.isEmailLoading,
      isGoogleLoading: isGoogleLoading ?? this.isGoogleLoading,
      isAppleLoading: isAppleLoading ?? this.isAppleLoading,
    );
  }
}
