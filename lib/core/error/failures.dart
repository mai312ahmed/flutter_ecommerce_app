import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'errors.server_error']);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'errors.network_error']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'errors.cache_error']);
}

class AuthFailure extends Failure {
  const AuthFailure([super.message = 'errors.auth_error']);
}

class ValidationFailure extends Failure {
  const ValidationFailure([super.message = 'errors.validation_error']);
}

class GeneralFailure extends Failure {
  const GeneralFailure([super.message = 'errors.general_error']);
}

class OutOfStockFailure extends Failure {
  const OutOfStockFailure(super.message);
}
