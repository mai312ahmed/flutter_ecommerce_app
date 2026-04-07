import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/entities/user.dart';

abstract class AppEvent extends Equatable {
  const AppEvent();

  @override
  List<Object?> get props => [];
}

class AppStarted extends AppEvent {}

class LoggedIn extends AppEvent {
  final User user;
  const LoggedIn(this.user);

  @override
  List<Object?> get props => [user];
}

class AppAuthenticated extends AppEvent {
  final User user;
  const AppAuthenticated(this.user);

  @override
  List<Object?> get props => [user];
}

class LoggedOut extends AppEvent {}

class OnboardingCompleted extends AppEvent {}
