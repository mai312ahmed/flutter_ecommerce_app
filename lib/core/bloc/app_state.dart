part of 'app_bloc.dart';

enum AppStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

class AppState extends Equatable {
  const AppState({
    this.status = AppStatus.initial,
    this.user,
    this.isFirstTime = false,
    this.errorMessage,
  });

  final AppStatus status;
  final User? user;
  final bool isFirstTime;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, user, isFirstTime, errorMessage];

  AppState copyWith({
    AppStatus? status,
    User? user,
    bool? isFirstTime,
    String? errorMessage,
  }) {
    return AppState(
      status: status ?? this.status,
      user: user ?? this.user,
      isFirstTime: isFirstTime ?? this.isFirstTime,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
